/// Regression tests for the second independent review of WP-22 (issue #19).
/// Each reproduces the failure scenario the review described, through the
/// same path the app uses.
library;

import 'dart:convert';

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
  List<String> times = const ['08:00'],
}) => MedicationPlan(
  id: book.newId(),
  label: 'Metformin 500 mg',
  instructions: 'One tablet.',
  original: DoseSchedule(
    zone: zone,
    times: [for (final t in times) LocalTime.parse(t)],
  ),
  startDate: const CalendarDate(2026, 1, 1),
);

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  testWidgets(
    'S1 confirming in the app schedules phone reminders in the app language',
    (tester) async {
      phoneSurface(tester);
      final settings = await freshSettings({'settings.locale': 'ja'});
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: med,
          home: MedicationReviewScreen(planId: p.id),
        ),
      );
      await tester.pumpAndSettle();
      expect(fake.scheduled, isEmpty);
      await scrollAndTap(tester, const Key('med-confirm'));
      await tester.pumpAndSettle();
      expect(fake.scheduled, isNotEmpty);
      expect(fake.scheduled.first.title, '習慣のリマインダー');
      expect(fake.channelName, '服薬リマインダー');
      await tester.pumpWidget(const SizedBox());
    },
  );

  test('S2 a dose marked taken or dismissed is not announced again', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    await med.setTexts(texts);
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2026, 1, 1));
    final now = DateTime.now().toUtc();
    final next = occurrences(
      med.plan(p.id)!,
      now,
      now.add(const Duration(days: 3)),
    );
    final before = fake.scheduled.length;
    await med.record(DoseRecord(next[0].id, DoseAction.taken, now));
    await med.record(DoseRecord(next[1].id, DoseAction.dismissed, now));
    expect(fake.scheduled.length, before - 2);
    final ids = fake.scheduled.map((r) => r.id).toSet();
    expect(ids.contains(stableNotificationId(next[0].id)), isFalse);
    expect(ids.contains(stableNotificationId(next[1].id)), isFalse);
  });

  test('S3 a snooze sets a real reminder for when it ends', () async {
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
    // Taking it cancels the follow-up.
    await med.record(
      DoseRecord('${p.id}@UTC@2026-01-02@08:00', DoseAction.taken, now),
    );
    expect(fake.scheduled.any((r) => r.atUtc == until), isFalse);
  });

  test(
    'S4 stored data of the wrong shape never stops the app from starting',
    () async {
      SharedPreferences.setMockInitialValues({
        MedicationBook.storeKey: jsonEncode({
          'plans': {},
          'log': 'x',
          'showNames': 'true',
        }),
      });
      final med = await currentMedication();
      expect(med.plans, isEmpty);
      expect(med.showNamesInNotifications, isFalse);
      expect(med.recoveredFromCorruption, isTrue);
    },
  );

  test(
    'S5 overlapping syncs end with the newest state, never a stale one',
    () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      fake.replaceDelays
        ..clear()
        ..addAll(List.filled(fake.replaceCalls, Duration.zero))
        ..addAll(const [Duration(milliseconds: 80), Duration.zero]);
      // Sync A (slow) starts with the plan; deleting starts sync B (fast).
      final a = med.setTexts(texts);
      final b = med.deletePlan(p.id);
      await Future.wait([a, b]);
      expect(
        fake.scheduled,
        isEmpty,
        reason: 'the deleted plan must not come back',
      );
    },
  );

  testWidgets('S6 no switch warning when only the instructions changed', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final med = await currentMedication();
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 1));
    await med.record(
      DoseRecord(
        '${p.id}@UTC@2027-04-02@08:00',
        DoseAction.taken,
        DateTime.utc(2027, 4, 2, 8, 5),
      ),
    );
    await med.savePlan(med.plan(p.id)!.edited(instructions: 'With food.'));
    final now = DateTime.utc(2027, 4, 2, 20);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: med,
        home: MedicationReviewScreen(planId: p.id, clock: () => now),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const Key('med-switch-warning'), skipOffstage: false),
      findsNothing,
    );
    expect(
      find.byKey(const Key('med-last-taken'), skipOffstage: false),
      findsOneWidget,
    );
  });

  testWidgets(
    'S7 reminders are re-set when the app returns, and the list says until when',
    (tester) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      final p = draft(med, times: ['08:00', '20:00']);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: med,
          home: const MedicationListScreen(),
        ),
      );
      await tester.pumpAndSettle();
      final calls = fake.replaceCalls;
      expect(med.scheduledUntil, isNotNull);
      expect(
        med.scheduledUntil!.isAfter(
          DateTime.now().add(const Duration(days: 12)),
        ),
        isTrue,
      );
      expect(find.byKey(const Key('med-scheduled-until')), findsOneWidget);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(fake.replaceCalls, greaterThan(calls));
      await tester.pumpWidget(const SizedBox());
    },
  );

  test(
    'S9 a dose taken under the home schedule stays listed after a switch',
    () async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = draft(med, zone: 'Asia/Kolkata');
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 4, 1));
      final home = '${p.id}@Asia/Kolkata@2027-04-02@08:00';
      await med.record(
        DoseRecord(home, DoseAction.taken, DateTime.utc(2027, 4, 2, 2, 35)),
      );
      await med.savePlan(
        med
            .plan(p.id)!
            .edited(
              replacement: () => DoseSchedule(
                zone: 'Asia/Dubai',
                times: [LocalTime.parse('10:00')],
              ),
              replacementActive: true,
            ),
      );
      await med.confirm(p.id, DateTime.utc(2027, 4, 2, 4, 30));
      final now = DateTime.utc(2027, 4, 2, 5);
      final listed = med.upcoming(now);
      expect(listed.map((o) => o.id), contains(home));
      final o = listed.firstWhere((o) => o.id == home);
      expect(med.log.status(o, now), DoseStatus.taken);
    },
  );

  test(
    'S10 Android exact alarms are asked for once, not on every confirm',
    () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform(allowed: ReminderDelivery.mayBeLate);
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin XR'));
      await med.confirm(p.id, DateTime.utc(2026, 1, 2));
      expect(fake.exactRequests, [true, false]);
      expect(med.delivery, ReminderDelivery.mayBeLate);
    },
  );
}
