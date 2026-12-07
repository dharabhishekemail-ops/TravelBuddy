import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/screens/interpreter_screen.dart';

import 'helpers.dart';

/// GLB-02, PRV-04: every screen in every shipped interface language renders on
/// a narrow phone at a large text size without overflow or exceptions, and
/// right-to-left languages lay out right to left.
///
/// The test font (Ahem) draws every glyph as a full em square, about twice as
/// wide as real fonts, so 1.5x here is harsher than 2x on a device.
void main() {
  setUp(useDiskRegistry);

  for (final ui in kUiLocales) {
    testWidgets('all screens render in ${ui.tag} at 320 pt and 1.5x text', (
      tester,
    ) async {
      phoneSurface(tester, width: 320, height: 640);
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final settings = await freshSettings({'settings.locale': ui.tag});

      await tester.pumpWidget(TravelBuddyApp(settings: settings));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'home in ${ui.tag}');

      final dir = Directionality.of(
        tester.element(find.byKey(const Key('ai-disclosure'))),
      );
      expect(
        dir,
        ui.tag == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        reason: 'text direction in ${ui.tag}',
      );

      Future<void> visit(String what, Future<void> Function() go) async {
        await go();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$what in ${ui.tag}');
      }

      Future<void> back() async {
        // pageBack() looks for the old Material BackButton class; material_ui
        // ships its own, so pop the app navigator directly.
        final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
        expect(nav.canPop(), isTrue, reason: 'nothing to go back from');
        nav.pop();
        await tester.pumpAndSettle();
      }

      await visit('interpreter', () async {
        await scrollAndTap(tester, const Key('open-interpreter'));
        await tester.pumpAndSettle();
        expect(find.byType(InterpreterScreen), findsOneWidget);
      });
      await back();

      for (final tab in ['trip', 'wallet', 'help', 'more', 'companion']) {
        await visit('tab $tab', () => tester.tap(find.byKey(Key('tab-$tab'))));
      }

      await tester.tap(find.byKey(const Key('tab-more')));
      await tester.pumpAndSettle();
      await visit('pass', () => scrollAndTap(tester, const Key('more-pass')));
      await back();
      await visit(
        'settings',
        () => scrollAndTap(tester, const Key('more-settings')),
      );
      expect(
        find.byKey(const Key('translation-notice')),
        ui.isMachineTranslated ? findsOneWidget : findsNothing,
      );
      await back();
      await visit(
        'coverage',
        () => scrollAndTap(tester, const Key('more-coverage')),
      );
      for (final country in ['Aruba', 'Japan']) {
        await tester.enterText(
          find.byKey(const Key('coverage-search')),
          country,
        );
        await tester.pumpAndSettle();
        await visit(
          '$country card',
          () => tester.tap(find.widgetWithText(ListTile, country)),
        );
        if (country != 'Japan') await back();
      }
      await tester.drag(find.byType(ListView).last, const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(
        tester.takeException(),
        isNull,
        reason: 'Japan card end in ${ui.tag}',
      );
    });
  }
}
