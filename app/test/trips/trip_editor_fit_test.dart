import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/trips/trip_editor.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  Future<void> open(WidgetTester tester, {required double scale}) async {
    phoneSurface(tester, width: 320, height: 640);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings({}),
        book: await currentBook(),
        medication: await currentMedication(),
        home: const TripEditorScreen(),
      ),
    );
    for (var i = 0; i < 60; i++) {
      if (find.byType(Scrollable).evaluate().isNotEmpty &&
          find
              .byKey(const Key('trip-reply-language'), skipOffstage: false)
              .evaluate()
              .isNotEmpty) {
        break;
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.scrollUntilVisible(
      find.byKey(const Key('trip-reply-language')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump(const Duration(seconds: 1));
  }

  RenderParagraph chosen(WidgetTester tester) => tester.renderObject(
    find
        .descendant(
          of: find.byKey(const Key('trip-reply-language')),
          matching: find.text('Same as the app'),
        )
        .first,
  );

  for (final scale in [1.0, 2.0]) {
    testWidgets('"Guide replies in" shows its whole value on a 320 pt phone '
        'at ${scale * 100} % text', (tester) async {
      await open(tester, scale: scale);
      final p = chosen(tester);
      expect(p.didExceedMaxLines, isFalse);
      // As tall as its lines need at this width: no line clipped away.
      expect(
        p.size.height + 0.5,
        greaterThanOrEqualTo(p.getMinIntrinsicHeight(p.size.width)),
      );
      // Every line laid out is inside the field, none clipped below it.
      // The button's own box, which clips what does not fit.
      final field = tester.getRect(
        find
            .descendant(
              of: find.byKey(const Key('trip-reply-language')),
              matching: find.byType(IndexedStack),
            )
            .first,
      );
      final text = p.localToGlobal(Offset.zero) & p.size;
      expect(text.top, greaterThanOrEqualTo(field.top - 0.5));
      expect(text.bottom, lessThanOrEqualTo(field.bottom + 0.5));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('at normal text the dropdowns are as tall as the place field', (
    tester,
  ) async {
    await open(tester, scale: 1.0);
    final place = tester.getSize(find.byKey(const Key('trip-place'))).height;
    final reply = tester
        .getSize(find.byKey(const Key('trip-reply-language')))
        .height;
    expect((reply - place).abs(), lessThan(6));
  });
}
