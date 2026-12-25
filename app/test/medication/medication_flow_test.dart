import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/trips/models.dart';

import '../helpers.dart';

MedicationPlan planAt(
  MedicationBook book,
  String zone,
  String time, {
  String label = 'Metformin 500 mg',
}) => MedicationPlan(
  id: book.newId(),
  label: label,
  instructions: 'One tablet with breakfast.',
  original: DoseSchedule(zone: zone, times: [LocalTime.parse(time)]),
  startDate: const CalendarDate(2027, 1, 1),
);

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  testWidgets('UC-39: Help > add, read back verbatim, confirm, reminders on', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final med = await currentMedication();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: med,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-help')));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, const Key('help-medication'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('med-not-advice')), findsOneWidget);
    expect(find.byKey(const Key('med-empty')), findsOneWidget);

    await tester.tap(find.byKey(const Key('med-add')));
    await tester.pumpAndSettle();
    // Saving without a time is refused.
    await tester.enterText(
      find.byKey(const Key('med-label')),
      'Metformin 500 mg',
    );
    await tester.enterText(
      find.byKey(const Key('med-instructions')),
      'One tablet with breakfast, as Dr Sen said.',
    );
    await tester.enterText(
      find.byKey(const Key('med-zone-field')),
      'Asia/Kolkata',
    );
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('med-error')), findsOneWidget);

    await scrollAndTap(tester, const Key('med-add-time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('med-time-08:00')), findsOneWidget);
    await scrollAndTap(tester, const Key('med-save'));
    await tester.pumpAndSettle();

    // Read-back shows the traveler's words exactly; nothing is armed yet.
    expect(find.byKey(const Key('med-review-intro')), findsOneWidget);
    expect(
      tester
          .widget<Text>(find.byKey(const Key('med-review-instructions')))
          .data,
      'One tablet with breakfast, as Dr Sen said.',
    );
    expect(med.plans.single.isConfirmed, isFalse);

    await scrollAndTap(tester, const Key('med-confirm'));
    await tester.pumpAndSettle();
    final p = med.plans.single;
    expect(p.isConfirmed, isTrue);
    expect(p.original.zone, 'Asia/Kolkata');
    // The plan's row is in a lazily built list: near a dose time the list
    // also shows that dose (with Taken), which can push the row below the
    // fold, so scroll to it as a person would (failed at 02:26 UTC on
    // 25-Dec-2026, 4 minutes before the 08:00 Kolkata dose).
    await tester.scrollUntilVisible(
      find.byKey(Key('med-plan-${p.id}')),
      80,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.descendant(
        of: find.byKey(Key('med-plan-${p.id}')),
        matching: find.textContaining('Reminders on'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('MED-01: similar names are flagged in the editor', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final med = await currentMedication();
    await med.savePlan(planAt(med, 'UTC', '08:00'));
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: med,
        home: const MedicationEditorScreen(initialZone: 'UTC'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('med-label')),
      'metformin 500mg',
    );
    await tester.pump();
    expect(find.byKey(const Key('med-similar')), findsOneWidget);
  });

  testWidgets(
    'X06 in the app: dismiss is not taken; Taken records once; drafts never appear',
    (tester) async {
      phoneSurface(tester);
      final now = DateTime.utc(2027, 4, 1, 8, 10);
      final settings = await freshSettings();
      final med = await currentMedication();
      final armed = planAt(med, 'UTC', '08:00');
      await med.savePlan(armed);
      // Confirmed the day before: a plan never creates doses before its
      // confirmation.
      await med.confirm(armed.id, now.subtract(const Duration(days: 1)));
      await med.savePlan(planAt(med, 'UTC', '08:05', label: 'Vitamin D'));
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: med,
          home: MedicationListScreen(clock: () => now),
        ),
      );
      await tester.pumpAndSettle();
      // 08:10 today: today's 08:00 dose is due; tomorrow's is upcoming.
      final dose = med.upcoming(now).first;
      expect(dose.planId, armed.id);
      expect(find.text('Due now'), findsOneWidget);

      await scrollAndTap(tester, Key('dose-dismiss-${dose.id}'));
      await tester.pumpAndSettle();
      expect(find.text('Dismissed, not marked as taken'), findsOneWidget);
      expect(med.log.records.single.action, DoseAction.dismissed);

      // A dismissed dose can still be marked taken from the plan view later.
      expect(
        await med.record(DoseRecord(dose.id, DoseAction.taken, now)),
        isTrue,
      );
      expect(
        await med.record(DoseRecord(dose.id, DoseAction.taken, now)),
        isFalse,
      );
      await tester.pumpAndSettle();
      expect(find.text('Taken'), findsWidgets);
      expect(
        med.log.records.where((r) => r.action == DoseAction.taken),
        hasLength(1),
      );
    },
  );

  testWidgets(
    'MED-02: a home schedule is previewed in the trip destination time',
    (tester) async {
      phoneSurface(tester);
      final now = DateTime.utc(2027, 4, 1, 0, 0);
      final settings = await freshSettings();
      final book = await currentBook();
      await book.createTrip(title: 'Japan', destination: 'JP');
      final med = await currentMedication();
      final p = planAt(med, 'Asia/Kolkata', '08:00');
      await med.savePlan(p);
      await med.confirm(p.id, now);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: med,
          home: MedicationListScreen(clock: () => now),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('That is 11:30 in Japan'), findsOneWidget);
    },
  );

  testWidgets('deleting a plan asks first and erases its history', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final med = await currentMedication();
    final p = planAt(med, 'UTC', '08:00');
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 1));
    await med.record(
      DoseRecord(
        '${p.id}@UTC@2027-04-01@08:00',
        DoseAction.taken,
        DateTime.utc(2027, 4, 1, 8),
      ),
    );
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: med,
        home: MedicationEditorScreen(planId: p.id),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('med-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('med-confirm-delete')));
    await tester.pumpAndSettle();
    expect(med.plans, isEmpty);
    expect(med.log.records, isEmpty);
    final reloaded = await MedicationBook.load();
    expect(reloaded.plans, isEmpty);
  });
}
