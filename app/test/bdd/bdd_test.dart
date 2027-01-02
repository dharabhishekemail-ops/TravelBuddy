/// BDD and user-experience tests with simulation (WP-29, HUM-03, UX-01,
/// SAF-01).  Scenarios live in test/bdd/features/*.feature in plain English;
/// each runs against the real app in a phone-sized test window.  See
/// docs/testing/BDD.md.
library;

import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show ByteData, FontLoader, MethodChannel;
import 'package:flutter/rendering.dart' show SemanticsNode;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/trips/group_vote.dart';
import 'package:travelbuddy/trips/group_where.dart';
import 'package:travelbuddy/trips/group_vote_screen.dart';
import 'package:travelbuddy/trips/group_where_screen.dart';
import 'package:travelbuddy/trips/shared_trip.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/presenter.dart';
import 'package:travelbuddy/conversation/live_session.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/registry/coverage_screen.dart';
import 'package:travelbuddy/registry/registry.dart';
import 'package:travelbuddy/screens/companion_screen.dart';
import 'package:travelbuddy/safety/checkin.dart';
import 'package:travelbuddy/safety/checkin_screen.dart';
import 'package:travelbuddy/screens/family_screen.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/screens/settings_screen.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/models.dart' show CalendarDate, tripDays;
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/trips/trip_editor.dart' show TripEditorScreen;
import 'package:travelbuddy/guide/guide_screen.dart' show GuideScreen;
import 'package:travelbuddy/screens/lost_screen.dart';
import 'package:travelbuddy/conversation/shown_photo.dart';
import 'package:travelbuddy/guide/tap_request.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../helpers.dart';
import '../safety/fake_checkin.dart';
import '../safety/fake_sos.dart';
import '../conversation/fakes.dart';
import 'gherkin.dart';

import 'package:travelbuddy/guide/conversation_screen.dart';
import 'package:travelbuddy/guide/guide_profile.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/screens/privacy_screen.dart';
import 'package:travelbuddy/guide/talk_limit.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/guide/lina_call.dart';
import 'package:travelbuddy/kids/child_card_book.dart';
import 'package:travelbuddy/kids/child_card_screens.dart'
    show ChildCardFace, ChildCardListScreen, ChildCardView;
import 'package:travelbuddy/kids/meeting_point_book.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/safety/ride_book.dart';
import 'package:travelbuddy/safety/sos.dart';
import 'package:travelbuddy/safety/sos_screen.dart';
import 'package:travelbuddy/safety/ride_screens.dart'
    show RideView, ridePicker, rideSharer;
import 'package:travelbuddy/trips/costs.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/trips/expenses_screen.dart';
import 'package:travelbuddy/trips/plan_screen.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/location/directions.dart';
import 'package:travelbuddy/location/place_card.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/travel/flight_screens.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/travel/stays.dart';
import 'package:travelbuddy/trips/shared_trip_screen.dart';

import '../travel/flights_test.dart' show FakeSupply;
import '../travel/stays_test.dart' show FakeStays;
import '../trips/fake_group_server.dart';
import 'sim_lina.dart';

part 'workflow_steps.dart';

/// The phone's link opener: records what the app asked it to open.
class FakeLauncher extends Fake
    with MockPlatformInterfaceMixin
    implements UrlLauncherPlatform {
  bool canCall = true;
  final List<String> opened = [];

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> canLaunch(String url) async => canCall;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    if (!canCall) return false;
    opened.add(url);
    return true;
  }
}

/// Wallet photos that are only names: the scenarios never read the files.
class NoPhotos implements PhotoStore {
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => null;
  @override
  Future<String> keep(String sourcePath, String recordId) async =>
      '$recordId.jpg';
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

/// Photos that have a path (which need not exist): a card shows the kept
/// file, and an unreadable one falls back to its placeholder.
class NamedPhotos extends NoPhotos {
  @override
  String? fileFor(String name) => '${Directory.systemTemp.path}/tb-bdd/$name';
}

/// Everything one scenario knows.
class World {
  late TripBook trips;
  late AppSettings settings;
  late WalletBook wallet;
  late MedicationBook medication;
  late FakeReminderPlatform reminders;
  bool settingsOpened = false;
  FakeWorker? worker;
  late ChildCardBook cards;
  late RideBook rides;
  late GuideProfile guide;
  late MeetingPointBook meeting;
  late FakeLauncher launcher;
  FakeSupply? flights;
  State? conversation;
  Reply? reply;
  double textScale = 1;

