import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/theme/tb_layout.dart';
import 'package:travelbuddy/theme/tb_theme.dart';
import 'package:travelbuddy/widgets/tb_page.dart';
import 'package:travelbuddy/widgets/tb_rows.dart';

import 'tb_notice_test.dart' show expectNothingCut;

/// The shared rows, empty state and bottom action (UXQ-01): what the pages
/// are made of keeps every word whole and every line readable at every phone
/// and text size.
void main() {
  Future<void> show(
    WidgetTester tester,
    List<Widget> children, {
    double width = 402,
    double scale = 1,
    Widget? bottom,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(width, 1600);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: tbDarkTheme(),
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: scale,
          maxScaleFactor: scale,
          child: Scaffold(
            bottomNavigationBar: bottom,
            body: ListView(padding: kPagePadding, children: children),
          ),
        ),
      ),
    );
  }

  const title = 'Where TravelBuddy can help';

  testWidgets('normal text: icon, title and chevron on one line', (
    tester,
  ) async {
    var taps = 0;
    await show(tester, [
      TbRowGroup(
        children: [
          TbRow(
            icon: Icons.public,
            title: title,
            subtitle: 'Every country and territory',
            onTap: () => taps++,
          ),
        ],
      ),
    ]);
    final icon = tester.getRect(find.byIcon(Icons.public));
    final text = tester.getRect(find.text(title));
    expect(text.left, greaterThan(icon.right));
    expect(text.top, lessThan(icon.bottom));
    await tester.tap(find.text(title));
    expect(taps, 1);
  });

  testWidgets('200 % on a 320 pt phone: the icon goes above, the title takes '
      'the width, and no word is split', (tester) async {
    await show(
      tester,
      [
        TbRowGroup(
          children: [
            TbRow(
              icon: Icons.public,
              title: title,
              subtitle: 'Every country and territory, with its coverage',
              value: '42',
              onTap: () {},
            ),
          ],
        ),
      ],
      width: 320,
      scale: 2,
    );
    expect(tester.takeException(), isNull);
    final icon = tester.getRect(find.byIcon(Icons.public));
    final text = tester.getRect(find.text(title));
    expect(text.top, greaterThan(icon.bottom));
    expect(text.left, closeTo(icon.left, 1));
    expectNothingCut(tester, find.byType(TbRow));
    // "TravelBuddy" fits whole on a line: the title is never broken inside
    // a word (it shrinks a little first).
    final p = tester.renderObject<RenderParagraph>(find.text(title));
    final word = TextPainter(
      text: TextSpan(text: 'TravelBuddy', style: p.text.style),
      textScaler: p.textScaler,
      textDirection: TextDirection.ltr,
    )..layout();
    expect(word.width, lessThanOrEqualTo(p.size.width));
    word.dispose();
    expect(find.text('42'), findsOneWidget);
  });

  testWidgets('a switch row toggles from anywhere on the row, and stacks at '
      '200 % on a narrow phone', (tester) async {
    var value = false;
    Widget row() => StatefulBuilder(
      builder: (context, setState) => TbRowGroup(
        children: [
          TbSwitchRow(
            icon: Icons.lock_outline,
            title: 'Show medicine names in notifications',
            subtitle: 'When off, the lock screen only says it is time',
            value: value,
            onChanged: (v) => setState(() => value = v),
          ),
        ],
      ),
    );
    await show(tester, [row()]);
    await tester.tap(find.text('Show medicine names in notifications'));
    await tester.pump();
    expect(value, isTrue);
    final side = tester.getRect(find.byType(Switch));
    final text = tester.getRect(
      find.text('Show medicine names in notifications'),
    );
    expect(side.left, greaterThan(text.right));

    await show(tester, [row()], width: 320, scale: 2);
    expect(tester.takeException(), isNull);
    final toggle = tester.getRect(find.byType(Switch));
    final title = tester.getRect(
      find.text('Show medicine names in notifications'),
    );
    expect(title.top, greaterThan(toggle.bottom));
    expectNothingCut(tester, find.byType(TbSwitchRow));
    await tester.tap(find.byType(Switch));
    await tester.pump();
    expect(value, isFalse);
  });

  testWidgets('the empty state: a badge, a title above a smaller line, even '
      'lines at 200 %', (tester) async {
    await show(
      tester,
      [
        const TbEmptyState(
          icon: Icons.child_care_outlined,
          title: 'No child cards yet.',
          body: 'A card in the local language for a lost child.',
        ),
      ],
      width: 320,
      scale: 2,
    );
    expect(tester.takeException(), isNull);
    expectNothingCut(tester, find.byType(TbEmptyState));
    final t = tester.renderObject<RenderParagraph>(
      find.text('No child cards yet.'),
    );
    final b = tester.renderObject<RenderParagraph>(
      find.text('A card in the local language for a lost child.'),
    );
    expect(
      t.textScaler.scale(t.text.style!.fontSize!),
      greaterThan(b.textScaler.scale(b.text.style!.fontSize!)),
    );
  });

  testWidgets('the bottom action is as tall as its button, never covers the '
      'list and keeps its label to two whole-word lines at 200 %', (
    tester,
  ) async {
    var taps = 0;
    await show(
      tester,
      [for (var i = 0; i < 30; i++) Text('Line $i')],
      width: 320,
      scale: 2,
      bottom: TbBottomAction(
        buttonKey: const Key('add'),
        icon: Icons.add,
        label: 'Add a medicine reminder',
        onPressed: () => taps++,
      ),
    );
    expect(tester.takeException(), isNull);
    final bar = tester.getRect(find.byType(TbBottomAction));
    expect(bar.height, lessThan(110));
    final list = tester.getRect(find.byType(ListView));
    expect(list.bottom, lessThanOrEqualTo(bar.top + 0.5));
    final label = tester.renderObject<RenderParagraph>(
      find.text('Add a medicine reminder'),
    );
    // Two lines at most (a long label wraps before it shrinks to tiny type),
    // every word whole, the text grown at most 1.4 times.
    final size = label.text.style!.fontSize!;
    expect(label.textScaler.scale(size), lessThanOrEqualTo(size * 1.4 + 0.01));
    final lineHeight = label.textScaler.scale(size) * 1.6;
    expect(label.size.height, lessThanOrEqualTo(lineHeight * 2));
    expect(label.didExceedMaxLines, isFalse, reason: 'never ends in "…"');
    await tester.tap(find.byKey(const Key('add')));
    expect(taps, 1);
  });

  test('a dot between facts is glued to the word before it', () {
    expect(keepDots('Ambulance · Fire'), 'Ambulance\u00A0· Fire');
    expect(keepDots('no dot'), 'no dot');
  });
}
