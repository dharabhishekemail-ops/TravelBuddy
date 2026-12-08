/// Regression tests for the seventh independent review of WP-22 (issue #19).
/// The adapter findings (X1-X5) are tested over the real plugin channel in
/// test/notifications/local_notifications_platform_test.dart; these cover
/// the book's side.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

const texts = ReminderTexts(
  genericTitle: 'Routine reminder',
  genericBody: 'It is time for your routine.',
  namedTitle: _named,
  channelName: 'Medicine reminders',
);
String _named(String label) => 'Time for $label';

Future<List<String>> backups(String prefix) async {
  final prefs = await SharedPreferences.getInstance();
  return [
    for (final k in prefs.getKeys())
      if (k.startsWith('$prefix.')) prefs.getString(k)!,
  ];
}

void main() {
  setUpAll(ensureTimeZones);

  test('X2 a dose ten minutes past is still asked for, so its pending reminder is kept', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    var now = DateTime.utc(2027, 3, 1, 7);
    await med.setTexts(texts, clock: () => now);
    final p = MedicationPlan(
      id: med.newId(),
      label: 'X',
      instructions: '',
      original: DoseSchedule(
        zone: 'UTC',
        times: [LocalTime.parse('06:00'), LocalTime.parse('08:00')],
      ),
      startDate: const CalendarDate(2027, 3, 1),
    );
    await med.savePlan(p);
    await med.confirm(p.id, now);
    now = DateTime.utc(2027, 3, 1, 8, 10);
    await med.syncReminders();
    final keys = fake.lastRequested.map((r) => r.key).toList();
    expect(keys, contains('${p.id}@UTC@2027-03-01@08:00'));
    // Two hours past, beyond the due window: not asked for.
    expect(keys, isNot(contains('${p.id}@UTC@2027-03-01@06:00')));
    // Once taken it is no longer asked for.
    await med.record(
      DoseRecord('${p.id}@UTC@2027-03-01@08:00', DoseAction.taken, now),
    );
    expect(
      fake.lastRequested.map((r) => r.key),
      isNot(contains('${p.id}@UTC@2027-03-01@08:00')),
    );
  });

  test('X5 a snooze follow-up carries its dose in its key', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    final now = DateTime.utc(2027, 3, 1, 8, 5);
    await med.setTexts(texts, clock: () => now);
    final p = MedicationPlan(
      id: med.newId(),
      label: 'X',
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 3, 1));
    final occ = '${p.id}@UTC@2027-03-01@08:00';
    await med.record(
      DoseRecord(
        occ,
        DoseAction.snoozed,
        now,
        snoozeUntil: now.add(const Duration(minutes: 10)),
      ),
    );
    final snooze = fake.lastRequested.where((r) => r.key == '$occ#snooze');
    expect(snooze, hasLength(1));
    expect(snooze.single.atUtc, now.add(const Duration(minutes: 10)));
  });

  test('X6 a backup whose log could not be filtered is removed when the plan is deleted', () async {
    SharedPreferences.setMockInitialValues({
      MedicationBook.storeKey: jsonEncode({
        'plans': [
          {
            'id': 'warf',
            'label': 'Warfarin 5 mg',
            'instructions': '',
            'original': {
              'zone': 'UTC',
              'times': ['20:00'],
            },
            'startDate': '2026-01-01',
          },
        ],
        // Not a list: the scrub cannot filter it.
        'log': {
          'x': {
            'occurrence': 'warf@UTC@2026-01-02@20:00',
            'action': 'taken',
            'at': '2026-01-02T20:01:00.000Z',
          },
        },
      }),
    });
    final med = await currentMedication();
    expect(med.recoveredFromCorruption, isTrue);
    expect(await backups(MedicationBook.corruptKey), hasLength(1));
    await med.deletePlan('warf');
    final left = await backups(MedicationBook.corruptKey);
    expect(left.join('|'), isNot(contains('warf')));
  });

  test('X7 deleting a plan keeps an unreadable backup of another plan with the same name', () async {
    SharedPreferences.setMockInitialValues({
      MedicationBook.storeKey:
          '{"plans":[{"id":"old","label":"Aspirin","instructions":"',
    });
    final med = await currentMedication();
    final p = MedicationPlan(
      id: med.newId(),
      label: 'Aspirin',
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );
    await med.savePlan(p);
    await med.deletePlan(p.id);
    expect(await backups(MedicationBook.corruptKey), hasLength(1));
    await med.deletePlan('old');
    expect(await backups(MedicationBook.corruptKey), isEmpty);
  });

  test('X7 deleting a trip keeps an unreadable backup of another trip with the same title', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: '{"trips":[{"id":"old","title":"Japan"',
    });
    final book = await TripBook.load();
    final t = await book.createTrip(title: 'Japan', destination: 'JP');
    await book.deleteTrip(t.id);
    expect(await backups(TripBook.corruptKey), hasLength(1));
  });

  test('X6 a trip backup whose trip list could not be filtered is removed with the trip', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: jsonEncode({
        'trips': {
          'a': {'id': 'gone', 'title': 'Secret', 'destination': 'JP'},
        },
        'travelers': [],
      }),
    });
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    expect(await backups(TripBook.corruptKey), hasLength(1));
    await book.deleteTrip('gone');
    expect(await backups(TripBook.corruptKey), isEmpty);
  });
}
