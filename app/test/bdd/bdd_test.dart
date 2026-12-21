/// BDD and user-experience tests with simulation (WP-29, HUM-03, UX-01,
/// SAF-01).  Scenarios live in test/bdd/features/*.feature in plain English;
/// each runs against the real app in a phone-sized test window.  See
/// docs/testing/BDD.md.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/presenter.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/registry/coverage_screen.dart';
import 'package:travelbuddy/screens/companion_screen.dart';
import 'package:travelbuddy/screens/help_screen.dart';
import 'package:travelbuddy/screens/settings_screen.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/screens/wallet_screen.dart';
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../helpers.dart';
import 'gherkin.dart';
import 'sim_lina.dart';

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

/// Everything one scenario knows.
class World {
  late TripBook trips;
  late AppSettings settings;
  late FakeLauncher launcher;
  Reply? reply;
  double textScale = 1;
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
  AppScreen.medicines => MedicationListScreen,
  AppScreen.country => CoverageCard,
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
      medication: await currentMedication(),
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

final steps = <StepDef>[
  // ------------------------------------------------------------- Given
  StepDef(RegExp(r'^a trip to (\w+) called "(.+)"$'), (t, a) async {
    await w.trips.createTrip(
      title: a[1],
      destination: {'Japan': 'JP', 'Italy': 'IT', 'Thailand': 'TH'}[a[0]]!,
    );
  }),
  StepDef(RegExp(r'^no trip yet$'), (t, a) async {}),
  StepDef(RegExp(r'^the text size is the largest$'), (t, a) async {
    w.textScale = AppSettings.maxTextScale;
  }),
  StepDef(RegExp(r'^the phone cannot make calls$'), (t, a) async {
    w.launcher.canCall = false;
  }),
  StepDef(RegExp(r'^the app is open$'), (t, a) async => ensureApp(t)),

  // ------------------------------------------------------------- When
  StepDef(RegExp(r'^I ask Lina "(.+)"$'), (t, a) async {
    await ensureApp(t);
    // Runs on the test's clock, like the rest of the app, frame by frame.
    Reply? reply;
    Object? error;
    SimLina(actions(t))
        .ask(a[0])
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
    w.reply = reply;
    await t.pumpAndSettle();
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
  StepDef(RegExp(r'^I tap the call button for (\S+)$'), (t, a) async {
    await scrollAndTap(t, Key('help-call-${a[0]}'));
    await t.pumpAndSettle();
  }),

  // ------------------------------------------------------------- Then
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
        .join(' ');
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
    expect(t.takeException(), isNull);
  }),
];

void main() {
  setUp(useDiskRegistry);

  runFeatures(
    'test/bdd/features',
    steps,
    setUpWorld: (t) async {
      SharedPreferences.setMockInitialValues({'welcome.seen': true});
      phoneSurface(t);
      w = World()
        ..trips = await currentBook()
        ..settings = await currentSettings()
        ..launcher = FakeLauncher();
      UrlLauncherPlatform.instance = w.launcher;
    },
  );
}
