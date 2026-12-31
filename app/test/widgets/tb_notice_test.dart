import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/theme/tb_theme.dart';
import 'package:travelbuddy/widgets/tb_notice.dart';

/// Every paragraph inside [root] shows all of its lines.
void expectNothingCut(WidgetTester tester, Finder root) {
  for (final e
      in find
          .descendant(of: root, matching: find.byType(RichText))
          .evaluate()) {
    final p = e.renderObject! as RenderParagraph;
    expect(
      p.size.height + 0.5 >= p.getMinIntrinsicHeight(p.size.width),
      isTrue,
      reason: 'cut: "${p.text.toPlainText()}"',
    );
  }
}

void main() {
  Future<void> show(
    WidgetTester tester,
    Widget notice, {
    Brightness brightness = Brightness.dark,
    double scale = 1,
    double width = 360,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, 900);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: brightness == Brightness.dark ? tbDarkTheme() : tbLightTheme(),
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: scale,
          maxScaleFactor: scale,
          child: Scaffold(
            // As on a page: in a scrolling list.
            body: ListView(
              padding: const EdgeInsets.all(20),
              children: [notice],
            ),
          ),
        ),
      ),
    );
  }

  const message =
      "The camera is off for TravelBuddy. Choose a photo instead, or allow "
      "the camera in the phone's settings.";

  testWidgets('a refusal: caution colours, its icon, the message and one '
      'action that works', (tester) async {
    var tapped = 0;
    await show(
      tester,
      TbNotice(
        message: message,
        messageKey: const Key('m'),
        icon: Icons.no_photography_outlined,
        actionLabel: 'Open phone settings',
        actionIcon: Icons.settings_outlined,
        actionKey: const Key('a'),
        onAction: () => tapped++,
      ),
    );
    expect(find.byKey(const Key('m')), findsOneWidget);
    expect(find.byIcon(Icons.no_photography_outlined), findsOneWidget);
    final card = tester.widget<Material>(
      find
          .descendant(
            of: find.byType(TbNotice),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(card.color, TbColors.cautionTint);
    await tester.tap(find.byKey(const Key('a')));
    expect(tapped, 1);
  });

  testWidgets('a failure is told in caution colours too: red is for '
      'emergencies only', (tester) async {
    await show(
      tester,
      const TbNotice(message: 'Not saved', tone: TbNoticeTone.error),
    );
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    final card = tester.widget<Material>(
      find
          .descendant(
            of: find.byType(TbNotice),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(
      card.color,
      isNot(
        Theme.of(tester.element(find.byType(TbNotice)))
            .colorScheme
            .errorContainer,
      ),
    );
    expect(find.byType(TextButton), findsNothing);
  });

  testWidgets('a note, and a caution in the light theme', (tester) async {
    await show(
      tester,
      const TbNotice(message: 'Saved on this phone', tone: TbNoticeTone.info),
    );
    expect(find.byIcon(Icons.info_outline), findsOneWidget);
    await show(
      tester,
      const TbNotice(message: 'Check the date'),
      brightness: Brightness.light,
    );
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    final scheme = Theme.of(tester.element(find.byType(TbNotice))).colorScheme;
    final card = tester.widget<Material>(
      find
          .descendant(
            of: find.byType(TbNotice),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(card.color, scheme.tertiaryContainer);
  });

  testWidgets('at 200 % text on a 320 point phone nothing is cut and the '
      'icons grow with the text', (tester) async {
    await show(
      tester,
      TbNotice(
        message: message,
        icon: Icons.no_photography_outlined,
        actionLabel: 'Open phone settings',
        onAction: () {},
      ),
      scale: 2,
      width: 320,
    );
    expect(tester.takeException(), isNull);
    expectNothingCut(tester, find.byType(TbNotice));
    expect(
      tester.getSize(find.byIcon(Icons.no_photography_outlined)).width,
      greaterThan(22),
    );
    expect(
      tester.getSize(find.byIcon(Icons.arrow_forward)).width,
      greaterThan(18),
    );
  });
}