  // Lina's real live session, against stand-ins for Gemini Live and the server.
  LiveSession? live;
  FakeTransport? liveTransport;
  Map<String, Object?>? liveFacts;
  ActionDone? liveDone;
}

late World w;

Element shell(WidgetTester t) =>
    t.element(find.byType(HomeShell, skipOffstage: false));
Presenter presenter(WidgetTester t) => PresenterScope.maybeOf(shell(t))!;
ActionRegistry actions(WidgetTester t) => ActionScope.of(shell(t));

const screens = <String, Type>{
  'Help': HelpScreen,
  'Settings': SettingsScreen,
  'Trips': TripScreen,
  'Wallet': WalletScreen,
  'Medicines': MedicationListScreen,
  'country': CoverageCard,
};

Type screenFor(AppScreen s) => switch (s) {
  AppScreen.today => CompanionScreen,
  AppScreen.help => HelpScreen,
  AppScreen.settings => SettingsScreen,
  AppScreen.trips || AppScreen.trip => TripScreen,
  AppScreen.wallet => WalletScreen,
  AppScreen.walletItem => WalletItemView,
  AppScreen.medicines => MedicationListScreen,
  AppScreen.expenses => ExpensesScreen,
  AppScreen.country => CoverageCard,
  AppScreen.childCard => ChildCardView,
  AppScreen.here => HereScreen,
  AppScreen.lost => LostScreen,
  AppScreen.childCards => ChildCardListScreen,
  _ => throw TestFailure('no screen mapping for $s'),
};

Future<void> ensureApp(WidgetTester t) async {
  if (find.byType(HomeShell, skipOffstage: false).evaluate().isNotEmpty) {
    return;
  }
  await w.settings.setTextScale(w.textScale);
  await t.pumpWidget(
    TravelBuddyApp(
      settings: w.settings,
      book: w.trips,
      medication: w.medication,
      wallet: w.wallet,
      childCards: w.cards,
      rides: w.rides,
      guide: w.guide,
      meetingPoints: w.meeting,
    ),
  );
  await t.pumpAndSettle();
}

/// Text on screen containing [text] as a whole word or number: "119" does
/// not match inside "#7119", "Rome" not inside "Romeo".
Finder token(String text) {
  final re = RegExp(
    '(?<![\\w#])${RegExp.escape(text)}(?![\\w])',
    unicode: true,
  );
  return find.byWidgetPredicate(
    (w) =>
        (w is Text && re.hasMatch(w.data ?? w.textSpan?.toPlainText() ?? '')) ||
        (w is RichText && re.hasMatch(w.text.toPlainText())),
  );
}

/// Checks a person can see [text]: on the page on top, scrolled into view.
Future<void> expectVisible(WidgetTester t, String text) async {
  final f = token(text);
  expect(f, findsWidgets, reason: '"$text" is not on the screen');
  await t.ensureVisible(f.first);
  await t.pumpAndSettle();
  expect(f.hitTestable(), findsWidgets, reason: '"$text" is hidden');
}

/// Lina and the screen agree on [r]: the action completed, the screen it
/// names is on top, and every fact she states is visible there.
Future<void> checkSync(WidgetTester t, Reply r) async {
  final o = r.outcome;
  expect(o, isA<ActionDone>(), reason: 'Lina did not complete an action');
  final show = (o! as ActionDone).record.result.show;
  expect(show, isNotNull, reason: 'the action named nothing to show');
  expect(presenter(t).shown, show, reason: 'the screen shows something else');
  final page = screenFor(show!.screen);
  expect(
    find.byType(page).hitTestable(),
    findsWidgets,
    reason: '$page is not the screen on top',
  );
  for (final q in r.quoted) {
    await expectVisible(t, q);
  }
}

/// Asks the simulated Lina on the test's clock, frame by frame, like the
/// rest of the app; her reply once the screen has settled.
Future<Reply> _askLina(WidgetTester t, String request) async {
  await ensureApp(t);
  Reply? reply;
  Object? error;
  SimLina(actions(t))
      .ask(request)
      .then(
        (r) => reply = r,
        onError: (Object e) {
          error = e;
        },
      );
  for (var i = 0; i < 100 && reply == null && error == null; i++) {
    await t.pump(const Duration(milliseconds: 20));
  }
  if (error != null) throw TestFailure('Lina failed: $error');
  if (reply == null) throw TestFailure('Lina did not answer within 2 s');
  await t.pumpAndSettle();
  return reply!;
}

/// Waits on the test clock for [f] and [until].
Future<void> settle(
  WidgetTester t,
  Future<void> f, {
  required bool Function() until,
}) async {
  var done = false;
  Object? error;
  unawaited(
    f.then(
      (_) {
        done = true;
      },
      onError: (Object e) {
        error = e;
      },
    ),
  );
  for (var i = 0; i < 200 && !(done && until()) && error == null; i++) {
    await t.pump(const Duration(milliseconds: 10));
  }
  if (error != null) throw TestFailure('$error');
  expect(done && until(), isTrue, reason: 'timed out');
}

/// Every value an action returned, as text.
Set<String> factValues(Object? v) => switch (v) {
  Map() => {for (final x in v.values) ...factValues(x)},
  List() => {for (final x in v) ...factValues(x)},
  null => const {},
  _ => {'$v'},
};

/// Lina's live words against the screen: the action finished and its screen
/// is on top; every number she says came from the action; every fact she
/// repeats is visible there.
Future<void> checkLive(WidgetTester t) async {
  final done = w.liveDone!;
  final show = done.record.result.show!;
  expect(presenter(t).shown, show, reason: 'the screen shows something else');
  expect(find.byType(screenFor(show.screen)).hitTestable(), findsWidgets);
  final said = w.live!.linaCaption;
  final facts = factValues(done.facts);
  for (final n in RegExp(
    r'(?<![\w#])\d[\d,.]*\d|(?<![\w#])\d',
  ).allMatches(said)) {
    expect(
      facts,
      contains(n[0]),
      reason: 'Lina said ${n[0]}, which no action gave her',
    );
  }
  for (final f in facts) {
    // Lowercase codes (police, fire, sourced-unreviewed) are identifiers for
    // Lina, shown on screen in the traveler's words; names, numbers and dates
    // are what a person reads, and those must be visible as she says them.
    if (f.length < 2 || RegExp(r'^[a-z][a-z-]*$').hasMatch(f)) continue;
    final re = RegExp('(?<![\\w#])${RegExp.escape(f)}(?![\\w])');
    if (re.hasMatch(said)) await expectVisible(t, f);
  }
}

final steps = <StepDef>[
  ...workflowSteps,
  // ------------------------------------------------------------- Given
  StepDef(RegExp(r'^a trip to (\w+) called "(.+)"$'), (t, a) async {
    await w.trips.createTrip(
      title: a[1],
      destination: a[0].length == 2
          ? a[0]
          : {'Japan': 'JP', 'Italy': 'IT', 'Thailand': 'TH'}[a[0]]!,
    );
  }),
  StepDef(RegExp(r'^no trip yet$'), (t, a) async {}),
  StepDef(
    RegExp(r'^I hold tickets for today (\d\d:\d\d) and tomorrow (\d\d:\d\d)$'),
    (t, a) async {
      // Originals kept under a real path, so the ticket shows its code.
      w.wallet = await WalletBook.load(photos: NamedPhotos());
      final today = walletToday();
      final tomorrow = CalendarDate.fromDateTime(
        today.toUtcDateTime().add(const Duration(days: 1)),
      );
      await w.wallet.save(
        WalletItem(
          id: 'later',
          kind: WalletKind.ticket,
          title: 'Nozomi 12 Kyoto to Tokyo ${a[1]}, car 3, seat 4D',
          validFrom: tomorrow,
          validUntil: tomorrow,
          photo: 'later.jpg',
        ),
      );
      await w.wallet.save(
        WalletItem(
          id: 'now',
          kind: WalletKind.ticket,
          title: 'Nozomi 225 Tokyo to Kyoto ${a[0]}, car 7, seat 12A',
          validFrom: today,
          validUntil: today,
          photo: 'now.jpg',
        ),
      );
    },
  ),
  StepDef(
    RegExp(
      r"^the screen opens today's (\d\d:\d\d) ticket full screen with its code$",
    ),
    (t, a) async {
      await checkSync(t, w.reply!);
      expect(
        presenter(t).shown,
        const Presentation(AppScreen.walletItem, id: 'now'),
      );
      await expectVisible(t, a[0]);
      final code = find.byWidgetPredicate(
        (x) =>
            x is Image &&
            x.image is FileImage &&
            (x.image as FileImage).file.path.endsWith('now.jpg'),
      );
      expect(code, findsWidgets, reason: 'the ticket as issued, with its code');
    },
  ),
  StepDef(RegExp(r'^Lina names the same train, time, car and seat$'), (
    t,
    a,
  ) async {
    for (final part in ['Nozomi 225', '18:10', 'car 7', 'seat 12A']) {
      expect(w.reply!.text, contains(part));
    }
    expect(w.reply!.text, isNot(contains('Nozomi 12 ')));
  }),
  StepDef(RegExp(r"^my son's child card is saved$"), (t, a) async {
    // Photos kept under a real path, so the card shows the kept file.
    w.cards = await ChildCardBook.load(photos: NamedPhotos());
    await w.cards.save(
      const ChildCard(
        id: 'arjun',
        name: 'Arjun',
        age: 7,
        parentPhone: '+91 98765 43210',
        photo: 'arjun.jpg',
      ),
    );
  }),
  StepDef(RegExp(r'^we agreed to meet at "(.+)"$'), (t, a) async {
    await w.meeting.replaceWith(
      MeetingPoint(
        id: 'meet',
        place: a[0],
        until: DateTime.now().add(const Duration(hours: 6)),
      ),
    );
  }),
  StepDef(
    RegExp(r'^the child card opens full screen with his photo and my number$'),
    (t, a) async {
      await checkSync(t, w.reply!);
      final face = find.byType(ChildCardFace);
      expect(face.hitTestable(), findsOneWidget);
      final photo = find.descendant(
        of: face,
        matching: find.byWidgetPredicate(
          (x) =>
              x is Image &&
              x.image is FileImage &&
              (x.image as FileImage).file.path.endsWith('arjun.jpg'),
        ),
      );
      expect(photo, findsOneWidget, reason: 'his photo is on the card');
      await expectVisible(t, '+91 98765 43210');
    },
  ),
  StepDef(
    RegExp(
      r'^the meeting point we agreed for this place is shown on the card and said by Lina$',
    ),
    (t, a) async {
      final place = w.meeting.current!.place;
      final l = lookupAppLocalizations(const Locale('en'));
      expect(
        find.descendant(
          of: find.byType(ChildCardFace),
          matching: find.text(l.childCardMeetingPoint(place)),
        ),
        findsOneWidget,
      );
      expect(w.reply!.text, contains(place));
    },
  ),
  StepDef(
    RegExp(r'^Lina offers to call the local emergency number shown on Help$'),
    (t, a) async {
      final reg = await Registry.load();
      final country = reg.country(w.trips.active!.destination)!;
      final number = emergencyLines(country.emergency).first.shown;
      expect(w.reply!.text, contains(number));
      // Back from the card, Help shows the same number, ready to tap.
      while (find.byType(BackButton).hitTestable().evaluate().isNotEmpty) {
        await t.tap(find.byType(BackButton).hitTestable().first);
        await t.pumpAndSettle();
      }
      await t.tap(find.byKey(const Key('tab-help')));
      await t.pumpAndSettle();
      await expectVisible(t, number);
    },
  ),
  StepDef(RegExp(r'^the text size is the largest$'), (t, a) async {
    w.textScale = AppSettings.maxTextScale;
  }),
  StepDef(RegExp(r'^the phone cannot make calls$'), (t, a) async {
    w.launcher.canCall = false;
  }),
  StepDef(RegExp(r'^the app is open$'), (t, a) async => ensureApp(t)),
  StepDef(RegExp(r'^my museum pass expired yesterday$'), (t, a) async {
    final today = walletToday();
    final yesterday = CalendarDate.fromDateTime(
      DateTime.utc(today.year, today.month, today.day - 1),
    );
    await w.wallet.save(
      WalletItem(
        id: w.wallet.newId(),
        kind: WalletKind.pass,
        title: 'Museum pass',
        validUntil: yesterday,
      ),
    );
  }),
  StepDef(RegExp(r'^tickets for me, my mother and my son on the same train$'), (
    t,
    a,
  ) async {
    for (final holder in ['', 'Mother', 'Son']) {
      await w.wallet.save(
        WalletItem(
          id: w.wallet.newId(),
          kind: WalletKind.ticket,
          title: 'Train to Kyoto',
          holder: holder,
        ),
      );
    }
  }),

  // ------------------------------------------------------------- When
  StepDef(RegExp(r'^I ask Lina "(.+)"$'), (t, a) async {
    w.reply = await _askLina(t, a[0]);
  }),
  StepDef(RegExp(r'^I open the (\w+) tab$'), (t, a) async {
    await ensureApp(t);
    const keys = {
      'Today': 'tab-companion',
      'Trips': 'tab-trip',
      'Wallet': 'tab-wallet',
      'Help': 'tab-help',
    };
    await t.tap(find.byKey(Key(keys[a[0]]!)));
    await t.pumpAndSettle();
  }),
  StepDef(RegExp(r'^I tap Find (stays|flights) on the trip "(.+)"$'), (
    t,
    a,
  ) async {
    final trip = w.trips.trips.firstWhere((x) => x.title == a[1]);
    final key = Key('trip-${a[0]}-${trip.id}');
    await t.ensureVisible(find.byKey(key));
    await t.pumpAndSettle();
    await t.tap(find.byKey(key));
    // The country's name comes from the registry, read from disk.
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await t.pumpAndSettle();
  }),
  StepDef(RegExp(r'^Booking\.com opens searching for "(.+)"$'), (t, a) async {
    final url = Uri.parse(w.launcher.opened.last);
    expect(url.host, 'www.booking.com');
    expect(url.queryParameters['ss'], a[0]);
  }),
  StepDef(RegExp(r"^I open the country's other numbers$"), (t, a) async {
    await scrollAndTap(t, const Key('help-more-details'));
    await t.pumpAndSettle();
  }),
  StepDef(RegExp(r'^I tap the other number (\S+)$'), (t, a) async {
    final row = find.ancestor(
      of: find.text(a[0]),
      matching: find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('help-extra-'),
      ),
    );
    await t.ensureVisible(row.first);
    await t.pump();
    await t.tap(row.first);
    await t.pumpAndSettle();
  }),
  StepDef(RegExp(r'^I tap the call button for (\S+)$'), (t, a) async {
    await scrollAndTap(t, Key('help-call-${a[0]}'));
    await t.pumpAndSettle();
  }),

