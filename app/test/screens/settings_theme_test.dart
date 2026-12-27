/// UX polish (27-Dec-2026): the theme is a choice list that fits any width,
/// text size and language, and changes the setting through the shared action.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  testWidgets('choose the theme from a list; the chosen one is marked', (
    tester,
  ) async {
    phoneSurface(tester, width: 320, height: 900);
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final settings = await freshSettings();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-more')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('more-settings')));
    await tester.pumpAndSettle();

    Finder check(String mode) => find.descendant(
      of: find.byKey(Key('settings-theme-$mode')),
      matching: find.byIcon(Icons.check),
    );
    // At 2x text the choices start below the fold of a lazily built list:
    // scroll to the last one, so all three are built and on screen.
    await tester.scrollUntilVisible(
      find.byKey(const Key('settings-theme-dark')),
      80,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    expect(check(settings.themeMode.name), findsOneWidget);
    for (final mode in [ThemeMode.light, ThemeMode.system, ThemeMode.dark]) {
      // Rows just above the view are built but count as off stage.
      final row = find.byKey(
        Key('settings-theme-${mode.name}'),
        skipOffstage: false,
      );
      await tester.ensureVisible(row);
      await tester.pumpAndSettle();
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(settings.themeMode, mode);
      expect(check(mode.name), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget, reason: 'one choice');
    }
    // At 2x text on a 320-point phone nothing overflows.
    expect(tester.takeException(), isNull);
  });
}
