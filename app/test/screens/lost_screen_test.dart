/// SAF-02: a lost wallet, cards or passport.  Calm steps, in order, the
/// same on the page and in what Lina is given; the nearest police station
/// one tap away in the phone's maps app.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/location/directions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/screens/lost_screen.dart';

import '../helpers.dart';

/// The page's own list, scrolled as a person does until [key] is shown.
Future<void> reach(WidgetTester t, Key key) async {
  await t.scrollUntilVisible(
    find.byKey(key),
    300,
    scrollable: find
        .descendant(
          of: find.byType(ListView),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await t.pumpAndSettle();
}

void main() {
  setUp(useDiskRegistry);
  final opened = <Uri>[];
  final original = openHereLink;
  final googleApp = hasGoogleMapsApp;
  setUp(() {
    opened.clear();
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
  });
  tearDown(() {
    openHereLink = original;
    hasGoogleMapsApp = googleApp;
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('from Help: five steps in order, each ticked when done', (
    tester,
  ) async {
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings({'welcome.seen': true}),
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('help-lost'));
    await tester.pumpAndSettle();
    expect(find.byType(LostScreen), findsOneWidget);
    expect(find.text('Lost wallet or cards'), findsWidgets);

    final ids = ['search', 'block', 'police', 'passport', 'wallet'];
    double? above;
    for (final (i, id) in ids.indexed) {
      final step = find.byKey(Key('lost-step-$id'));
      await reach(tester, Key('lost-step-$id'));
      expect(
        find.descendant(of: step, matching: find.text('${i + 1}')),
        findsOneWidget,
      );
      final y =
          tester.getTopLeft(step).dy +
          tester
              .state<ScrollableState>(find.byType(Scrollable).first)
              .position
              .pixels;
      if (above != null) expect(y, greaterThan(above));
      above = y;
    }
    // Ticked: the number becomes a check, and a screen reader says so.
    final semantics = tester.ensureSemantics();
    await tester.drag(find.byType(ListView), const Offset(0, 3000));
    await tester.pumpAndSettle();
    await reach(tester, const Key('lost-tick-block'));
    await tester.tap(find.byKey(const Key('lost-tick-block')));
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const Key('lost-step-block')),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
    expect(
      tester.getSemantics(find.byKey(const Key('lost-tick-block'))),
      matchesSemantics(
        isChecked: true,
        hasCheckedState: true,
        hasTapAction: true,
        label: '2. ${lookupAppLocalizations(const Locale('en')).lostStepBlock}',
      ),
    );
    await tester.tap(find.byKey(const Key('lost-tick-block')));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsNothing);
    semantics.dispose();

    // In danger: back to Help and its emergency numbers.
    await tester.drag(find.byType(ListView), const Offset(0, 3000));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('lost-emergency')));
    await tester.pumpAndSettle();
    expect(find.byType(LostScreen), findsNothing);
    expect(find.byKey(const Key('help-lost')), findsOneWidget);
  });

  testWidgets('the nearest police station opens in the maps app', (
    tester,
  ) async {
    phoneSurface(tester);
    await tester.pumpWidget(localized(const LostScreen()));
    await tester.pumpAndSettle();
    await reach(tester, const Key('lost-police'));
    await tester.tap(find.byKey(const Key('lost-police')));
    await tester.pumpAndSettle();
    expect(
      opened.single.toString(),
      'https://www.google.com/maps/search/?api=1&query=police+station',
    );

    // An iPhone without Google Maps: Apple Maps; with it: the Google app.
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    hasGoogleMapsApp = () async => false;
    expect(await openNearby(lostPoliceQuery, TargetPlatform.iOS), isTrue);
    expect(opened.last.toString(), 'https://maps.apple.com/?q=police+station');
    hasGoogleMapsApp = () async => true;
    await openNearby(lostPoliceQuery, TargetPlatform.iOS);
    expect(opened.last.toString(), 'comgooglemaps:?q=police+station');
    hasGoogleMapsApp = () async => throw StateError('no answer');
    await openNearby(lostPoliceQuery, TargetPlatform.iOS);
    expect(opened.last.host, 'maps.apple.com');
    debugDefaultTargetPlatformOverride = null;
  });

  test('Lina is given the same steps, in order, in the app language', () async {
    final settings = await freshSettings();
    final actions = buildAppActions(
      trips: await currentBook(),
      medication: await currentMedication(),
      settings: settings,
      locale: () => const Locale('de'),
    );
    final r = await actions.invoke(
      'help.lost',
      const {},
      origin: ActionOrigin.model,
    );
    final done = r as ActionDone;
    final de = lookupAppLocalizations(const Locale('de'));
    expect(done.facts['steps'], [
      for (final (id, text) in lostSteps(de)) {'id': id, 'text': text},
    ]);
    expect(done.record.result.show, const Presentation(AppScreen.lost));
    expect(
      actions.specs.firstWhere((s) => s.name == 'help.lost').risk,
      ActionRisk.look,
    );
  });

  for (final loc in ['de', 'ar', 'ru']) {
    testWidgets('fits 320 points at 200 % text ($loc)', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      phoneSurface(tester, width: 320);
      await tester.pumpWidget(
        localized(locale: Locale(loc), const LostScreen()),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await reach(tester, const Key('lost-step-wallet'));
      expect(tester.takeException(), isNull);
    });
  }
}
