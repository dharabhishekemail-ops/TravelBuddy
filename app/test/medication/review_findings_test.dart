/// Regression tests for the independent review of WP-22 (issue #19).  Each
/// test reproduces the failure scenario the review described.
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
import 'package:travelbuddy/settings/app_settings.dart';
import 'package:travelbuddy/trips/models.dart';

import '../helpers.dart';

const texts = ReminderTexts(
  genericTitle: 'Routine reminder',
  genericBody: 'It is time for your routine.',
  namedTitle: _named,
  channelName: 'Medicine reminders',
);
String _named(String label) => 'Time for $label';

MedicationPlan plan(
  MedicationBook book, {
  String zone = 'UTC',
  String time = '08:00',
  String label = 'Metformin 500 mg',
  CalendarDate start = const CalendarDate(2026, 1, 1),
}) => MedicationPlan(
  id: book.newId(),
  label: label,
  instructions: 'One tablet.',
  original: DoseSchedule(zone: zone, times: [LocalTime.parse(time)]),
  startDate: start,
);

Future<void> pumpApp(
  WidgetTester tester,
  MedicationBook med,
  Widget home, {
  bool withTrip = false,
}) async {
  phoneSurface(tester);
  final settings = await freshSettingsKeeping();
  final book = await currentBook();
  await tester.pumpWidget(
    TravelBuddyApp(settings: settings, book: book, medication: med, home: home),
  );
  await tester.pumpAndSettle();
}

