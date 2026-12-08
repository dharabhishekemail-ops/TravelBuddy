import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/trips/models.dart';

import '../helpers.dart';

/// GLB-02, PRV-04: the medication screens in every language at 320 pt and
/// large text, with a due dose, a draft, a trip schedule and a preview.
void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  for (final ui in kUiLocales) {
    testWidgets('medication screens render in ${ui.tag}', (tester) async {
      phoneSurface(tester, width: 320, height: 640);
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final now = DateTime.utc(2027, 4, 1, 2, 35);
      final settings = await freshSettings({'settings.locale': ui.tag});
      final book = await currentBook();
      await book.createTrip(title: 'Japan', destination: 'JP');
      final med = await currentMedication();
      final armed = MedicationPlan(
        id: med.newId(),
        label: 'Metformin 500 mg',
        instructions: 'One tablet with breakfast.',
        original: DoseSchedule(
          zone: 'Asia/Kolkata',
          times: [LocalTime.parse('08:00')],
        ),
        replacement: DoseSchedule(
          zone: 'Asia/Tokyo',
          times: [LocalTime.parse('11:30')],
        ),
        startDate: const CalendarDate(2027, 1, 1),
      );
      await med.savePlan(armed);
      await med.confirm(armed.id, now);
      final draft = MedicationPlan(
        id: med.newId(),
        label: 'Vitamin D',
        instructions: '',
        original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('09:00')]),
        startDate: const CalendarDate(2027, 1, 1),
      );
      await med.savePlan(draft);

      Future<void> show(Widget home, String what) async {
        await tester.pumpWidget(
          TravelBuddyApp(
            settings: settings,
            book: book,
            medication: med,
            home: home,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$what in ${ui.tag}');
      }

      await show(MedicationListScreen(clock: () => now), 'list');
      await show(MedicationEditorScreen(planId: armed.id), 'editor');
      await scrollAndTap(tester, const Key('med-use-trip'));
      await tester.pumpAndSettle();
      expect(
        tester.takeException(),
        isNull,
        reason: 'trip schedule in ${ui.tag}',
      );
      await show(MedicationReviewScreen(planId: draft.id), 'review');
    });
  }
}
