/// Regression tests for the fourth independent review of WP-22 (issue #19).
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
  String time = '08:00',
}) => MedicationPlan(
  id: book.newId(),
  label: 'Metformin 500 mg',
  instructions: '',
  original: DoseSchedule(zone: zone, times: [LocalTime.parse(time)]),
  startDate: const CalendarDate(2026, 1, 1),
);

Future<void> show(WidgetTester tester, MedicationBook med, Widget home) async {
  phoneSurface(tester);
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('welcome.seen', true);
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await currentSettings(),
      book: await currentBook(),
      medication: med,
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  testWidgets(
    'U1 a due dose stays listed after a switch and while the plan is edited',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 4, 1));
      final due = '${p.id}@UTC@2027-04-02@08:00';

      // Label-only edit: the plan is a draft again, the due dose stays listed.
      await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin XR'));
      expect(
        med.upcoming(DateTime.utc(2027, 4, 2, 8, 30)).map((o) => o.id),
        contains(due),
      );
      await med.confirm(p.id, DateTime.utc(2027, 4, 2, 8, 31));

      // Switch to a Tokyo trip schedule at 08:35: the 08:00 UTC dose stays listed.
      await med.savePlan(
        med
            .plan(p.id)!
            .edited(
              replacement: () => DoseSchedule(
                zone: 'Asia/Tokyo',
                times: [LocalTime.parse('17:00')],
              ),
              replacementActive: true,
            ),
      );
      await med.confirm(p.id, DateTime.utc(2027, 4, 2, 8, 35));
      final now = DateTime.utc(2027, 4, 2, 8, 40);
      await show(tester, med, MedicationListScreen(clock: () => now));
      expect(find.byKey(Key('dose-$due'), skipOffstage: false), findsOneWidget);
      expect(find.text('Due now', skipOffstage: false), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('U2 a dismissed dose can be marked taken by tapping Taken', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 1));
    final now = DateTime.utc(2027, 4, 2, 8, 10);
    await show(tester, med, MedicationListScreen(clock: () => now));
    final id = '${p.id}@UTC@2027-04-02@08:00';
    await scrollAndTap(tester, Key('dose-dismiss-$id'));
    await tester.pumpAndSettle();
    expect(
      find.text('Dismissed, not marked as taken', skipOffstage: false),
      findsOneWidget,
    );
    expect(
      find.byKey(Key('dose-snooze-$id'), skipOffstage: false),
      findsNothing,
    );
    await scrollAndTap(tester, Key('dose-taken-$id'));
    await tester.pumpAndSettle();
    final o = med.upcoming(now).firstWhere((o) => o.id == id);
    expect(med.log.status(o, now), DoseStatus.taken);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'U3 adding a western trip zone to an existing plan never moves its start later',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final now = DateTime.now().toUtc();
      final p = MedicationPlan(
        id: med.newId(),
        label: 'Metformin 500 mg',
        instructions: '',
        original: DoseSchedule(
          zone: 'Asia/Tokyo',
          times: [LocalTime.parse('08:00')],
        ),
        startDate: todayIn('Asia/Tokyo', now),
      );
      await med.savePlan(p);
      await med.confirm(p.id, now);
      await show(tester, med, MedicationEditorScreen(planId: p.id));
      await scrollAndTap(tester, const Key('med-use-trip'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('trip-med-zone-field')),
        'America/Los_Angeles',
      );
      await tester.pumpAndSettle();
      // Close the suggestion list, as tapping away does on a phone.
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('trip-med-add-time'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('med-save'));
      await tester.pumpAndSettle();
      final la = todayIn('America/Los_Angeles', DateTime.now().toUtc());
      final tokyo = todayIn('Asia/Tokyo', now);
      final expected = la < tokyo ? la : tokyo;
      expect(med.plan(p.id)!.startDate, expected);
    },
  );

  test(
    'U4 a snooze from an abandoned schedule in the same zone does not ring',
    () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      await med.setTexts(texts);
      final p = draft(med, zone: 'Asia/Kolkata');
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      final now = DateTime.now().toUtc();
      final today = todayIn('Asia/Kolkata', now);
      final until = now.add(const Duration(minutes: 10));
      await med.record(
        DoseRecord(
          '${p.id}@Asia/Kolkata@$today@08:00',
          DoseAction.snoozed,
          now,
          snoozeUntil: until,
        ),
      );
      await med.savePlan(
        med
            .plan(p.id)!
            .edited(
              replacement: () => DoseSchedule(
                zone: 'Asia/Kolkata',
                times: [LocalTime.parse('10:00')],
              ),
              replacementActive: true,
            ),
      );
      await med.confirm(p.id, now);
      expect(fake.scheduled.any((r) => r.atUtc == until), isFalse);
    },
  );

  testWidgets(
    'U7 a confirmed plan says "Reminders on" only when the phone has them set',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform(allowed: ReminderDelivery.off);
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2026, 1, 1));
      await show(tester, med, const MedicationListScreen());
      // The notice above it now carries an Open settings button: scroll to
      // the plan as a traveller would.
      await tester.scrollUntilVisible(
        find.textContaining('reminders show only inside the app'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.textContaining('Reminders on', skipOffstage: false),
        findsNothing,
      );
      expect(
        find.textContaining(
          'reminders show only inside the app',
          skipOffstage: false,
        ),
        findsOneWidget,
      );
      // The heading says what the list holds.
      expect(
        find.text('Last and next 24 hours', skipOffstage: false),
        findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
    },
  );

  test('U9 a second corruption keeps the first backup', () async {
    SharedPreferences.setMockInitialValues({
      MedicationBook.storeKey: '{broken 1',
    });
    await currentMedication();
    final prefs = await SharedPreferences.getInstance();
    await Future<void>.delayed(const Duration(milliseconds: 2));
    await prefs.setString(MedicationBook.storeKey, jsonEncode({'plans': 'x'}));
    await currentMedication();
    final backups = prefs.getKeys().where(
      (k) => k.startsWith('${MedicationBook.corruptKey}.'),
    );
    expect(backups, hasLength(2));
    expect(backups.map(prefs.getString), contains('{broken 1'));
  });
}