  // ------------------------------------------------------------- Then
  StepDef(RegExp(r'^the other numbers include "(.+)" with (\S+)$'), (
    t,
    a,
  ) async {
    final list = find.byKey(const Key('help-emergency-notes'));
    expect(list, findsOneWidget);
    final row = find.ancestor(
      of: find.text(a[1]),
      matching: find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('help-extra-'),
      ),
    );
    expect(
      find.descendant(of: row.first, matching: find.text(a[0])),
      findsOneWidget,
    );
  }),
  StepDef(
    RegExp(r'^the list shows the source stops there, never mid-number$'),
    (t, a) async {
      final more = find.byKey(const Key('help-extra-more'));
      await t.ensureVisible(more);
      expect(t.widget<Text>(more).data, '…');
    },
  ),
  StepDef(RegExp(r'^Lina and the screen agree$'), (t, a) async {
    await checkSync(t, w.reply!);
  }),
  // The check itself is checked: a number Lina did not get from the screen
  // must fail it, even when it appears inside other text.
  StepDef(RegExp(r'^the sync check rejects a reply that also says "(.+)"$'), (
    t,
    a,
  ) async {
    final r = w.reply!;
    final wrong = Reply(
      r.text,
      quoted: [...r.quoted, a[0]],
      outcome: r.outcome,
    );
    var failed = false;
    try {
      await checkSync(t, wrong);
    } on TestFailure {
      failed = true;
    }
    expect(failed, isTrue, reason: 'the sync check accepted "${a[0]}"');
  }),
  // ---------------------------------------------- Lina's real live session
  StepDef(RegExp(r'^Lina.s live session calls "(\S+)"$'), (t, a) async {
    await _liveCall(t, a[0], const {});
    final outcome = w.live!.outcomes.single;
    expect(outcome, isA<ActionDone>(), reason: '$outcome');
    w.liveDone = outcome as ActionDone;
    await t.pumpAndSettle();
  }),
  StepDef(RegExp(r'^Lina.s live voice says "(.+)"$'), (t, a) async {
    w.liveTransport!.server({
      'serverContent': {
        'outputTranscription': {'text': a[0]},
      },
    });
    await settle(
      t,
      Future<void>.value(),
      until: () => w.live!.linaCaption == a[0],
    );
    await t.pumpAndSettle();
  }),
  StepDef(RegExp(r'^Lina.s live words and the screen agree$'), (t, a) async {
    await checkLive(t);
  }),
  StepDef(RegExp(r'^the live check rejects her words$'), (t, a) async {
    var failed = false;
    try {
      await checkLive(t);
    } on TestFailure {
      failed = true;
    }
    expect(
      failed,
      isTrue,
      reason: 'the live check accepted "${w.live!.linaCaption}"',
    );
  }),
  StepDef(RegExp(r'^her caption reads "(.+)"$'), (t, a) async {
    expect(w.live!.linaCaption, contains(a[0]));
  }),
  StepDef(RegExp(r'^Lina says "(.+)"$'), (t, a) async {
    expect(w.reply!.text, contains(a[0]));
  }),
  StepDef(RegExp(r'^Lina says honestly that she cannot answer yet$'), (
    t,
    a,
  ) async {
    expect(w.reply!.answered, isFalse);
    expect(w.reply!.text, SimLina.cannotYet);
    expect(w.reply!.outcome, isNull, reason: 'no action may run on a guess');
  }),
  StepDef(RegExp(r'^Lina asks me to tap to confirm$'), (t, a) async {
    expect(w.reply!.outcome, isA<ActionNeedsTap>());
    expect(w.reply!.text, contains('tap Confirm'));
  }),
  StepDef(RegExp(r'^the trip "(.+)" still exists$'), (t, a) async {
    expect(w.trips.trips.map((x) => x.title), contains(a[0]));
  }),
  StepDef(RegExp(r'^the screen marks it EXPIRED with the date$'), (t, a) async {
    await checkSync(t, w.reply!);
    final view = find.byType(WalletItemView);
    final item = w.wallet.items.single;
    final date = MaterialLocalizations.of(t.element(view))
        .formatMediumDate(item.validUntil!.toUtcDateTime());
    final banner = find.byKey(const Key('wallet-banner-expired'));
    expect(banner.hitTestable(), findsOneWidget);
    expect(
      find.descendant(of: banner, matching: find.textContaining(date)),
      findsOneWidget,
    );
    expect(find.text('Valid'), findsNothing);
  }),
  StepDef(RegExp(r'^Lina says it has expired and does not say "(.+)"$'), (
    t,
    a,
  ) async {
    expect(w.reply!.text.toLowerCase(), contains('expired'));
    expect(w.reply!.text.toLowerCase(), isNot(contains(a[0].toLowerCase())));
  }),
  StepDef(RegExp(r'^her ticket is shown, with her name, not mine$'), (
    t,
    a,
  ) async {
    await checkSync(t, w.reply!);
    final done = w.reply!.outcome! as ActionDone;
    final id = done.record.result.show!.id!;
    expect(w.wallet.item(id)!.holder, 'Mother');
    await expectVisible(t, 'For Mother');
  }),
  StepDef(RegExp(r'^the (\w+) screen is open$'), (t, a) async {
    expect(find.byType(screens[a[0]]!).hitTestable(), findsWidgets);
  }),
  StepDef(RegExp(r'^I see "(.+)"$'), (t, a) async => expectVisible(t, a[0])),
  StepDef(RegExp(r'^the button for (\S+) reads "(.+)"$'), (t, a) async {
    final texts = t
        .widgetList<Text>(
          find.descendant(
            of: find.byKey(Key('help-call-${a[0]}')),
            matching: find.byType(Text),
          ),
        )
        .map((x) => x.data)
        .join(' ')
        // The dot is glued to the word before it (keepDots); it reads the
        // same.
        .replaceAll('\u00A0', ' ');
    expect(texts, a[1]);
  }),
  StepDef(RegExp(r"^the phone's dialer opens with (\S+)$"), (t, a) async {
    expect(w.launcher.opened, ['tel:${a[0]}']);
  }),
  StepDef(RegExp(r'^nothing was dialled$'), (t, a) async {
    expect(w.launcher.opened, isEmpty);
  }),
  StepDef(RegExp(r'^every button on the screen is at least 48 points tall$'), (
    t,
    a,
  ) async {
    final buttons = find
        .byWidgetPredicate((x) => x is ButtonStyleButton || x is IconButton)
        .hitTestable();
    expect(buttons, findsWidgets);
    for (final e in buttons.evaluate()) {
      final size = t.getSize(find.byWidget(e.widget));
      expect(size.height, greaterThanOrEqualTo(48), reason: '${e.widget}');
    }
  }),
  StepDef(RegExp(r'^nothing on the screen is cut off$'), (t, a) async {
    final ex = t.takeException();
    // Says which widget and file, so the fault can be found from the log.
    expect(
      ex,
      isNull,
      reason: ex is FlutterError
          ? ex.diagnostics
                .map((d) => d.toString())
                .where((l) => l.contains('lib/') || l.contains('overflow'))
                .take(6)
                .join(' | ')
          : '$ex',
    );
  }),
];

