/// Regression tests for the fifth independent review of WP-22 (issue #19).
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

MedicationPlan draft(
  MedicationBook book, {
  String zone = 'UTC',
  List<String> times = const ['08:00'],
  String label = 'Metformin 500 mg',
  CalendarDate start = const CalendarDate(2026, 1, 1),
}) => MedicationPlan(
  id: book.newId(),
  label: label,
  instructions: '',
  original: DoseSchedule(
    zone: zone,
    times: [for (final t in times) LocalTime.parse(t)],
  ),
  startDate: start,
);

Future<void> switchTo(
  MedicationBook med,
  String id,
  String zone,
  String time,
  DateTime at,
) async {
  await med.savePlan(
    med
        .plan(id)!
        .edited(
          replacement: () =>
              DoseSchedule(zone: zone, times: [LocalTime.parse(time)]),
          replacementActive: true,
        ),
  );
  await med.confirm(id, at);
}

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test('V1 a dose from before the first confirmation never shows as missed after a switch', () async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    final p = draft(med, zone: 'Asia/Kolkata', times: ['08:00', '20:00']);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 4, 2, 4, 30)); // 10:00 IST
    await switchTo(
      med,
      p.id,
      'Asia/Dubai',
      '18:00',
      DateTime.utc(2027, 4, 2, 6, 30),
    );
    final listed = med
        .upcoming(DateTime.utc(2027, 4, 2, 7, 30))
        .map((o) => o.id);
    expect(listed, isNot(contains('${p.id}@Asia/Kolkata@2027-04-02@08:00')));
  });

  test(
    'V4 after two switches a missed dose of the first schedule is still listed',
    () async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = draft(med, times: ['09:00']);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 4, 1));
      await switchTo(med, p.id, 'UTC', '15:00', DateTime.utc(2027, 4, 2, 11));
      await switchTo(med, p.id, 'UTC', '17:00', DateTime.utc(2027, 4, 2, 13));
      final now = DateTime.utc(2027, 4, 2, 13, 30);
      final listed = med.upcoming(now);
      final missed = listed.firstWhere(
        (o) => o.id == '${p.id}@UTC@2027-04-02@09:00',
      );
      expect(med.log.status(missed, now), DoseStatus.missed);
      // Reminders come only from the schedule in force.
      final reminded = occurrences(
        med.plan(p.id)!,
        now,
        now.add(const Duration(days: 1)),
      );
      expect(reminded.every((o) => o.localTime.toString() == '17:00'), isTrue);
    },
  );

  test(
    'V3 deleting a plan removes it from backups of unreadable data',
    () async {
      SharedPreferences.setMockInitialValues({
        MedicationBook.storeKey: jsonEncode({
          'plans': [
            {
              'id': 'warf',
              'label': 'Warfarin 5 mg',
              'instructions': 'Evening',
              'original': {
                'zone': 'UTC',
                'times': ['20:00'],
              },
              'startDate': '2026-01-01',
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
              'occurrence': 'warf@UTC@2026-01-02@20:00',
              'action': 'taken',
              'at': '2026-01-02T20:01:00.000Z',
            },
          ],
        }),
      });
      final med = await currentMedication();
      final prefs = await SharedPreferences.getInstance();
      String backups() => [
        for (final k in prefs.getKeys())
          if (k.startsWith('${MedicationBook.corruptKey}.')) prefs.getString(k),
      ].join('|');
      expect(backups(), contains('Warfarin'));
      await med.deletePlan('warf');
      expect(backups(), isNot(contains('Warfarin')));
      expect(backups(), isNot(contains('warf@')));
    },
  );

  test('V3 deleting a trip removes it from backups too', () async {
    // An unreadable store that holds the trip's id as a stored value.  (It
    // used to match the title too; round 7 found that removes another
    // trip's backup, see X7.)
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: '{"trips":[{"id":"old","title":"Secret trip"',
    });
    final book = await TripBook.load();
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getKeys().where((k) => k.startsWith('${TripBook.corruptKey}.')),
      hasLength(1),
    );
    await book.deleteTrip('old');
    expect(
      prefs.getKeys().where((k) => k.startsWith('${TripBook.corruptKey}.')),
      isEmpty,
    );
  });

  test(
    'V5 the same unreadable data is backed up once, and the store is cleaned',
    () async {
      SharedPreferences.setMockInitialValues({
        MedicationBook.storeKey: jsonEncode({'plans': 'x'}),
      });
      await currentMedication();
      await currentMedication();
      await currentMedication();
      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getKeys().where(
          (k) => k.startsWith('${MedicationBook.corruptKey}.'),
        ),
        hasLength(1),
      );
      final again = await currentMedication();
      expect(
        again.recoveredFromCorruption,
        isFalse,
        reason: 'the store was rewritten',
      );
    },
  );

  testWidgets('V6 "Reminders on" is decided per plan', (tester) async {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    final med = await currentMedication();
    final later = draft(
      med,
      label: 'Starts next month',
      start: todayIn(
        'UTC',
        DateTime.now().toUtc().add(const Duration(days: 30)),
      ),
    );
    final now = draft(med, label: 'Daily now');
    for (final p in [later, now]) {
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.now().toUtc());
    }
    expect(med.hasPhoneReminders(now.id), isFalse, reason: 'no texts yet');
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: await currentBook(),
        medication: med,
        home: const MedicationListScreen(),
      ),
    );
    await tester.pumpAndSettle();
    expect(med.hasPhoneReminders(now.id), isTrue);
    expect(med.hasPhoneReminders(later.id), isFalse);
    final laterTile = tester.widget<ListTile>(
      find.byKey(Key('med-plan-${later.id}'), skipOffstage: false),
    );
    expect(
      (laterTile.subtitle! as Text).data,
      contains('reminders show only inside the app'),
    );
    final nowTile = tester.widget<ListTile>(
      find.byKey(Key('med-plan-${now.id}'), skipOffstage: false),
    );
    expect((nowTile.subtitle! as Text).data, contains('Reminders on'));
    await tester.pumpWidget(const SizedBox());
  });

  test('V7 a snooze past the grace hour keeps the dose due, not missed', () {
    final o = DoseOccurrence(
      id: 'p@UTC@2027-04-02@08:00',
      planId: 'p',
      zone: 'UTC',
      localDate: CalendarDate(2027, 4, 2),
      localTime: LocalTime(8, 0),
      instant: DateTime.utc(2027, 4, 2, 8),
      movedByClockChange: false,
    );
    final log = DoseLog([
      DoseRecord(
        o.id,
        DoseAction.snoozed,
        DateTime.utc(2027, 4, 2, 8, 55),
        snoozeUntil: DateTime.utc(2027, 4, 2, 9, 5),
      ),
    ]);
    expect(log.status(o, DateTime.utc(2027, 4, 2, 9, 3)), DoseStatus.snoozed);
    expect(log.status(o, DateTime.utc(2027, 4, 2, 9, 6)), DoseStatus.due);
    expect(log.status(o, DateTime.utc(2027, 4, 2, 10, 6)), DoseStatus.missed);
  });
}
