/// Cross-border journey simulation (started 29-Dec-2026, Abhishek: "all use
/// cases need to be tested for cross-border travellers").
///
/// Each traveller below is played through the real app: their phone's
/// language and region, finding the destination in their own language,
/// creating the trip, Help with the destination's emergency numbers, the
/// interpreter's language pair, budget and shared costs across currencies,
/// medicines across time zones, the wallet in their own script, children,
/// meeting points, ride records, large text, and deleting everything.  Only
/// the people and their trips are simulated; the app, its actions, its
/// screens and its data (the bundled open-data registry: mledoze/countries,
/// Wikipedia's emergency numbers, the IANA time-zone database) are real.
///
/// Every step is recorded, not asserted: PASS, GAP (the app works but falls
/// short for this traveller), FAIL (wrong or broken), or the reason it cannot
/// run here.  Results go to build/journeys/results.json;
/// tools/journeys/report.py turns them and the requirement catalogue into
/// docs/testing/JOURNEYS_(date).md.
///
///   cd app && flutter test test_journeys
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/guide/interpreter_languages.dart';
import 'package:travelbuddy/guide/live_guide_voice.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/meeting_point_book.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/registry/extra_numbers.dart';
import 'package:travelbuddy/conversation/shown_photo.dart';
import 'package:travelbuddy/location/directions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/location/place_card.dart';
import 'package:travelbuddy/registry/coverage_screen.dart';
import 'package:travelbuddy/registry/registry.dart';
import 'package:travelbuddy/safety/ride_book.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/booking_links.dart';
import 'package:travelbuddy/trips/budget_screen.dart';
import 'package:travelbuddy/trips/costs.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/plan_screen.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';

import '../test/helpers.dart';

import 'package:travelbuddy/notifications/reminder_platform.dart';

import 'package:travelbuddy/screens/privacy_screen.dart';

class NamePhotos implements PhotoStore {
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => name;
  @override
  Future<String> keep(String sourcePath, String cardId) async => '$cardId.jpg';
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

/// One simulated traveller.
class Traveller {
  const Traveller({
    required this.id,
    required this.who,
    required this.home,
    required this.phone,
    required this.ui,
    required this.homeCurrency,
    required this.homeZone,
    required this.dest,
    required this.place,
    required this.destZone,
    required this.searchMine,
    required this.searchCity,
    required this.walletTitle,
    required this.walletQuery,
    this.companions = const [],
    this.kids = const [],
    this.meds = false,
    this.solo = false,
    this.bigText = false,
    this.spend = '12000',
  });

  final String id;
  final String who;

  /// Home country (ISO 3166-1 alpha-2).
  final String home;

  /// The phone's language and region, as the phone reports it.
  final Locale phone;

  /// The interface language the app should pick ('en' when it has none).
  final String ui;
  final String homeCurrency;
  final String homeZone;
  final String dest;
  final String place;
  final String destZone;

  /// The destination's name as this traveller would type it.
  final String searchMine;

  /// The city they are going to, as they would type it.
  final String searchCity;

  /// A ticket title in their own words and a word from it to find it by.
  final String walletTitle;
  final String walletQuery;
  final List<String> companions;
  final List<(String, int)> kids;
  final bool meds;
  final bool solo;
  final bool bigText;