/// The app's own fonts, so "cut off" means cut off on a phone: the test
/// font draws every letter as a full square, about twice as wide as Inter.
Future<void> _loadFonts() async {
  for (final (family, file) in [
    ('Inter', 'assets/fonts/Inter-Variable.ttf'),
    ('Roboto', 'assets/fonts/Inter-Variable.ttf'),
    ('Fraunces', 'assets/fonts/Fraunces-Variable.ttf'),
  ]) {
    final loader = FontLoader(family)
      ..addFont(
        Future.value(ByteData.view(File(file).readAsBytesSync().buffer)),
      );
    await loader.load();
  }
}

void main() {
  setUpAll(_loadFonts);
  setUp(useDiskRegistry);

  runFeatures(
    'test/bdd/features',
    steps,
    setUpWorld: (t) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      CheckInBook.resetShared();
      SosBook.resetShared();
      sosService = null;
      GroupBook.resetShared();
      groupSync = null;
      groupWhere = null;
      groupVote = null;
      groupsOpen = false;
      phoneSurface(t);
      final reminders = FakeReminderPlatform();
      w = World()
        ..reminders = reminders
        ..trips = await currentBook()
        ..settings = await currentSettings()
        ..wallet = await WalletBook.load(photos: NoPhotos())
        ..medication = await currentMedication(reminders)
        ..cards = await ChildCardBook.load(photos: NoPhotos())
        ..rides = await RideBook.load(photos: NoPhotos())
        ..guide = await GuideProfile.load()
        ..meeting = await MeetingPointBook.load(photos: NoPhotos())
        ..launcher = FakeLauncher();
      UrlLauncherPlatform.instance = w.launcher;
    },
  );
}

