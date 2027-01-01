// Field labels are never cut off (UXQ-01): inside the field while they fit,
// above it, whole, when they do not; the field is announced by its label
// either way, and its hint wraps once the label has moved out.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/theme/tb_field.dart';

void main() {
  Future<void> pump(WidgetTester tester, String label, double width) =>
      tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: width,
                child: TbLabelled(
                  label: label,
                  base: const InputDecoration(hintText: 'A hint'),
                  field: (d) => TextField(key: const Key('f'), decoration: d),
                ),
              ),
            ),
          ),
        ),
      );

  InputDecoration decoration(WidgetTester tester) =>
      tester.widget<TextField>(find.byKey(const Key('f'))).decoration!;

  testWidgets('a short label stays inside the field', (tester) async {
    await pump(tester, 'Name', 400);
    expect(decoration(tester).labelText, 'Name');
    expect(decoration(tester).hintMaxLines, isNull);
    expect(find.text('Name'), findsOneWidget, reason: 'shown once');
  });

  testWidgets('a long label goes above, whole, and still names the field', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    const long = 'Car: colour, make, company and anything else you noticed';
    await pump(tester, long, 200);
    expect(decoration(tester).labelText, isNull);
    expect(decoration(tester).hintText, 'A hint');
    expect(decoration(tester).hintMaxLines, 5);
    final text = tester.widget<Text>(find.text(long));
    expect(text.maxLines, isNull, reason: 'wraps, never cut');
    // Announced with the field (the visible line above is not read twice).
    expect(
      find.bySemanticsLabel(RegExp('^${RegExp.escape(long)}')),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('a dropdown keeps room for its arrow', (tester) async {
    await pump(tester, 'Currency', 400);
    final ctx = tester.element(find.byType(TextField));
    // In the test font each letter is a 16 pt square: "Currency" is 128
    // wide, so 170 holds it beside the padding but not beside an arrow too.
    const w = 170.0;
    expect(
      TbLabelled.fits(ctx, 'Currency', w),
      isNot(TbLabelled.fits(ctx, 'Currency', w, dropdown: true)),
    );
  });
}
