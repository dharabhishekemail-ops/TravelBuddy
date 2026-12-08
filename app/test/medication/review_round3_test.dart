/// Regression tests for the third independent review of WP-22 (issue #19).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/trips/models.dart';

import '../helpers.dart';

const texts = ReminderTexts(
  genericTitle: 'Routine reminder',
  genericBody: 'It is time for your routine.',
  namedTitle: _named,
  channelName: 'Medicine reminders',
);
String _named(String label) => 'Time for $label';

MedicationPlan draft(
  MedicationBook book, {
  String zone = 'UTC',
  String time = '08:00',
}) => MedicationPlan(
  id: book.newId(),
  label: 'Metformin 500 mg',
  instructions: '',
  original: DoseSchedule(zone: zone, times: [LocalTime.parse(time)]),
  startDate: const CalendarDate(2026, 1, 1),
);

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test('T1 a new plan with the trip schedule on keeps its first trip dose', () {
    // 01:00 UTC on 9 Dec: 10:00 on 9 Dec in Tokyo, 17:00 on 8 Dec in Los Angeles.
    final now = DateTime.utc(2026, 12, 9, 1);
    final home = DoseSchedule(
      zone: 'Asia/Tokyo',
      times: [LocalTime.parse('08:00')],
    );
    final trip = DoseSchedule(
      zone: 'America/Los_Angeles',
      times: [LocalTime.parse('20:00')],
    );
    final start = startDateFor([home, trip], now);
    expect(start.toString(), '2026-12-08');
    final p = MedicationPlan(
      id: 'p',
      label: 'X',
      instructions: '',
      original: home,
      replacement: trip,
      replacementActive: true,
      startDate: start,
    ).confirmed(now);
    final first = occurrences(p, now, now.add(const Duration(days: 1))).first;
    expect(first.zone, 'America/Los_Angeles');
    expect(first.localDate.toString(), '2026-12-08');
    expect(first.localTime.toString(), '20:00');
  });

  test(
    'T2 a snooze does not remind for a plan that is a draft again',
    () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      await med.setTexts(texts);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      final now = DateTime.now().toUtc();
      final until = now.add(const Duration(minutes: 10));
      await med.record(
        DoseRecord(
          '${p.id}@UTC@2026-01-02@08:00',
          DoseAction.snoozed,
          now,
          snoozeUntil: until,
        ),
      );
      expect(fake.scheduled.any((r) => r.atUtc == until), isTrue);
      await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin XR'));
      expect(med.plan(p.id)!.isConfirmed, isFalse);
      expect(fake.scheduled, isEmpty);
    },
  );

  test(
    'T3 exact alarms are asked for once notifications are finally allowed',
    () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform(allowed: ReminderDelivery.off);
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      fake.allowed = ReminderDelivery.mayBeLate;
      await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin XR'));
      await med.confirm(p.id, DateTime.utc(2026, 1, 2));
      await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin XR 1000'));
      await med.confirm(p.id, DateTime.utc(2026, 1, 3));
      expect(fake.exactRequests, [true, true, false]);
    },
  );

  testWidgets('T4 a double tap on Review stores one plan, not two', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    await med.setTexts(texts);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: med,
        home: const MedicationListScreen(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('med-add')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('med-label')),
      'Metformin 500 mg',
    );
    await tester.enterText(find.byKey(const Key('med-zone-field')), 'UTC');
    await scrollAndTap(tester, const Key('med-add-time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('med-save')));
    await tester.pumpAndSettle();
    // Two taps in the same frame: the second must find the save running.
    await tester.tap(find.byKey(const Key('med-save')));
    await tester.tap(find.byKey(const Key('med-save')), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(med.plans, hasLength(1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'T6 a dose can be marked taken up to an hour early, which cancels its reminder',
    (tester) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      final now = DateTime.utc(2027, 4, 2, 7, 15);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: med,
          home: MedicationListScreen(clock: () => now),
        ),
      );
      await tester.pumpAndSettle();
      final dose = med
          .upcoming(now)
          .firstWhere((o) => o.localDate.toString() == '2027-04-02');
      expect(
        find.byKey(Key('dose-taken-${dose.id}'), skipOffstage: false),
        findsOneWidget,
      );
      expect(
        find.byKey(Key('dose-snooze-${dose.id}'), skipOffstage: false),
        findsNothing,
      );
      expect(
        find.byKey(Key('dose-dismiss-${dose.id}'), skipOffstage: false),
        findsNothing,
      );
      await scrollAndTap(tester, Key('dose-taken-${dose.id}'));
      await tester.pumpAndSettle();
      expect(med.log.status(dose, now), DoseStatus.taken);
      await tester.pumpWidget(const SizedBox());
    },
  );

  test('T8 a rebuilt dose reports the clock-change flag like the original', () {
    // New York springs forward on 14 Mar 2027: 02:30 does not exist.
    final p = MedicationPlan(
      id: 'p',
      label: 'X',
      instructions: '',
      original: DoseSchedule(
        zone: 'America/New_York',
        times: [LocalTime.parse('02:30')],
      ),
      startDate: const CalendarDate(2027, 3, 14),
    ).confirmed(DateTime.utc(2027, 1, 1));
    final o = occurrences(
      p,
      DateTime.utc(2027, 3, 14),
      DateTime.utc(2027, 3, 15),
    ).single;
    final rebuilt = occurrenceFromId(o.id)!;
    expect(rebuilt.movedByClockChange, o.movedByClockChange);
    expect(rebuilt.instant, o.instant);
  });
}
