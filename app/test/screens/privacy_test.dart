/// WP-23 (PRV-01, PRV-02): what the phone keeps, what leaves it, and
/// deleting everything, on the traveler's tap only.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/conversation/live_session.dart'
    show LivePause, pausedTalk;
import 'package:travelbuddy/core/data_export.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/meeting_point_book.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/safety/ride_book.dart';
import 'package:travelbuddy/screens/privacy_screen.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';

import '../helpers.dart';

/// Photos kept by name only, with the deletions recorded.
class NamePhotos implements PhotoStore {
  final List<String> removed = [];
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => null;
  @override
  Future<String> keep(String sourcePath, String recordId) async =>
      '$recordId.jpg';
  @override
  Future<void> remove(String name) async => removed.add(name);
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

class World {
  late AppSettings settings;
  late TripBook trips;
  late MedicationBook medication;
  late ChildCardBook cards;
  late WalletBook wallet;
  late RideBook rides;
  late MeetingPointBook meeting;
  late GuideProfile guide;
  final reminders = FakeReminderPlatform()..asked = true;
  final cardPhotos = NamePhotos();
  final walletPhotos = NamePhotos();
  final ridePhotos = NamePhotos();

  /// Every kind of data, a set-aside copy and the server's install code.
  static Future<World> make() async {
    final w = World();
    w.settings = await freshSettings({
      WorkerClient.installKey: 'install-abc',
      // An unreadable trip store from an earlier run, kept aside.
      '${TripBook.storeKey}.corrupt.2026-12-01T00:00:00Z': '{"trips":[{"id":',
    });
    await w.settings.setTextScale(1.3);
    w.trips = await currentBook();
    w.medication = await currentMedication(w.reminders);
    w.cards = await ChildCardBook.load(photos: w.cardPhotos);
    w.wallet = await WalletBook.load(photos: w.walletPhotos);
    w.rides = await RideBook.load(photos: w.ridePhotos);
    w.meeting = await MeetingPointBook.load(photos: NamePhotos());
    await w.meeting.replaceWith(
      MeetingPoint(
        id: w.meeting.newId(),
        place: 'Big clock',
        until: DateTime.now().toUtc().add(const Duration(hours: 2)),
      ),
    );
    await w.rides.save(
      RideRecord(
        id: w.rides.newId(),
        plate: 'KA01AB1234',
        at: DateTime.now().toUtc(),
        photo: 'taxi.jpg',
      ),
    );
    w.guide = await GuideProfile.load();
    final mum = await w.trips.addTraveler(name: 'Mum');
    await w.trips.createTrip(
      title: 'Kyoto',
      destination: 'JP',
      travelerIds: [mum.id],
    );
    final today = CalendarDate.fromDateTime(DateTime.now());
    await w.medication.savePlan(
      MedicationPlan(
        id: w.medication.newId(),
        label: 'Metformin',
        instructions: '',
        original: DoseSchedule(
          zone: 'UTC',
          times: [LocalTime.parse('08:00'), LocalTime.parse('20:00')],
        ),
        startDate: today,
      ),
    );
    // A confirmed plan has reminders (once the app gives their texts).
    await w.medication.confirm(
      w.medication.plans.single.id,
      DateTime.now().toUtc(),
    );
    await w.cards.save(
      ChildCard(
        id: w.cards.newId(),
        name: 'Ana',
        parentPhone: '1',
        photo: 'ana.jpg',
      ),
    );
    await w.wallet.save(
      WalletItem(
        id: w.wallet.newId(),
        kind: WalletKind.ticket,
        title: 'Train',
        photo: 'train.jpg',
      ),
    );
    await w.guide.setCallMe('Abhi');
    await w.guide.remember('Likes window seats', DateTime.utc(2026, 12, 1));
    return w;
  }

  Widget app() => TravelBuddyApp(
    settings: settings,
    book: trips,
    medication: medication,
    childCards: cards,
    wallet: wallet,
    rides: rides,
    meetingPoints: meeting,
    guide: guide,
    home: const PrivacyScreen(),
  );
}

/// Photos kept as real files in a folder, so the export can attach them.
class DirPhotos implements PhotoStore {
  DirPhotos(this.dir);
  final Directory dir;
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => '${dir.path}/$name';
  @override
  Future<String> keep(String sourcePath, String recordId) async =>
      '$recordId.jpg';
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 40 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump();
  }
}