/// Settings over the preferences already in place (the medication book was
/// loaded from them).
Future<AppSettings> freshSettingsKeeping() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('welcome.seen', true);
  return currentSettings();
}

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  group('R1 confirming schedules real phone reminders', () {
    test('confirm asks permission, schedules generic reminders, names only on request, delete clears', () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      await med.setTexts(texts);
      final p = plan(med);
      await med.savePlan(p);
      expect(fake.scheduled, isEmpty, reason: 'a draft schedules nothing');
      await med.confirm(p.id, DateTime.now().toUtc());
      expect(fake.asked, isTrue);
      expect(med.delivery, ReminderDelivery.onTime);
      // One daily dose over the 14-day horizon.
      expect(fake.scheduled.length, inInclusiveRange(13, 15));
      expect(
        fake.scheduled.every((r) => r.title == 'Routine reminder'),
        isTrue,
      );
      expect(
        fake.scheduled.every((r) => !r.body.contains('Metformin')),
        isTrue,
      );
      final ids = fake.scheduled.map((r) => r.id).toList();
      await med.syncReminders();
      expect(
        fake.scheduled.map((r) => r.id).toList(),
        ids,
        reason: 'resync replaces, never duplicates',
      );
      await med.setShowNames(true);
      expect(fake.scheduled.first.title, 'Time for Metformin 500 mg');
      await med.deletePlan(p.id);
      expect(fake.scheduled, isEmpty);
    });

    testWidgets(
      'notifications off: the list says reminders appear only in the app',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final fake = FakeReminderPlatform(allowed: ReminderDelivery.off);
        final med = await currentMedication(fake);
        final p = plan(med);
        await med.savePlan(p);
        await med.confirm(p.id, DateTime.now().toUtc());
        await pumpApp(tester, med, const MedicationListScreen());
        expect(med.delivery, ReminderDelivery.off);
        expect(find.byKey(const Key('med-delivery')), findsOneWidget);
        expect(
          find.textContaining('reminders appear only inside this app'),
          findsOneWidget,
        );
        expect(fake.scheduled, isEmpty);
      },
    );
  });

  testWidgets('R2 a missed dose stays on the list with a Taken button', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    final p = plan(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 1));
    final now = DateTime.utc(2027, 4, 2, 10, 0); // 08:00 dose, 2 h later
    await pumpApp(tester, med, MedicationListScreen(clock: () => now));
    expect(find.textContaining('Missed.'), findsOneWidget);
    expect(find.text('Taken'), findsWidgets);
  });

  testWidgets('R3 the list moves with time and records the tap time', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    final p = plan(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 1));
    var t = DateTime.utc(2027, 4, 2, 7, 50);
    // The book and the screen share one clock, as in the app.
    await med.setTexts(
      const ReminderTexts(
        genericTitle: 'Routine reminder',
        genericBody: 'It is time for your routine.',
        namedTitle: _namedTitle,
        channelName: 'Medicine reminders',
      ),
      clock: () => t,
    );
    await pumpApp(tester, med, MedicationListScreen(clock: () => t));
    await tester.scrollUntilVisible(
      find.text('Upcoming'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Upcoming'), findsWidgets);
    expect(find.text('Due now'), findsNothing);
    t = DateTime.utc(2027, 4, 2, 8, 20);
    await tester.pump(const Duration(minutes: 1));
    expect(find.text('Due now'), findsOneWidget);
    t = DateTime.utc(2027, 4, 2, 8, 30);
    final dose = med
        .upcoming(t)
        .firstWhere((o) => med.log.status(o, t) == DoseStatus.due);
    await scrollAndTap(tester, Key('dose-snooze-${dose.id}'));
    await tester.pumpAndSettle();
    final snooze = med.log.records.single;
    expect(snooze.at, DateTime.utc(2027, 4, 2, 8, 30));
    expect(snooze.snoozeUntil, DateTime.utc(2027, 4, 2, 8, 40));
    await tester.pumpWidget(const SizedBox());
  });

  test(
    'R4 a plan starts on its own zone\'s date, so tonight\'s dose is kept',
    () {
      // Phone in Tokyo at 01:00 on 9 Dec = 16:00 UTC on 8 Dec = 11:00 in New York.
      final nowUtc = DateTime.utc(2026, 12, 8, 16, 0);
      final start = todayIn('America/New_York', nowUtc);
      expect(start.toString(), '2026-12-08');
      final p = MedicationPlan(
        id: 'p',
        label: 'X',
        instructions: '',
        original: DoseSchedule(
          zone: 'America/New_York',
          times: [LocalTime.parse('20:00')],
        ),
        startDate: start,
      ).confirmed(nowUtc);
      final first = occurrences(
        p,
        nowUtc,
        nowUtc.add(const Duration(days: 1)),
      ).first;
      expect(first.localDate.toString(), '2026-12-08');
      expect(first.localTime.toString(), '20:00');
    },
  );

  testWidgets(
    'R5 one unreadable record no longer wipes the others, and the traveler is told',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        MedicationBook.storeKey: jsonEncode({
          'version': 1,
          'plans': [
            {
              'id': 'good',
              'label': 'Metformin',
              'instructions': '',
              'original': {
                'zone': 'UTC',
                'times': ['08:00'],
              },
              'startDate': '2026-01-01',
              'confirmedAt': '2026-01-01T00:00:00.000Z',
              'activeSince': '2026-01-01T00:00:00.000Z',
            },
            {
              'id': 'bad',
              'label': 'Broken',
              'original': {
                'zone': 'Mars/Base',
                'times': ['08:00'],
              },
              'startDate': '2026-01-01',
            },
          ],
          'log': [
            {
              'occurrence': 'good@UTC@2026-01-02@08:00',
              'action': 'taken',
              'at': '2026-01-02T08:01:00.000Z',
            },
            {
              'occurrence': 'good@UTC@2026-01-03@08:00',
              'action': 'eaten',
              'at': '2026-01-03T08:01:00.000Z',
            },
          ],
        }),
      });
      final med = await currentMedication();
      expect(med.plans.map((p) => p.id), ['good']);
      expect(med.log.records, hasLength(1));
      expect(med.recoveredFromCorruption, isTrue);
      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getKeys().where(
          (k) => k.startsWith('${MedicationBook.corruptKey}.'),
        ),
        hasLength(1),
      );
      await pumpApp(
        tester,
        med,
        MedicationListScreen(clock: () => DateTime.utc(2026, 1, 5)),
      );
      expect(find.byKey(const Key('med-recovered')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  group('R6 switching to a trip schedule is never silent', () {
    test('a switched schedule starts at its confirmation; unchanged edits keep matching Taken records', () async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = plan(med, zone: 'Asia/Kolkata', time: '08:00');
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 4, 1));
      final day = DateTime.utc(2027, 4, 2);
      final homeDose = occurrences(
        med.plan(p.id)!,
        day,
        day.add(const Duration(days: 1)),
      ).single;
      await med.record(
        DoseRecord(homeDose.id, DoseAction.taken, homeDose.instant),
      );

      // Editing only the instructions keeps the schedule and its doses.
      await med.savePlan(med.plan(p.id)!.edited(instructions: 'With food.'));
      await med.confirm(p.id, DateTime.utc(2027, 4, 2, 5));
      final again = occurrences(
        med.plan(p.id)!,
        day,
        day.add(const Duration(days: 1)),
      ).single;
      expect(again.id, homeDose.id);
      expect(
        med.log.status(again, DateTime.utc(2027, 4, 2, 6)),
        DoseStatus.taken,
      );

      // Switching to a Dubai schedule takes effect from its confirmation.
      final switchAt = DateTime.utc(2027, 4, 2, 5, 30);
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
      await med.confirm(p.id, switchAt);
      final next = occurrences(
        med.plan(p.id)!,
        day,
        day.add(const Duration(days: 2)),
      );
      expect(next.every((o) => !o.instant.isBefore(switchAt)), isTrue);
    });

    testWidgets(
      'the read-back warns when the first new dose is within a day of a taken dose',
      (tester) async {
        SharedPreferences.setMockInitialValues({});
        final med = await currentMedication();
        final p = plan(med, zone: 'Asia/Kolkata', time: '08:00');
        await med.savePlan(p);
        await med.confirm(p.id, DateTime.utc(2027, 4, 1));
        await med.record(
          DoseRecord(
            '${p.id}@Asia/Kolkata@2027-04-02@08:00',
            DoseAction.taken,
            DateTime.utc(2027, 4, 2, 2, 35),
          ),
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
        final now = DateTime.utc(2027, 4, 2, 5, 30);
        await pumpApp(
          tester,
          med,
          MedicationReviewScreen(planId: p.id, clock: () => now),
        );
        expect(find.byKey(const Key('med-switch-warning')), findsOneWidget);
        expect(
          find.byKey(const Key('med-last-taken'), skipOffstage: false),
          findsOneWidget,
        );
        expect(
          find.textContaining('(Asia/Dubai)', skipOffstage: false),
          findsWidgets,
        );
      },
    );
  });

  testWidgets(
    'R7 opening a confirmed plan and saving unchanged keeps it confirmed',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = plan(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 4, 1));
      await pumpApp(tester, med, MedicationEditorScreen(planId: p.id));
      await scrollAndTap(tester, const Key('med-save'));
      await tester.pumpAndSettle();
      expect(med.plan(p.id)!.isConfirmed, isTrue);
      expect(find.byType(MedicationReviewScreen), findsNothing);
    },
  );

  test(
    'R8 a notification id collision gets the next free id, no dose dropped',
    () {
      final seen = <int, String>{};
      String? a;
      String? b;
      for (var i = 0; a == null; i++) {
        final occ = 'p$i@UTC@2027-04-02@08:00';
        final id = stableNotificationId(occ);
        final other = seen[id];
        if (other != null) {
          a = other;
          b = occ;
        }
        seen[id] = occ;
      }
      MedicationPlan p(String occ) => MedicationPlan(
        id: occ.split('@').first,
        label: 'X',
        instructions: '',
        original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
        startDate: const CalendarDate(2027, 1, 1),
      ).confirmed(DateTime.utc(2027, 1, 1));
      final reqs = reminderRequests(
        [p(a), p(b!)],
        DateTime.utc(2027, 4, 2),
        DateTime.utc(2027, 4, 3),
      );
      expect(reqs, hasLength(2));
      expect(reqs.map((r) => r.notificationId).toSet(), hasLength(2));
    },
  );

  testWidgets('R9 the destination preview follows a change of active trip', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    final med = await currentMedication();
    final p = plan(med, zone: 'Asia/Kolkata', time: '08:00');
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 1));
    final book = await currentBook();
    await book.createTrip(title: 'Japan', destination: 'JP');
    final iceland = await book.createTrip(title: 'Iceland', destination: 'IS');
    final japan = book.trips.firstWhere((t) => t.destination == 'JP');
    await book.setActive(japan.id);
    phoneSurface(tester);
    final now = DateTime.utc(2027, 4, 2, 0, 0);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: book,
        medication: med,
        home: MedicationListScreen(clock: () => now),
      ),
    );
    await tester.pumpAndSettle();
    // Yesterday's and today's doses are both listed.
    expect(find.text('That is 11:30 in Japan'), findsWidgets);
    await book.setActive(iceland.id);
    await tester.pumpAndSettle();
    expect(find.text('That is 02:30 in Iceland'), findsWidgets);
    expect(find.text('That is 11:30 in Japan'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('R10 the phone-zone button updates the visible field too', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    await pumpApp(
      tester,
      med,
      MedicationEditorScreen(
        initialZone: 'Asia/Kolkata',
        phoneZone: () async => 'Europe/London',
      ),
    );
    // Text that matches no zone, so no suggestion list covers the button.
    await tester.enterText(find.byKey(const Key('med-zone-field')), 'Zzz');
    await scrollAndTap(tester, const Key('med-phone-zone'));
    await tester.pumpAndSettle();
    // The field must show the zone that will be saved.
    final field = tester.widget<TextField>(
      find.byKey(const Key('med-zone-field')),
    );
    expect(field.controller!.text, 'Europe/London');
  });
}

String _namedTitle(String label) => 'Time for $label';
