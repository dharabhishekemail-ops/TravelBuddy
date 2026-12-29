/// PRV-04 and UXQ-01: large text keeps its hierarchy (a heading never ends
/// up smaller than the body under it) and a word is never split.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/theme/tb_layout.dart';

void main() {
  test('at 1x nothing changes', () {
    const s = TbTextScaler(1);
    for (final size in [11.0, 14.0, 16.0, 22.0, 28.0, 36.0]) {
      expect(s.scale(size), size);
    }
  });

  test('larger text grows, but headings stay larger than body text', () {
    for (final factor in [1.3, 1.5, 2.0, 3.0]) {
      final s = TbTextScaler(factor);
      final sizes = [11.0, 12.0, 14.0, 16.0, 18.0, 22.0, 24.0, 28.0, 36.0];
      final scaled = [for (final x in sizes) s.scale(x)];
      for (var i = 1; i < scaled.length; i++) {
        expect(
          scaled[i],
          greaterThan(scaled[i - 1]),
          reason: '$factor ${sizes[i]}',
        );
      }
      // Everyday text grows almost fully; nothing ever shrinks.
      expect(s.scale(12), closeTo(12 * factor, 0.001));
      for (var i = 0; i < sizes.length; i++) {
        expect(
          scaled[i],
          greaterThanOrEqualTo(sizes[i] * (1 + (factor - 1) * 0.3) - 0.001),
        );
      }
    }
    const two = TbTextScaler(2);
    expect(two.scale(16), closeTo(29.3, 0.1));
    expect(two.scale(22), closeTo(37.3, 0.1));
  });

  testWidgets('a long word shrinks to fit instead of breaking', (tester) async {
    tester.view.physicalSize = const Size(300, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TbTextScaler(2)),
          child: Center(
            child: SizedBox(
              width: 230,
              child: FitWordsText(
                'Rettungsdienst · Feuerwehr',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
      ),
    );
    final text = tester.widget<Text>(find.byType(Text));
    final size = text.style!.fontSize!;
    expect(size, lessThan(const TbTextScaler(2).scale(16)), reason: 'shrunk');
    final painter = TextPainter(
      text: TextSpan(text: 'Rettungsdienst', style: text.style),
      textDirection: TextDirection.ltr,
    )..layout();
    expect(
      painter.width,
      lessThanOrEqualTo(230),
      reason: 'the word fits whole',
    );
  });

  testWidgets('short words keep their size', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TbTextScaler(2)),
          child: SizedBox(
            width: 300,
            child: FitWordsText('Police', style: TextStyle(fontSize: 16)),
          ),
        ),
      ),
    );
    final text = tester.widget<Text>(find.byType(Text));
    expect(
      text.style!.fontSize,
      closeTo(const TbTextScaler(2).scale(16), 0.01),
    );
  });
}