void main() {
  group('export my data (PRV-01, PRV-02)', () {
    testWidgets('every kind of data goes into one readable file, shared only '
        'through the share sheet', (tester) async {
      phoneSurface(tester, height: 1600);
      final w = await World.make();
      String? file;
      List<String>? photos;
      String? subject;
      final original = exportSharer;
      exportSharer = (f, p, s) async {
        file = f;
        photos = p;
        subject = s;
      };
      addTearDown(() => exportSharer = original);
      await tester.pumpWidget(w.app());
      await tester.pumpAndSettle();
      final button = find.byKey(const Key('privacy-export'));
      await tester.scrollUntilVisible(button, 200);
      await tester.pumpAndSettle();
      expect(
        tester.widget<Text>(find.byKey(const Key('privacy-export-text'))).data,
        contains('Lina remembers'),
      );
      await tester.tap(button);
      await _pumpUntil(tester, () => file != null);
      expect(subject, 'My TravelBuddy data');
      expect(file!.split('/').last, startsWith('travelbuddy-data-'));
      expect(file, endsWith('.json'));
      final text = (await tester.runAsync(() => File(file!).readAsString()))!;
      final j = jsonDecode(text) as Map<String, Object?>;
      expect(j['app'], 'TravelBuddy');
      expect(j['trips'], contains(containsPair('title', 'Kyoto')));
      expect(j['travelers'], contains(containsPair('name', 'Mum')));
      expect(
        (j['medicines']! as List).single,
        containsPair('label', 'Metformin'),
      );
      expect((j['wallet']! as List).single, containsPair('title', 'Train'));
      expect((j['childCards']! as List).single, containsPair('name', 'Ana'));
      expect((j['rides']! as List).single, containsPair('plate', 'KA01AB1234'));
      expect(
        (j['meetingPoints']! as List).single,
        containsPair('place', 'Big clock'),
      );
      final guide = j['guide']! as Map;
      expect(guide['callMe'], 'Abhi');
      expect(
        (guide['memories']! as List).single,
        containsPair('text', 'Likes window seats'),
      );
      expect(text, contains('\n  "trips": ['), reason: 'readable, indented');
      expect(photos, isEmpty, reason: 'no photo files exist in this world');
      expect(
        (j['trips']! as List).length,
        w.trips.trips.length,
        reason: 'every trip',
      );
    });

    test('the photos a record names are attached when they exist', () async {
      await freshSettings();
      final dir = await Directory.systemTemp.createTemp('photos');
      addTearDown(() => dir.delete(recursive: true));
      File('${dir.path}/train.jpg').writeAsBytesSync([1, 2, 3]);
      final wallet = await WalletBook.load(photos: DirPhotos(dir));
      for (final (title, photo) in [
        ('Train', 'train.jpg'),
        ('Lost photo', 'gone.jpg'),
      ]) {
        await wallet.save(
          WalletItem(
            id: wallet.newId(),
            kind: WalletKind.ticket,
            title: title,
            photo: photo,
          ),
        );
      }
      final e = buildExport(
        trips: await currentBook(),
        medication: await currentMedication(FakeReminderPlatform()),
        wallet: wallet,
        now: DateTime.utc(2027, 1, 2),
        appVersion: '0.1.0',
      );
      expect(e.photos, [
        '${dir.path}/train.jpg',
      ], reason: 'a missing file is left out');
      final j = jsonDecode(e.json) as Map;
      expect((j['wallet']! as List).map((i) => (i as Map)['title']), [
        'Train',
        'Lost photo',
      ]);
      expect(j.containsKey('childCards'), isFalse, reason: 'not loaded');
      expect(
        DataExport.fileName(DateTime(2027, 1, 2)),
        'travelbuddy-data-2027-01-02.json',
      );
    });

    testWidgets('a failure is said on the page', (tester) async {
      phoneSurface(tester, height: 1600);
      final w = await World.make();
      final original = exportSharer;
      exportSharer = (f, p, s) async => throw StateError('no share sheet');
      addTearDown(() => exportSharer = original);
      await tester.pumpWidget(w.app());
      await tester.pumpAndSettle();
      final button = find.byKey(const Key('privacy-export'));
      await tester.scrollUntilVisible(button, 200);
      await tester.pumpAndSettle();
      await tester.tap(button);
      final failed = find.byKey(const Key('privacy-export-failed'));
      await _pumpUntil(tester, () => failed.evaluate().isNotEmpty);
      expect(
        find.text('The file could not be made. Try again.'),
        findsOneWidget,
      );
    });
  });

  testWidgets('the page counts what the phone keeps and says what leaves it', (
    tester,
  ) async {
    phoneSurface(tester, height: 1600);
    final w = await World.make();
    var opened = 0;
    final original = openPhoneSettings;
    openPhoneSettings = () async {
      opened++;
      return true;
    };
    addTearDown(() => openPhoneSettings = original);
    await tester.pumpWidget(w.app());
    await tester.pumpAndSettle();
    String countOf(String key) => tester
        .widget<Text>(
          find
              .descendant(
                of: find.byKey(Key('privacy-count-$key')),
                matching: find.byType(Text),
              )
              .last,
        )
        .data!;
    expect(countOf('trips'), '1');
    expect(countOf('wallet'), '1');
    expect(countOf('cards'), '1');
    expect(countOf('rides'), '1');
    expect(countOf('meeting'), '1');
    expect(countOf('medicines'), '1');
    expect(countOf('memories'), '1');
    expect(find.text('No advertising, no tracking, no analytics.'), findsOne);
    for (final k in [
      'lina',
      'face',
      'maps',
      'server',
      'booking',
      'checkin',
      'groups',
      'group-where',
      'group-vote',
    ]) {
      await tester.scrollUntilVisible(find.byKey(Key('privacy-sent-$k')), 200);
      expect(find.byKey(Key('privacy-sent-$k')), findsOneWidget, reason: k);
    }
    await tester.scrollUntilVisible(
      find.byKey(const Key('privacy-open-settings')),
      200,
    );
    await tester.ensureVisible(find.byKey(const Key('privacy-open-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('privacy-open-settings')));
    await tester.pump();
    expect(opened, 1);
  });

  testWidgets('delete everything: nothing is left but the settings', (
    tester,
  ) async {
    phoneSurface(tester, height: 1600);
    final w = await World.make();
    await tester.pumpWidget(w.app());
    await tester.pumpAndSettle();
    expect(w.reminders.scheduled, isNotEmpty, reason: 'reminders were set');
    pausedTalk = LivePause(
      handle: 'h',
      endedAt: DateTime.now(),
      linaSaid: 'Kyoto',
    );
    await tester.scrollUntilVisible(
      find.byKey(const Key('privacy-delete')),
      200,
    );
    await tester.ensureVisible(find.byKey(const Key('privacy-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('privacy-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('privacy-confirm-delete')));
    await tester.pumpAndSettle();
    expect(find.text('Everything is deleted.'), findsOneWidget);

    expect(w.trips.trips, isEmpty);
    expect(w.trips.travelers, isEmpty, reason: 'names of travelers too');
    expect(pausedTalk, isNull, reason: 'the conversation kept to continue');
    expect(w.medication.plans, isEmpty);
    expect(w.reminders.scheduled, isEmpty, reason: 'reminders cancelled');
    expect(w.cards.cards, isEmpty);
    expect(w.cardPhotos.removed, contains('ana.jpg'));
    expect(w.wallet.items, isEmpty);
    expect(w.walletPhotos.removed, contains('train.jpg'));
    expect(w.rides.rides, isEmpty);
    expect(w.meeting.records, isEmpty);
    expect(w.ridePhotos.removed, contains('taxi.jpg'));
    expect(w.guide.memories, isEmpty);
    expect(w.guide.callMe, isNull);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(WorkerClient.installKey), isNull);
    expect(
      prefs.getKeys().where((k) => k.contains('.corrupt.')),
      isEmpty,
      reason: 'set-aside copies too',
    );
    expect(prefs.getBool(TripBook.welcomeKey), isNull);
    // Settings say nothing about the traveler: they stay.
    expect(w.settings.textScale, 1.3);
    // Stored that way: a fresh start finds nothing.
    expect((await currentBook()).trips, isEmpty);
    expect((await WalletBook.load(photos: NamePhotos())).items, isEmpty);
  });

  testWidgets('cancelled: nothing is deleted', (tester) async {
    phoneSurface(tester, height: 1600);
    final w = await World.make();
    await tester.pumpWidget(w.app());
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('privacy-delete')),
      200,
    );
    await tester.ensureVisible(find.byKey(const Key('privacy-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('privacy-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(w.trips.trips, hasLength(1));
    expect(w.wallet.items, hasLength(1));
  });

  test('Lina can only prepare it: the traveler taps', () async {
    final w = await World.make();
    final registry = buildAppActionsFor(w);
    final o = await registry.invoke(
      'privacy.deleteAll',
      const {},
      origin: ActionOrigin.model,
    );
    expect(o, isA<ActionNeedsTap>());
    expect(w.trips.trips, hasLength(1));
  });

  testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
    phoneSurface(tester, width: 320, height: 900);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final w = await World.make();
    await tester.pumpWidget(w.app());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}

ActionRegistry buildAppActionsFor(World w) =>
    ActionRegistry()..registerAll(privacyActionsFor(w));

List<AppAction> privacyActionsFor(World w) => privacyActions(
  trips: w.trips,
  medication: w.medication,
  childCards: w.cards,
  wallet: w.wallet,
  rides: w.rides,
  meetingPoints: w.meeting,
  guide: w.guide,
);
