// UXQ-01: headings never split a word and chips never run off the screen,
// whatever the language and text size.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/theme/tb_fit.dart';
import 'package:travelbuddy/theme/tb_layout.dart';

void main() {
  Widget host(double width, Widget child) => MaterialApp(
    home: Scaffold(
      body: Center(
        child: SizedBox(width: width, child: child),
      ),
    ),
  );

  double fontSizeOf(WidgetTester tester, String text) =>
      tester.widget<Text>(find.text(text)).style!.fontSize!;

  testWidgets('a heading whose words fit keeps its size', (tester) async {
    await tester.pumpWidget(
      host(300, const BalancedText('Go now', style: TextStyle(fontSize: 20))),
    );
    expect(fontSizeOf(tester, 'Go now'), 20);
  });

  testWidgets('a word wider than the space sets the heading smaller, whole', (
    tester,
  ) async {
    // The test font draws each letter 20 wide: 12 letters = 240 in 150.
    await tester.pumpWidget(
      host(
        150,
        const BalancedText(
          'Бронирование готово',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
    final size = fontSizeOf(tester, 'Бронирование готово');
    expect(size, lessThan(20));
    expect(size * 12, lessThanOrEqualTo(150), reason: 'the long word fits');
    expect(tester.takeException(), isNull);
  });

  testWidgets('balancing two lines never splits the long word', (tester) async {
    // 12 letters = 240 wide fits in 300, the whole heading (380) does not:
    // balancing used to narrow the lines to about 190 and split the word.
    await tester.pumpWidget(
      host(
        300,
        const BalancedText(
          'Бронирование готово',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
    expect(fontSizeOf(tester, 'Бронирование готово'), 20);
    expect(
      tester.getSize(find.text('Бронирование готово')).width,
      greaterThanOrEqualTo(240),
    );
  });

  testWidgets('a heading never goes below 60 % of its size', (tester) async {
    await tester.pumpWidget(
      host(
        40,
        const BalancedText('Unbelievable', style: TextStyle(fontSize: 20)),
      ),
    );
    expect(fontSizeOf(tester, 'Unbelievable'), closeTo(12, 0.01));
  });

  testWidgets('a chip label too long for the row is scaled, never cut', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        320,
        Builder(
          builder: (context) => Wrap(
            children: [
              ChoiceChip(
                key: const Key('chip'),
                // 18 letters x 14 = 252 in 320 - 76 = 244: two lines.
                label: TbChipLabel('Am besten bewertet', maxWidth: 320),
                selected: true,
                onSelected: (_) {},
              ),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final chip = tester.getRect(find.byKey(const Key('chip')));
    expect(chip.width, lessThanOrEqualTo(320));
    // Several words: two lines between words before any shrinking.
    expect(tester.widget<Text>(find.text('Am besten bewertet')).style, isNull);
    expect(tester.widget<Text>(find.text('Am besten bewertet')).maxLines, 2);
  });

  testWidgets('a single word too long even for two lines is scaled, whole', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        200,
        Builder(
          builder: (context) => Wrap(
            children: [
              ChoiceChip(
                // One word, 14 x 14 = 196 in 124: scaled to fit.
                label: TbChipLabel('Verkehrsmittel', maxWidth: 200),
                selected: false,
                onSelected: (_) {},
              ),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    final t = tester.widget<Text>(find.text('Verkehrsmittel'));
    expect(t.style!.fontSize! * 14, lessThanOrEqualTo(124), reason: 'fits');
  });

  testWidgets('the chip row is the screen less its edges, at most 600', (
    tester,
  ) async {
    late double narrow;
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            narrow = tbChipRowWidth(context);
            return const SizedBox();
          },
        ),
      ),
    );
    expect(narrow, 280);
    tester.view.physicalSize = const Size(1200, 900);
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            narrow = tbChipRowWidth(context);
            return const SizedBox();
          },
        ),
      ),
    );
    expect(narrow, 600);
  });

  testWidgets('fitting text keeps a short label at its size', (tester) async {
    await tester.pumpWidget(
      host(200, const TbFitText('Today', style: TextStyle(fontSize: 10))),
    );
    expect(fontSizeOf(tester, 'Today'), 10);
  });

  testWidgets('a label too long for one line shrinks whole, no "…"', (
    tester,
  ) async {
    // 7 letters x 20 = 140 in 60: set smaller, never below 50 %.
    await tester.pumpWidget(
      host(
        60,
        const TbFitText(
          'Сегодня',
          maxLines: 1,
          minScale: 0.3,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
    final size = fontSizeOf(tester, 'Сегодня');
    expect(size, lessThan(20));
    expect(size * 7, lessThanOrEqualTo(60));
  });

  testWidgets('a button label wraps to two lines before it shrinks', (
    tester,
  ) async {
    // 'Add a medicine reminder' = 23 letters: two lines of 200 at size 10
    // (20 letters a line) need no shrinking.
    await tester.pumpWidget(
      host(
        200,
        const TbFitText(
          'Add a medicine reminder',
          style: TextStyle(fontSize: 10),
        ),
      ),
    );
    expect(fontSizeOf(tester, 'Add a medicine reminder'), 10);
  });

  testWidgets('a word wider than the space shrinks the label, not the word', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        150,
        const TbFitText('Знакомьтесь: Лина', style: TextStyle(fontSize: 20)),
      ),
    );
    // 'Знакомьтесь:' is 12 letters = 240 at 20.
    expect(
      fontSizeOf(tester, 'Знакомьтесь: Лина') * 12,
      lessThanOrEqualTo(150),
    );
  });

  test('a hyphen or slash ends a piece the line may break after', () {
    expect(breakableParts('Medikamenten-Erinnerungen'), [
      'Medikamenten-',
      'Erinnerungen',
    ]);
    expect(breakableParts('Ambulance · Fire'), ['Ambulance', '·', 'Fire']);
    expect(breakableParts('A/B  c'), ['A/', 'B', 'c']);
  });

  testWidgets('two words take a second line when that keeps them larger, '
      'within the height given', (tester) async {
    // 'Chuy di' in 80 x 40: one line (7 letters = 140 at 20) would need
    // size 11; two lines of 4 letters fit 80 wide at 19, 2 x 19 = 38 high.
    await tester.pumpWidget(
      host(
        80,
        const SizedBox(
          height: 40,
          child: TbFitText(
            'Chuy di',
            minScale: 0.3,
            style: TextStyle(fontSize: 20, height: 1),
          ),
        ),
      ),
    );
    final size = fontSizeOf(tester, 'Chuy di');
    expect(size, greaterThan(11), reason: 'two lines beat one shrunk line');
    expect(size * 2, lessThanOrEqualTo(40), reason: 'within the height');
    expect(tester.takeException(), isNull);
  });
}