/// Lina's real live session over a stand-in for the Live API, on the app's
/// own actions; started once per scenario.
Future<LiveSession> _liveSession(WidgetTester t) async {
  if (w.live case final live?) return live;
  await ensureApp(t);
  final transport = FakeTransport();
  final session = LiveSession(
    actions: actions(t),
    worker: FakeWorker().client(),
    connect: (_) async => transport,
  );
  w
    ..live = session
    ..liveTransport = transport;
  // Starting waits for the server's setupComplete, which is sent once the
  // setup message has gone out.
  final starting = session.start();
  await settle(t, Future<void>.value(), until: () => transport.sent.isNotEmpty);
  transport.server({'setupComplete': {}});
  await settle(t, starting, until: () => session.status == LiveStatus.ready);
  addTearDown(() {
    w
      ..live = null
      ..liveTransport = null;
  });
  return session;
}

/// Lina calls [name]; returns what she is told back.
Future<Map<String, Object?>> _liveCall(
  WidgetTester t,
  String name,
  Map<String, Object?> args,
) async {
  await _liveSession(t);
  final transport = w.liveTransport!;
  final before = transport.sent.length;
  transport.server({
    'toolCall': {
      'functionCalls': [
        {'id': 'c${transport.sent.length}', 'name': name, 'args': args},
      ],
    },
  });
  await settle(
    t,
    Future<void>.value(),
    until: () =>
        transport.sent.skip(before).any((m) => m.containsKey('toolResponse')),
  );
  final response = transport.sent
      .skip(before)
      .lastWhere((m) => m.containsKey('toolResponse'));
  final one =
      ((response['toolResponse']! as Map)['functionResponses'] as List).single
          as Map;
  return (one['response'] as Map).cast<String, Object?>();
}