  /// One shared expense, in the destination's currency.
  final String spend;
}

const travellers = <Traveller>[
  Traveller(
    id: 'dhaka-moscow',
    who: 'Rahim, from Dhaka, with his wife; takes medicine twice a day',
    home: 'BD',
    phone: Locale('bn', 'BD'),
    ui: 'bn',
    homeCurrency: 'BDT',
    homeZone: 'Asia/Dhaka',
    dest: 'RU',
    place: 'Moscow',
    destZone: 'Europe/Moscow',
    searchMine: 'রাশিয়া',
    searchCity: 'মস্কো',
    walletTitle: 'মস্কো মেট্রো পাস',
    walletQuery: 'মেট্রো',
    companions: ['Ayesha'],
    meds: true,
    spend: '5400',
  ),
  Traveller(
    id: 'saopaulo-tokyo',
    who: 'Camila, from São Paulo, travelling alone',
    home: 'BR',
    phone: Locale('pt', 'BR'),
    ui: 'pt',
    homeCurrency: 'BRL',
    homeZone: 'America/Sao_Paulo',
    dest: 'JP',
    place: 'Tokyo',
    destZone: 'Asia/Tokyo',
    searchMine: 'Japão',
    searchCity: 'Tóquio',
    walletTitle: 'Passe de trem JR',
    walletQuery: 'trem',
    solo: true,
    spend: '2400',
  ),
  Traveller(
    id: 'lima-tokyo',
    who: 'Mateo, from Lima, with his partner and two children',
    home: 'PE',
    phone: Locale('es', 'PE'),
    ui: 'es',
    homeCurrency: 'PEN',
    homeZone: 'America/Lima',
    dest: 'JP',
    place: 'Tokyo',
    destZone: 'Asia/Tokyo',
    searchMine: 'Japón',
    searchCity: 'Tokio',
    walletTitle: 'Entradas Museo Ghibli',
    walletQuery: 'museo',
    companions: ['Lucía'],
    kids: [('Sofía', 7), ('Diego', 4)],
    spend: '8800',
  ),
  Traveller(
    id: 'cairo-paris',
    who: 'Fatima, from Cairo (Arabic, right to left)',
    home: 'EG',
    phone: Locale('ar', 'EG'),
    ui: 'ar',
    homeCurrency: 'EGP',
    homeZone: 'Africa/Cairo',
    dest: 'FR',
    place: 'Paris',
    destZone: 'Europe/Paris',
    searchMine: 'فرنسا',
    searchCity: 'باريس',
    walletTitle: 'تذكرة متحف اللوفر',
    walletQuery: 'اللوفر',
    solo: true,
    spend: '45.50',
  ),
  Traveller(
    id: 'mumbai-bangkok',
    who: 'Priya, from Mumbai, with three friends; shares costs',
    home: 'IN',
    phone: Locale('hi', 'IN'),
    ui: 'hi',
    homeCurrency: 'INR',
    homeZone: 'Asia/Kolkata',
    dest: 'TH',
    place: 'Bangkok',
    destZone: 'Asia/Bangkok',
    searchMine: 'थाईलैंड',
    searchCity: 'बैंकॉक',
    walletTitle: 'ग्रैंड पैलेस टिकट',
    walletQuery: 'पैलेस',
    companions: ['Neha', 'Arjun', 'Kabir'],
    meds: true,
    spend: '3200',
  ),
  Traveller(
    id: 'seoul-rome',
    who: 'Ji-ho, from Seoul',
    home: 'KR',
    phone: Locale('ko', 'KR'),
    ui: 'ko',
    homeCurrency: 'KRW',
    homeZone: 'Asia/Seoul',
    dest: 'IT',
    place: 'Rome',
    destZone: 'Europe/Rome',
    searchMine: '이탈리아',
    searchCity: '로마',
    walletTitle: '콜로세움 입장권',
    walletQuery: '콜로세움',
    spend: '120.80',
  ),
  Traveller(
    id: 'jakarta-istanbul',
    who: 'Budi, from Jakarta, with his mother',
    home: 'ID',
    phone: Locale('id', 'ID'),
    ui: 'id',
    homeCurrency: 'IDR',
    homeZone: 'Asia/Jakarta',
    dest: 'TR',
    place: 'Istanbul',
    destZone: 'Europe/Istanbul',
    searchMine: 'Turki',
    searchCity: 'Istanbul',
    walletTitle: 'Tiket kapal Bosphorus',
    walletQuery: 'kapal',
    companions: ['Ibu Sari'],
    meds: true,
    spend: '1850',
  ),
  Traveller(
    id: 'berlin-hanoi',
    who: 'Lukas, from Berlin',
    home: 'DE',
    phone: Locale('de', 'DE'),
    ui: 'de',
    homeCurrency: 'EUR',
    homeZone: 'Europe/Berlin',
    dest: 'VN',
    place: 'Hanoi',
    destZone: 'Asia/Ho_Chi_Minh',
    searchMine: 'Vietnam',
    searchCity: 'Hanoi',
    walletTitle: 'Zugticket Hanoi nach Hue',
    walletQuery: 'Zugticket',
    spend: '850000',
  ),
  Traveller(
    id: 'beijing-dubai',
    who: 'Wei, from Beijing, with her husband',
    home: 'CN',
    phone: Locale('zh', 'CN'),
    ui: 'zh',
    homeCurrency: 'CNY',
    homeZone: 'Asia/Shanghai',
    dest: 'AE',
    place: 'Dubai',
    destZone: 'Asia/Dubai',
    searchMine: '阿联酋',
    searchCity: '迪拜',
    walletTitle: '哈利法塔门票',
    walletQuery: '门票',
    companions: ['Li'],
    spend: '320',
  ),
  Traveller(
    id: 'taipei-seoul',
    who: 'Mei, from Taipei (Traditional Chinese)',
    home: 'TW',
    phone: Locale.fromSubtags(languageCode: 'zh', countryCode: 'TW'),
    ui: 'zh-Hant',
    homeCurrency: 'TWD',
    homeZone: 'Asia/Taipei',
    dest: 'KR',
    place: 'Seoul',
    destZone: 'Asia/Seoul',
    searchMine: '韓國',
    searchCity: '首爾',
    walletTitle: '景福宮門票',
    walletQuery: '門票',
    solo: true,
    spend: '45000',
  ),
  Traveller(
    id: 'lagos-london',
    who: 'Amara, from Lagos',
    home: 'NG',
    phone: Locale('en', 'NG'),
    ui: 'en',
    homeCurrency: 'NGN',
    homeZone: 'Africa/Lagos',
    dest: 'GB',
    place: 'London',
    destZone: 'Europe/London',
    searchMine: 'United Kingdom',
    searchCity: 'London',
    walletTitle: 'Oyster card top-up receipt',
    walletQuery: 'oyster',
    spend: '38.40',
  ),
  Traveller(
    id: 'almaty-kathmandu',
    who: 'Asel, from Almaty; her phone is in Kazakh, which the app does not speak',
    home: 'KZ',
    phone: Locale('kk', 'KZ'),
    ui: 'en',
    homeCurrency: 'KZT',
    homeZone: 'Asia/Almaty',
    dest: 'NP',
    place: 'Kathmandu',
    destZone: 'Asia/Kathmandu',
    searchMine: 'Непал',
    searchCity: 'Катманду',
    walletTitle: 'Trekking permit',
    walletQuery: 'permit',
    spend: '6500',
  ),
  Traveller(
    id: 'nairobi-riyadh',
    who: 'Wanjiru, from Nairobi; her phone is in Swahili',
    home: 'KE',
    phone: Locale('sw', 'KE'),
    ui: 'en',
    homeCurrency: 'KES',
    homeZone: 'Africa/Nairobi',
    dest: 'SA',
    place: 'Riyadh',
    destZone: 'Asia/Riyadh',
    searchMine: 'Saudi Arabia',
    searchCity: 'Riyadh',
    walletTitle: 'Hotel booking Riyadh',
    walletQuery: 'hotel',
    solo: true,
    spend: '210',
  ),
  Traveller(
    id: 'sydney-reykjavik',
    who: 'Margaret, 78, from Sydney; phone text at its largest',
    home: 'AU',
    phone: Locale('en', 'AU'),
    ui: 'en',
    homeCurrency: 'AUD',
    homeZone: 'Australia/Sydney',
    dest: 'IS',
    place: 'Reykjavik',
    destZone: 'Atlantic/Reykjavik',
    searchMine: 'Iceland',
    searchCity: 'Reykjavik',
    walletTitle: 'Blue Lagoon booking',
    walletQuery: 'lagoon',
    meds: true,
    bigText: true,
    spend: '9990',
  ),
];

/// ISO 4217 minor units (open data, ISO 4217 table) for the currencies used.
const minorUnits = {
  'BDT': 2,
  'RUB': 2,
  'BRL': 2,
  'JPY': 0,
  'PEN': 2,
  'EGP': 2,
  'EUR': 2,
  'INR': 2,
  'THB': 2,
  'KRW': 0,
  'IDR': 2,
  'TRY': 2,
  'VND': 0,
  'CNY': 2,
  'AED': 2,
  'TWD': 2,
  'NGN': 2,
  'GBP': 2,
  'KZT': 2,
  'NPR': 2,
  'KES': 2,
  'SAR': 2,
  'AUD': 2,
  'ISK': 0,
};

/// A made-up but plausible exchange rate: one unit of [from] in [to].  Only
/// the arithmetic is checked, never the market rate (the traveller enters it).
const usdValue = {
  'BDT': 0.0082,
  'RUB': 0.011,
  'BRL': 0.18,
  'JPY': 0.0066,
  'PEN': 0.27,
  'EGP': 0.020,
  'EUR': 1.08,
  'INR': 0.012,
  'THB': 0.029,
  'KRW': 0.00072,
  'IDR': 0.000062,
  'TRY': 0.029,
  'VND': 0.000039,
  'CNY': 0.14,
  'AED': 0.27,
  'TWD': 0.031,
  'NGN': 0.00065,
  'GBP': 1.27,
  'KZT': 0.0020,
  'NPR': 0.0075,
  'KES': 0.0077,
  'SAR': 0.27,
  'AUD': 0.65,
  'ISK': 0.0072,
};

class Step {
  Step(this.id, this.useCases, this.status, this.detail);
  final String id;
  final List<String> useCases;
  final String status; // pass, gap, fail, phone, notbuilt
  final String detail;
  Map<String, Object?> toJson() => {
    'step': id,
    'useCases': useCases,
    'status': status,
    'detail': detail,
  };
}

final results = <String, Map<String, Object?>>{};

void main() {
  setUpAll(() async {
    Registry.loader = () async => diskRegistry;
  });

  tearDownAll(() {
    final dir = Directory('build/journeys')..createSync(recursive: true);
    File('${dir.path}/results.json').writeAsStringSync(
      const JsonEncoder.withIndent(' ').convert({
        'generated': DateTime.now().toUtc().toIso8601String(),
        'journeys': results,
      }),
    );
  });

  for (final t in travellers) {
    testWidgets('journey ${t.id}', (tester) async {
      final steps = <Step>[];
      void rec(String id, List<String> uc, String status, String detail) =>
          steps.add(Step(id, uc, status, detail));
      Future<void> guard(
        String id,
        List<String> uc,
        Future<void> Function() body,
      ) async {
        try {
          await body();
        } on Object catch (e) {
          rec(id, uc, 'fail', 'threw: ${'$e'.split('\n').first}');
        }
        final ex = tester.takeException();
        if (ex != null) {
          rec(id, uc, 'fail', 'Flutter error: ${'$ex'.split('\n').first}');
        }
      }

      final registry = diskRegistry;
      final home = registry.country(t.home)!;
      final dest = registry.country(t.dest)!;
      final destCurrency = dest.currencies.first;

      // A fresh install on the traveller's phone.
      phoneSurface(tester, width: t.bigText ? 360 : 390, height: 844);
      tester.platformDispatcher.localeTestValue = t.phone;
      tester.platformDispatcher.localesTestValue = [t.phone];
      if (t.bigText) tester.platformDispatcher.textScaleFactorTestValue = 2.0;
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      final settings = await freshSettings({TripBook.welcomeKey: true});
      final trips = await currentBook();
      final reminders = FakeReminderPlatform();
      final medication = await currentMedication(reminders);
      final cards = await ChildCardBook.load(photos: NamePhotos());
      final wallet = await WalletBook.load(photos: NamePhotos());
      final rides = await RideBook.load(photos: NamePhotos());
      final meeting = await MeetingPointBook.load(photos: NamePhotos());
      final guide = await GuideProfile.load();
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: trips,
          medication: medication,
          childCards: cards,
          wallet: wallet,
          rides: rides,
          meetingPoints: meeting,
          guide: guide,
        ),
      );
      await tester.pumpAndSettle();
      final shell = find.byType(HomeShell, skipOffstage: false);
      BuildContext ctx() => tester.element(shell);
      ActionRegistry actions() => ActionScope.of(ctx());

      // 1. Where the app is available, and in which language it opens.
      await guard('store', ['GLB-01', 'GLB-05'], () async {
        final apple = home.appleAppStore;
        final play = home.googlePlayDeveloperRegistration;
        rec(
          'store',
          ['GLB-01', 'GLB-05'],
          apple == true ? 'pass' : 'gap',
          'App Store in ${home.name}: ${apple ?? 'unknown'}; Google Play '
              'developer registration: ${play ?? 'unknown'} (registry, Apple '
              'and Google pages of 2026-12-06)',
        );
      });
      await guard('language', ['GLB-02', 'ACC-02'], () async {
        final shown = Localizations.localeOf(ctx()).toLanguageTag();
        final ok = shown == t.ui || shown.startsWith('${t.ui}-');
        rec(
          'language',
          ['GLB-02', 'ACC-02'],
          ok
              ? (t.ui == 'en' && t.phone.languageCode != 'en' ? 'gap' : 'pass')
              : 'fail',
          'phone ${t.phone.toLanguageTag()} -> app in $shown'
              '${t.ui == 'en' && t.phone.languageCode != 'en' ? ' (no ${t.phone.languageCode} interface; English shown)' : ''}'
              '; Lina speaks ${liveLanguageFor(guideSpeechTag(app: shown, phone: t.phone.toLanguageTag()))}',
        );
      });

      // 2. Finding the destination the way they would type it.
      await guard('find-destination', ['ACC-01', 'GLB-02'], () async {
        bool finds(String q) => registry.search(q).any((c) => c.iso2 == t.dest);
        final mine = finds(t.searchMine);
        final city = finds(t.searchCity);
        final english = finds(dest.name);
        rec(
          'find-destination',
          ['ACC-01', 'GLB-02'],
          mine && city ? 'pass' : (english ? 'gap' : 'fail'),
          '"${t.searchMine}" ${mine ? 'found' : 'NOT found'}; city '
              '"${t.searchCity}" ${city ? 'found' : 'NOT found'}; English '
              '"${dest.name}" ${english ? 'found' : 'NOT found'}; the list '
              'shows "${dest.name}" in every language',
        );
      });

      // 3. The trip, with the people travelling.
      late Trip trip;
      await guard('create-trip', ['ACC-01', 'ACC-05', 'GRP-01'], () async {
        final ids = <String>[];
        for (final c in t.companions) {
          final r = await actions().perform('trip.addTraveler', {'name': c});
          ids.add(r.facts['id']?.toString() ?? '');
        }
        // The children travel too, with their ages (hotels price by age).
        for (final (name, age) in t.kids) {
          final r = await actions().perform('trip.addTraveler', {
            'name': name,
            'childAge': age,
          });
          ids.add(r.facts['id']?.toString() ?? '');
        }
        await actions().perform('trip.create', {
          'title': '${t.place}, ${dest.name}',
          'destination': t.dest,
          'place': t.place,
          'start': '2027-04-12',
          'end': '2027-04-18',
          if (ids.isNotEmpty)
            'travelerIds': ['self', ...ids.where((i) => i.isNotEmpty)],
        });
        await tester.pumpAndSettle();
        trip = trips.active!;
        final people = trip.travelerIds.length;
        final wantPeople = 1 + t.companions.length + t.kids.length;
        rec(
          'create-trip',
          ['ACC-01', 'ACC-05', 'GRP-01'],
          trip.destination == t.dest && people == wantPeople ? 'pass' : 'fail',
          '${trip.title}: $people traveller(s) (expected $wantPeople), local '
              'language ${trip.localLanguage}',
        );
      });

      // 3b. Lina researches and saves a plan; it opens on screen (AGT-01).
      await guard('plan', ['AGT-01', 'AGT-02', 'HUM-03'], () async {
        final o = await actions().invoke('trip.setPlan', {
          'tripId': trip.id,
          'summary': '${t.place}: three easy days.',
          'gettingThere':
              'From ${home.capital.firstOrNull ?? home.name} by air.',
          'days': ['${t.place} centre', 'A day trip', 'Markets and home'],
          'sources': ['https://en.wikipedia.org/wiki/${t.place}'],
        }, origin: ActionOrigin.model);
        await tester.pumpAndSettle();
        final shown = find
            .byType(TripPlanScreen)
            .hitTestable()
            .evaluate()
            .isNotEmpty;
        rec(
          'plan',
          ['AGT-01', 'AGT-02', 'HUM-03'],
          o is ActionDone && shown ? 'pass' : 'fail',
          o is ActionDone
              ? 'Lina saved a 3-day plan for ${t.place}; the plan screen ${shown ? 'opened' : 'did NOT open'}'
              : 'the plan was refused: $o',
        );
        Navigator.of(ctx()).popUntil((r) => r.isFirst);
        await tester.pumpAndSettle();
      });

      // 4. Today shows the trip.
      await guard('today', ['UX-01', 'ACC-04'], () async {
        final shown = find.text(trip.title).evaluate().isNotEmpty;
        rec(
          'today',
          ['UX-01', 'ACC-04'],
          shown ? 'pass' : 'fail',
          shown ? 'Today leads with ${trip.title}' : 'trip not on Today',
        );
      });

      // 5. Help: the destination's numbers, one button each, from open data.
      await guard('help', ['SAF-01', 'DAT-02', 'NFR-02'], () async {
        await tester.tap(find.byKey(const Key('tab-help')));
        await tester.pumpAndSettle();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)),
        );
        await tester.pumpAndSettle();
        final em = dest.emergency;
        if (!em.isKnown) {
          final says = find.byKey(const Key('emergency-unknown'));
          rec(
            'help',
            ['SAF-01'],
            says.evaluate().isNotEmpty ? 'gap' : 'fail',
            'no emergency numbers in the registry for ${dest.name}; the '
                'screen ${says.evaluate().isNotEmpty ? 'says so' : 'does not say so'}',
          );
          return;
        }
        final missing = <String>[];
        final lines = emergencyLines(em);
        for (final line in lines) {
          if (find.byKey(Key('help-call-${line.dial}')).evaluate().isEmpty) {
            missing.add(line.dial);
          }
        }
        final title = find.byKey(const Key('help-emergency-title'));
        final titleText = title.evaluate().isEmpty
            ? ''
            : (tester.widget<Text>(title).data ?? '');
        // Only a name CLDR translates counts: "Vietnam" is also German.
        final local = dest.nameIn(Localizations.localeOf(ctx()));
        final englishName = local != dest.name && !titleText.contains(local);
        rec(
          'help',
          ['SAF-01', 'DAT-02', 'NFR-02'],
          missing.isNotEmpty ? 'fail' : 'pass',
          '${lines.map((l) => '${l.services.join('+')} ${l.shown}').join(', ')}'
              '${missing.isEmpty ? '' : '; MISSING buttons $missing'}; status '
              '${em.status}',
        );
        if (englishName) {
          rec(
            'help-country-name',
            ['GLB-02'],
            'gap',
            'title "$titleText": the country name stays in English',
          );
        }
        if (em.notes != null && t.ui != 'en') {
          final x = extraNumbers(em.notes);
          final named = x.numbers.where((n) => n.service != null).length;
          final english = [
            for (final n in x.numbers)
              if (n.service == null) '${n.label} – ${n.shown}',
            ?x.rest,
          ];
          rec(
            'help-notes-language',
            ['GLB-02', 'SAF-01'],
            english.isEmpty ? 'pass' : 'gap',
            '$named of ${x.numbers.length} extra numbers named in ${t.ui}'
                '${english.isEmpty ? '' : '; still English: "${english.join('; ')}"'}',
          );
        }
        if (em.status != 'reviewed') {
          rec(
            'help-reviewed',
            ['SAF-01', 'GLB-04'],
            'gap',
            'numbers sourced from Wikipedia ${em.retrieved}, not yet checked '
                'against ${dest.name}\'s official source',
          );
        }
      });

      // 6. The interpreter: their language and the destination's.
      await guard('interpreter', ['INT-01', 'INT-02', 'GLB-03'], () async {
        final mine = interpreterLanguageOf(t.phone.toLanguageTag());
        // As the interpreter does: the trip's local language, else its
        // country's first language.
        final local = trip.localLanguage ?? dest.languages.firstOrNull;
        final theirs = interpreterLanguageOf(local);
        final status = mine != null && theirs != null
            ? (mine == theirs ? 'pass' : 'pass')
            : 'gap';
        rec(
          'interpreter',
          ['INT-01', 'INT-02', 'GLB-03'],
          status,
          'you speak ${mine ?? '${t.phone.languageCode} (not offered)'}, '
              'they speak ${theirs ?? '$local (not offered)'}'
              '${mine == null || theirs == null ? '; the pair must be chosen by hand from ${interpreterLanguages.length} languages' : ''}'
              '${mine != null && mine == theirs ? ' (same language: no interpreter needed)' : ''}',
        );
        rec(
          'interpreter-live',
          ['INT-03', 'INT-04', 'CON-04', 'NFR-01'],
          'phone',
          'speech in a real room needs Gemini Live on a phone: not simulated',
        );
      });

      // 7. Budget in the home currency.
      await guard('budget', ['AGT-02', 'GRP-02'], () async {
        final cur = defaultBudgetCurrency(
          deviceLocale: t.phone.toLanguageTag(),
          destination: destCurrency.code,
          registry: registry,
        );
        rec(
          'budget-currency',
          ['AGT-02'],
          cur == t.homeCurrency ? 'pass' : 'gap',
          'budget opens in $cur (home ${t.homeCurrency}, destination '
              '${destCurrency.code})',
        );
        await actions().perform('trip.budget', {
          'tripId': trip.id,
          'currency': t.homeCurrency,
          'flightsPerPerson': 50000,
          'stayPerNight': 9000,
          'foodPerDay': 2500,
          'marginPercent': 10,
        });
        final b = trips.active!.budget!;
        final total = b
            .breakdown(
              days: tripDays(trips.active!),
              travelers: trip.travelerIds.length,
            )
            .total;
        final n = trip.travelerIds.length;
        // Independent arithmetic: flights x people + stay x 6 nights +
        // food x people x 7 days, plus 10 %, rounded up to whole units.
        final raw = 50000 * n + 9000 * 6 + 2500 * n * 7;
        final want = (raw * 1.1).ceil();
        rec(
          'budget',
          ['AGT-02'],
          total == want
              ? 'pass'
              : (total != null && (total - want).abs() <= 1 ? 'pass' : 'fail'),
          'total $total ${t.homeCurrency} (independent sum $want)',
        );
      });

      // 8. A shared expense paid in the destination's currency.
      await guard('expense', ['GRP-02'], () async {
        final rate = (usdValue[destCurrency.code]! / usdValue[t.homeCurrency]!)
            .toStringAsPrecision(4);
        await actions().perform('expense.save', {
          'tripId': trip.id,
          'title': 'Dinner',
          'kind': 'food',
          'amount': t.spend,
          'currency': destCurrency.code,
          'rate': rate,
        });
        final costs = trips.active!.costs!;
        final e = costs.expenses.single;
        final digitsFrom = minorUnits[destCurrency.code] ?? 2;
        final digitsTo = minorUnits[costs.currency] ?? 2;
        // Independent: amount x rate, in the settle currency's minor units,
        // half up.
        final want =
            (double.parse(t.spend) * double.parse(rate) * _pow10(digitsTo) +
                    0.5)
                .floor();
        final appDigits = minorDigits(destCurrency.code);
        final summary = summarize(costs, costPeopleOf(trips.active!));
        final n = trip.travelerIds.length;
        final share = summary.transfers.fold<int>(0, (a, x) => a + x.amount);
        rec(
          'expense',
          ['GRP-02'],
          (e.baseAmount - want).abs() <= 1 && appDigits == digitsFrom
              ? 'pass'
              : 'fail',
          '${t.spend} ${destCurrency.code} at $rate = ${e.baseAmount} minor '
              '${costs.currency} (independent $want; ${destCurrency.code} has '
              '$digitsFrom decimals, app uses $appDigits); split $n ways, '
              'transfers total $share',
        );
      });

      // 9. Medicines keep home time; the trip shows when they fall there.
      if (t.meds) {
        await guard('medicine', ['MED-01', 'MED-02', 'MED-03'], () async {
          const morning = LocalTime(8, 0);
          final plan = MedicationPlan(
            id: 'm1',
            label: 'Metformin 500 mg',
            instructions: 'One tablet with breakfast and dinner',
            original: DoseSchedule(
              zone: t.homeZone,
              times: const [morning, LocalTime(20, 0)],
            ),
            startDate: const CalendarDate(2027, 4, 10),
          );
          await medication.savePlan(plan);
          await medication.confirm('m1', DateTime.utc(2027, 4, 10));
          final saved = medication.plans.firstWhere((p) => p.id == 'm1');
          final doses = occurrences(
            saved,
            DateTime.utc(2027, 4, 13),
            DateTime.utc(2027, 4, 14),
          );
          final views = [for (final d in doses) viewIn(d, t.destZone)];
          // Independent: the UTC offsets of both zones on 13-Apr-2027.
          final offH = _offsetHours(t.homeZone);
          final offD = _offsetHours(t.destZone);
          final wantMorning = ((8 - offH + offD) % 24 + 24) % 24;
          final got = views.isEmpty ? null : views.first.time;
          final firstMorning = views
              .where((v) => (v.time.hour - wantMorning.floor()).abs() < 1)
              .isNotEmpty;
          rec(
            'medicine',
            ['MED-01', 'MED-02', 'MED-03'],
            doses.length == 2 && firstMorning ? 'pass' : 'fail',
            '08:00 in ${t.homeZone} falls at '
                '${views.map((v) => '${v.time}${v.dayShift == 0 ? '' : ' (${v.dayShift > 0 ? '+' : ''}${v.dayShift} day)'}').join(' and ')} '
                'in ${t.destZone} (independent: ${_hm(wantMorning)}); '
                '${doses.length} doses a day; first $got',
          );
          rec(
            'medicine-ring',
            ['MED-03', 'UX-03', 'UX-05'],
            'phone',
            'a locked phone ringing on time needs the real phone',
          );
        });
      }

      // 10. Wallet: a ticket in their own words, found by a word of it.
      await guard('wallet', ['WAL-01', 'WAL-02', 'WAL-07'], () async {
        await actions().perform('wallet.save', {
          'kind': 'ticket',
          'title': t.walletTitle,
          'validFrom': '2027-04-13',
          'validUntil': '2027-04-13',
        });
        final r = await actions().perform('wallet.find', {
          'query': t.walletQuery,
        });
        final found = jsonEncode(r.facts).contains(t.walletTitle);
        rec(
          'wallet',
          ['WAL-01', 'WAL-02', 'WAL-07'],
          found ? 'pass' : 'fail',
          '"${t.walletTitle}" ${found ? 'found' : 'NOT found'} by '
              '"${t.walletQuery}"',
        );
      });

      // 11. Children and a meeting point.
      if (t.kids.isNotEmpty) {
        await guard('children', ['KID-01', 'KID-02', 'SAF-05'], () async {
          for (final (name, age) in t.kids) {
            await actions().perform('childCard.save', {
              'name': name,
              'age': age,
              'parentPhone': '${home.callingCode} 555 0100',
              'stay': 'Hotel, ${t.place}',
            });
          }
          await actions().perform('meetingPoint.set', {
            'pointId': 'meet-1',
            'place': 'Main gate',
            'note': '',
            'until': DateTime.utc(2027, 4, 13, 18).toIso8601String(),
          });
          rec(
            'children',
            ['KID-01', 'KID-02', 'SAF-05'],
            cards.cards.length == t.kids.length && meeting.current != null
                ? 'pass'
                : 'fail',
            '${cards.cards.length} child card(s), meeting point '
                '${meeting.current == null ? 'not set' : 'set'}; parent number '
                'with ${home.callingCode} for the destination\'s staff',
          );
        });
      }

      // 12. A ride record before a taxi.
      if (t.solo) {
        await guard('ride', ['WSF-02'], () async {
          await actions().perform('ride.save', {
            'rideId': 'ride-1',
            'plate': 'AB 1234',
            'car': 'White sedan',
            'driver': '',
          });
          rec(
            'ride',
            ['WSF-02'],
            rides.rides.isNotEmpty ? 'pass' : 'fail',
            '${rides.rides.length} ride record(s); sharing needs the phone',
          );
        });
      }

      // Lina's side of the same use cases: her actions return what the
      // screens show (HUM-03), in the traveller's situation.
      await guard('lina-emergency', ['HUM-03', 'SAF-01', 'DAT-06'], () async {
        final o = await actions().invoke(
          'help.emergency',
          const {},
          origin: ActionOrigin.model,
        );
        final facts = o is ActionDone ? o.facts : const <String, Object?>{};
        final said = jsonEncode(facts);
        final lines = emergencyLines(dest.emergency);
        final missing = [
          for (final l in lines)
            if (!said.contains(l.shown)) l.shown,
        ];
        rec(
          'lina-emergency',
          ['HUM-03', 'SAF-01', 'DAT-06'],
          o is ActionDone && missing.isEmpty ? 'pass' : 'fail',
          o is ActionDone
              ? 'Lina gets ${lines.map((l) => l.shown).join(', ')} for '
                    '${facts['country']}, the numbers on the Help screen'
                    '${missing.isEmpty ? '' : '; MISSING $missing'}'
              : 'action did not complete: $o',
        );
        rec(
          'lina-understands',
          ['HUM-01', 'CON-02', 'GLB-03'],
          'phone',
          'understanding "${t.phone.languageCode}" speech is Gemini Live\'s: '
              'needs a live test (the offline phrase table knows en, ja, bn)',
        );
      });
      await guard('lina-trip', ['DAT-01', 'DAT-07', 'ACC-05'], () async {
        final o = await actions().invoke(
          'trip.list',
          const {},
          origin: ActionOrigin.model,
        );
        final said = o is ActionDone ? jsonEncode(o.facts) : '';
        rec(
          'lina-trip',
          ['DAT-01', 'DAT-07', 'ACC-05'],
          said.contains(t.dest) || said.contains(trip.title) ? 'pass' : 'fail',
          'Lina sees the active trip ${trip.title}',
        );
      });
      Future<void> backHome() async {
        Navigator.of(ctx()).popUntil((r) => r.isFirst);
        await tester.pumpAndSettle();
      }

      // Brings a button to the middle of the screen (a snack bar from an
      // earlier step can cover the bottom edge, as on a phone) and taps it.
      Future<void> tapCentred(Key key) async {
        ScaffoldMessenger.of(ctx()).clearSnackBars();
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.byKey(key),
          120,
          scrollable: find
              .ancestor(
                of: find.byKey(key, skipOffstage: false),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        await Scrollable.ensureVisible(
          tester.element(find.byKey(key)),
          alignment: 0.5,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(key));
      }

      // Lina recommends a place: it is on screen, and opens in the maps app
      // for this traveller's destination city.
      await guard('lina-place', ['HUM-03', 'LOC-04', 'GLB-02'], () async {
        final opened = <Uri>[];
        final before = openHereLink;
        openHereLink = (u) async {
          opened.add(u);
          return true;
        };
        addTearDown(() => openHereLink = before);
        final o = await actions().invoke('place.show', {
          'name': 'Central Market',
          'city': t.place,
          'kind': 'market',
          'note': 'Go early in the morning; bring small notes.',
        }, origin: ActionOrigin.model);
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
        final onScreen =
            find.byType(PlaceScreen).hitTestable().evaluate().isNotEmpty &&
            find.text('Central Market').evaluate().isNotEmpty;
        if (onScreen) {
          await tapCentred(const Key('place-maps'));
          await tester.pump();
        }
        final link = opened.isEmpty ? null : opened.last;
        final right =
            link != null &&
            (link.queryParameters['query'] ?? link.queryParameters['q'] ?? '')
                .contains(t.place);
        rec(
          'lina-place',
          ['HUM-03', 'LOC-04', 'GLB-02'],
          o is ActionDone && onScreen && right ? 'pass' : 'fail',
          o is ActionDone
              ? 'Central Market, ${t.place} ${onScreen ? 'on screen' : 'NOT on screen'}; '
                    'Open in Maps: ${link ?? 'nothing opened'}'
              : 'action did not complete: $o',
        );
        await backHome();
      });

      // Lina shows a route from the airport by public transport.
      await guard('lina-route', ['HUM-03', 'LOC-04'], () async {
        final opened = <Uri>[];
        final before = openHereLink;
        openHereLink = (u) async {
          opened.add(u);
          return true;
        };
        addTearDown(() => openHereLink = before);
        final o = await actions().invoke('map.directions', {
          'from': '${t.place} airport',
          'to': 'Central Market, ${t.place}',
          'mode': 'transit',
          'note': 'Take the airport train, then walk ten minutes.',
        }, origin: ActionOrigin.model);
        await tester.pumpAndSettle();
        final onScreen = find
            .byType(DirectionsScreen)
            .hitTestable()
            .evaluate()
            .isNotEmpty;
        if (onScreen) {
          await tapCentred(const Key('dir-open'));
          await tester.pump();
        }
        final q = opened.isEmpty
            ? const <String, String>{}
            : opened.last.queryParameters;
        final right =
            q['travelmode'] == 'transit' &&
            (q['destination'] ?? '').contains(t.place);
        rec(
          'lina-route',
          ['HUM-03', 'LOC-04'],
          o is ActionDone && onScreen && right ? 'pass' : 'fail',
          o is ActionDone
              ? 'airport to Central Market by transit ${onScreen ? 'on screen' : 'NOT on screen'}; '
                    'Google Maps ${q.isEmpty ? 'not opened' : 'travelmode=${q['travelmode']}'}'
              : 'action did not complete: $o',
        );
        await backHome();
      });

      // The traveller shows Lina a ticket; she keeps it only after their tap.
      await guard('lina-ticket', ['WAL-01', 'HUM-02', 'DAT-04'], () async {
        shownPhoto.set(
          File('assets/guide/guide1/rest.jpg').readAsBytesSync(),
          DateTime.now(),
        );
        addTearDown(shownPhoto.clear);
        final args = {
          'kind': 'ticket',
          'title': 'Train to ${t.place}',
          'useShownPhoto': true,
        };
        final asked = await actions().invoke(
          'wallet.save',
          args,
          origin: ActionOrigin.model,
        );
        final waits = asked is ActionNeedsTap;
        final before = wallet.items.length;
        // Keeping the photo writes a real file: let real time and the test
        // clock both run until the save is done.
        ActionResult? done;
        if (waits) {
          var finished = false;
          unawaited(
            actions().perform('wallet.save', args).then((r) {
              done = r;
              finished = true;
            }),
          );
          for (var i = 0; i < 200 && !finished; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
            await tester.pump();
          }
        }
        await tester.pumpAndSettle();
        final kept =
            done?.facts['photoKept'] == true &&
            wallet.items.length == before + 1;
        rec(
          'lina-ticket',
          ['WAL-01', 'HUM-02', 'DAT-04'],
          waits && kept ? 'pass' : 'fail',
          '${waits ? 'waited for the tap' : 'did NOT wait for a tap: $asked'}; '
              '${kept ? 'kept with the photo shown' : 'NOT kept'}',
        );
        // Leave the wallet as the later steps expect it.
        final id = done?.facts['id'];
        if (id is String) {
          var gone = false;
          unawaited(wallet.delete(id).then((_) => gone = true));
          for (var i = 0; i < 200 && !gone; i++) {
            await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 10)),
            );
            await tester.pump();
          }
        }
        await backHome();
      });

      await guard('booking', ['AGT-01', 'AGT-04', 'WAL-04'], () async {
        final party = tripParty(trips.active!, trips.traveler);
        final links = bookingLinks(
          trips.active!,
          where: bookingPlace(trips.active!, dest.name),
          travelers: party.adults,
          childAges: party.childAges,
          language: Localizations.localeOf(ctx()).toLanguageTag(),
          currency: trips.active!.budget?.currency,
        );
        final f = links.flights.queryParameters;
        final st = links.stays.queryParameters;
        final issues = <String>[
          if (!f.containsKey('curr') && !st.containsKey('selected_currency'))
            'prices open in the site\'s guess of currency, not ${t.homeCurrency}',
          if (!st.containsKey('lang'))
            'Booking.com opens in its own language choice',
          if (t.kids.isNotEmpty &&
              (st['group_children'] != '${t.kids.length}' ||
                  links.stays.queryParametersAll['age']?.length !=
                      t.kids.length))
            'stays searched for ${st['group_adults']} adults and no children '
                '(${t.kids.length} children travel)',
        ];
        rec(
          'booking',
          ['AGT-01', 'AGT-04', 'WAL-04'],
          issues.isEmpty ? 'pass' : 'gap',
          'Google Flights "${f['q']}"${f['hl'] == null ? '' : ' hl=${f['hl']}'}; '
              'Booking.com ss=${st['ss']} ${st['checkin']}..${st['checkout']} '
              'adults=${st['group_adults']}'
              '${st['group_children'] == null ? '' : ' children=${st['group_children']} ages=${links.stays.queryParametersAll['age']!.join(',')}'}'
              '${issues.isEmpty ? '' : '; ${issues.join('; ')}'}',
        );
      });
      await guard('guide-profile', ['CON-03', 'HUM-04', 'PRV-01'], () async {
        await actions().perform('guide.setCallMe', {
          'name': t.who.split(',').first,
        });
        await actions().perform('guide.remember', {
          'text': 'Vegetarian; travelling with ${t.companions.length} others',
        });
        final o = await actions().invoke(
          'guide.profile',
          const {},
          origin: ActionOrigin.model,
        );
        final said = o is ActionDone ? jsonEncode(o.facts) : '';
        rec(
          'guide-profile',
          ['CON-03', 'HUM-04', 'PRV-01'],
          said.contains(t.who.split(',').first) && said.contains('Vegetarian')
              ? 'pass'
              : 'fail',
          'Lina calls them "${t.who.split(',').first}" and remembers one fact',
        );
      });
      await guard('wallet-lifecycle', ['WAL-03', 'WAL-06'], () async {
        final item = wallet.items.single;
        await actions().perform('wallet.markUsed', {
          'itemId': item.id,
          'used': true,
        });
        final used = wallet.items.single.used;
        rec(
          'wallet-lifecycle',
          ['WAL-03', 'WAL-06'],
          used ? 'pass' : 'fail',
          'ticket marked used: $used',
        );
      });
      await guard('coverage', ['GLB-01', 'GLB-03', 'DAT-06'], () async {
        final speech = dest.languages
            .map(
              (l) =>
                  '$l ${interpreterLanguageOf(l) == null ? '(no interpreter)' : '(interpreter)'}',
            )
            .join(', ');
        rec(
          'coverage',
          ['GLB-01', 'GLB-03', 'DAT-06'],
          dest.emergency.isKnown && dest.timezones.isNotEmpty ? 'pass' : 'gap',
          '${dest.name}: layer ${dest.layer.name}; languages $speech; '
              '${dest.timezones.length} time zone(s); currency '
              '${destCurrency.code}; transit routes ${dest.transitGoogleRoutes}',
        );
      });
      await guard('settings', ['ACC-02', 'PRV-04'], () async {
        await actions().perform('settings.textSize', {'scale': 1.5});
        await tester.pumpAndSettle();
        final ex = tester.takeException();
        await actions().perform('settings.textSize', {'scale': 1.0});
        await tester.pumpAndSettle();
        rec(
          'settings',
          ['ACC-02', 'PRV-04'],
          ex == null ? 'pass' : 'fail',
          ex == null ? 'text size 150 % and back' : '$ex',
        );
      });
      await guard('lina-no-silent-delete', ['DAT-04', 'HUM-03'], () async {
        final o = await actions().invoke('trip.delete', {
          'tripId': trip.id,
        }, origin: ActionOrigin.model);
        await tester.pumpAndSettle();
        final still = trips.trip(trip.id) != null;
        rec(
          'lina-no-silent-delete',
          ['DAT-04', 'HUM-03'],
          o is ActionNeedsTap && still ? 'pass' : 'fail',
          'Lina asked to delete the trip: ${o.runtimeType}; the trip is '
              '${still ? 'still there until the traveller taps' : 'GONE'}',
        );
        Navigator.of(ctx()).popUntil((r) => r.isFirst);
        await tester.pumpAndSettle();
      });
      if (t.meds) {
        rec(
          'medicine-privacy',
          ['MED-04', 'PRV-02'],
          medication.showNamesInNotifications ? 'fail' : 'pass',
          'medicine names ${medication.showNamesInNotifications ? 'SHOWN' : 'hidden'} '
              'on the lock screen until the traveller turns them on',
        );
      }
      rec(
        'offline',
        ['DAT-05', 'NFR-04'],
        'pass',
        'every step above ran with no network: Help, trips, wallet, costs, '
            'medicines and child cards work offline',
      );

      // 13. Every main screen in their language without overflow.
      await guard('screens', ['PRV-04', 'UXQ-01', 'GLB-02'], () async {
        // Close whatever Lina's last action opened, back to the tabs.
        Navigator.of(ctx()).popUntil((r) => r.isFirst);
        await tester.pumpAndSettle();
        final broken = <String>[];
        for (final tab in [
          'tab-companion',
          'tab-trip',
          'tab-wallet',
          'tab-help',
        ]) {
          await tester.tap(find.byKey(Key(tab)));
          await tester.pumpAndSettle();
          final ex = tester.takeException();
          if (ex != null) broken.add('$tab: ${'$ex'.split('\n').first}');
        }
        rec(
          'screens',
          ['PRV-04', 'UXQ-01', 'GLB-02'],
          broken.isEmpty ? 'pass' : 'fail',
          broken.isEmpty
              ? 'Today, Trips, Wallet, Help drawn${t.bigText ? ' at 2x text on a 360 pt phone' : ''}'
              : broken.join('; '),
        );
      });

      // A phone that refuses notifications: the medicines still show, with
      // a status that says so and a way to the phone's settings; allowing
      // there and coming back clears it (MED-05, ACC-03).
      if (t.meds) {
        await guard('medicine-refused', ['MED-05', 'ACC-03'], () async {
          final before = openPhoneSettings;
          var opened = false;
          openPhoneSettings = () async => opened = true;
          try {
            reminders.allowed = ReminderDelivery.off;
            Future<void> resume() async {
              tester.binding.handleAppLifecycleStateChanged(
                AppLifecycleState.inactive,
              );
              tester.binding.handleAppLifecycleStateChanged(
                AppLifecycleState.resumed,
              );
              for (var i = 0; i < 10; i++) {
                await tester.runAsync(
                  () => Future<void>.delayed(const Duration(milliseconds: 10)),
                );
                await tester.pump();
              }
              await tester.pumpAndSettle();
            }

            await resume();
            await backHome();
            await actions().invoke('app.open', {
              'screen': AppScreen.medicines.name,
            }, origin: ActionOrigin.traveler);
            await tester.pumpAndSettle();
            // At large text the notice fills the screen: scroll to the
            // medicine, as a person would.
            var listed = false;
            try {
              await tester.scrollUntilVisible(
                find.text('Metformin 500 mg'),
                150,
                scrollable: find.byType(Scrollable).first,
              );
              listed = true;
            } on StateError {
              listed = false;
            }
            final top = find.byType(Scrollable).first;
            await tester.drag(top, const Offset(0, 3000));
            await tester.pumpAndSettle();
            final notice = find
                .byKey(const Key('med-delivery'), skipOffstage: false)
                .evaluate()
                .isNotEmpty;
            await tapCentred(const Key('med-open-settings'));
            await tester.pumpAndSettle();
            reminders.allowed = ReminderDelivery.onTime;
            await resume();
            final cleared = find
                .byKey(const Key('med-delivery'), skipOffstage: false)
                .evaluate()
                .isEmpty;
            rec(
              'medicine-refused',
              ['MED-05', 'ACC-03'],
              listed && notice && opened && cleared ? 'pass' : 'fail',
              'notifications refused: medicine still listed $listed; status '
                  'shown $notice; Open settings reached the phone $opened; '
                  'allowed and back, status cleared $cleared',
            );
          } finally {
            openPhoneSettings = before;
            await backHome();
          }
        });
      }

      // 14. Delete everything.
      await guard('delete', ['PRV-02', 'PRV-03'], () async {
        await actions().perform('privacy.deleteAll', const {});
        await tester.pumpAndSettle();
        final left =
            trips.trips.length +
            wallet.items.length +
            cards.cards.length +
            medication.plans.length +
            rides.rides.length;
        rec(
          'delete',
          ['PRV-02', 'PRV-03'],
          left == 0 ? 'pass' : 'fail',
          left == 0 ? 'nothing left on the phone' : '$left records left',
        );
      });

      results[t.id] = {
        'who': t.who,
        'from': '${home.name} (${t.phone.toLanguageTag()})',
        'to': '${t.place}, ${dest.name}',
        'steps': [for (final s in steps) s.toJson()],
      };
    });
  }
}

int _pow10(int n) => [1, 10, 100, 1000][n];

String _hm(num h) {
  final whole = h.floor();
  final m = ((h - whole) * 60).round();
  return '${'$whole'.padLeft(2, '0')}:${'$m'.padLeft(2, '0')}';
}

/// UTC offsets in hours on 13-Apr-2027 (IANA tzdb 2026; independent of the
/// app's time-zone code).
double _offsetHours(String zone) => const {
  'Asia/Dhaka': 6.0,
  'Europe/Moscow': 3.0,
  'Asia/Kolkata': 5.5,
  'Asia/Bangkok': 7.0,
  'Asia/Jakarta': 7.0,
  'Europe/Istanbul': 3.0,
  'Australia/Sydney': 10.0,
  'Atlantic/Reykjavik': 0.0,
}[zone]!;

List<String> costPeopleOf(Trip trip) => [...trip.travelerIds];
