import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/core/provenance.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/widgets/fact_status_label.dart';

import '../helpers.dart';

const jr = Source(id: 'jr', name: 'JR Central', kind: SourceKind.operator);
final t0 = DateTime.utc(2027, 4, 1, 1, 42);

Sourced<String> platform() => Sourced(
  value: '14',
  status: FactStatus.live,
  source: jr,
  retrievedAt: t0,
  expiresAt: t0.add(const Duration(minutes: 5)),
);

void main() {
  testWidgets('a fresh live value shows Live with time and source', (
    tester,
  ) async {
    await tester.pumpWidget(
      localized(
        Scaffold(
          body: FactStatusLabel(fact: platform(), now: t0),
        ),
      ),
    );
    expect(find.text('Live'), findsOneWidget);
    expect(find.text('Source: JR Central'), findsOneWidget);
    expect(find.textContaining('checked'), findsOneWidget);
    expect(find.text('Live status unavailable'), findsNothing);
  });

  testWidgets(
    'DAT-02: an expired live value shows Last known and says live is unavailable',
    (tester) async {
      final later = t0.add(const Duration(minutes: 10));
      await tester.pumpWidget(
        localized(
          Scaffold(
            body: FactStatusLabel(fact: platform(), now: later),
          ),
        ),
      );
      expect(find.text('Live'), findsNothing);
      expect(find.text('Last known'), findsOneWidget);
      expect(find.text('Live status unavailable'), findsOneWidget);
    },
  );

  testWidgets('unknown shows Unknown without inventing a source', (
    tester,
  ) async {
    await tester.pumpWidget(
      localized(
        Scaffold(
          body: FactStatusLabel(
            fact: const Sourced<String>.unknown('no feed'),
            now: t0,
          ),
        ),
      ),
    );
    expect(find.text('Unknown'), findsOneWidget);
    expect(find.textContaining('Source'), findsNothing);
  });

  testWidgets('the label fits a narrow phone at large text in every language', (
    tester,
  ) async {
    phoneSurface(tester, width: 320, height: 640);
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final later = t0.add(const Duration(minutes: 10));
    for (final ui in kUiLocales) {
      await tester.pumpWidget(
        localized(
          Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: FactStatusLabel(fact: platform(), now: later),
            ),
          ),
          locale: ui.locale,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: ui.tag);
      expect(find.byKey(const Key('fact-status')), findsOneWidget);
    }
  });
}
