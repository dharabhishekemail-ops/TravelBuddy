/// Regression tests for the sixth independent review of WP-22 (issue #19).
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

void main() {
  setUpAll(ensureTimeZones);

  test('W2 recovering from one bad record keeps "show names" on', () async {
    SharedPreferences.setMockInitialValues({
      MedicationBook.storeKey: jsonEncode({
        'plans': [],
        'log': [
          {
            'occurrence': 'x@UTC@2026-01-02@08:00',
            'action': 'eaten',
            'at': '2026-01-02T08:00:00.000Z',
          },
        ],
        'showNames': true,
      }),
    });
    final first = await currentMedication();
    expect(first.recoveredFromCorruption, isTrue);
    expect(first.showNamesInNotifications, isTrue);
    final again = await currentMedication();
    expect(again.showNamesInNotifications, isTrue);
    expect(again.recoveredFromCorruption, isFalse);
  });

  test('W3 a plan saved by an earlier build keeps its confirmed and previous schedules', () {
    final p = MedicationPlan.fromJson({
      'id': 'p',
      'label': 'Metformin',
      'instructions': '',
      'original': {
        'zone': 'UTC',
        'times': ['17:00'],
      },
      'startDate': '2026-01-01',
      // Being edited (no confirmation) after a switch this morning.
      'confirmedAt': null,
      'activeSince': '2027-04-02T11:00:00.000Z',
      'confirmedSchedule': {
        'zone': 'UTC',
        'times': ['15:00'],
      },
      'previousSchedule': {
        'zone': 'UTC',
        'times': ['09:00'],
      },
      'previousUntil': '2027-04-02T11:00:00.000Z',
    });
    expect(p.history, hasLength(2));
    final listed = listedOccurrences(
      p,
      DateTime.utc(2027, 4, 2),
      DateTime.utc(2027, 4, 3),
    );
    expect(listed.map((o) => o.localTime.toString()), ['09:00', '15:00']);
    expect(p.isConfirmed, isFalse);
    expect(
      occurrences(p, DateTime.utc(2027, 4, 2), DateTime.utc(2027, 4, 3)),
      isEmpty,
    );
  });

  test('W4 deleting "Aspirin" keeps "Aspirin 100" in the backup', () async {
    SharedPreferences.setMockInitialValues({
      MedicationBook.storeKey: jsonEncode({
        'plans': [
          {
            'id': 'a1',
            'label': 'Aspirin',
            'instructions': '',
            'original': {
              'zone': 'UTC',
              'times': ['08:00'],
            },
            'startDate': '2026-01-01',
          },
          {
            'id': 'a2',
            'label': 'Aspirin 100',
            'instructions': 'not with Aspirin',
            'original': {
              'zone': 'UTC',
              'times': ['09:00'],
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
      }),
    });
    final med = await currentMedication();
    await med.deletePlan('a1');
    final prefs = await SharedPreferences.getInstance();
    final backups = [
      for (final k in prefs.getKeys())
        if (k.startsWith('${MedicationBook.corruptKey}.')) prefs.getString(k)!,
    ];
    expect(backups, hasLength(1));
    final j = jsonDecode(backups.single) as Map;
    final ids = [for (final p in j['plans'] as List) (p as Map)['id']];
    expect(ids, ['a2', 'bad']);
  });

  test('W5 deleting a trip keeps the other trips in the backup', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: jsonEncode({
        'trips': [
          {
            'id': 't1',
            'title': 'Japan',
            'destination': 'JP',
            'start': '2027-02-30',
          },
          {'id': 't2', 'title': 'Japan (2)', 'destination': 'JP'},
        ],
        'travelers': [],
      }),
    });
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    final t = await book.createTrip(title: 'Japan', destination: 'JP');
    await book.deleteTrip(t.id);
    final prefs = await SharedPreferences.getInstance();
    final backups = [
      for (final k in prefs.getKeys())
        if (k.startsWith('${TripBook.corruptKey}.')) prefs.getString(k)!,
    ];
    expect(backups, hasLength(1));
    final titles = [
      for (final x in (jsonDecode(backups.single) as Map)['trips'] as List)
        (x as Map)['title'],
    ];
    expect(titles, ['Japan', 'Japan (2)']);
  });

  test(
    'W7 setting an end date in a draft does not hide today\'s confirmed doses',
    () async {
      final p = MedicationPlan(
        id: 'p',
        label: 'X',
        instructions: '',
        original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
        startDate: const CalendarDate(2027, 1, 1),
      ).confirmed(DateTime.utc(2027, 1, 1));
      final draft = p.edited(endDate: () => const CalendarDate(2027, 4, 1));
      final listed = listedOccurrences(
        draft,
        DateTime.utc(2027, 4, 2),
        DateTime.utc(2027, 4, 3),
      );
      expect(listed.map((o) => o.localDate.toString()), ['2027-04-02']);
      // Once confirmed, the end date applies.
      final confirmed = draft.confirmed(DateTime.utc(2027, 4, 2, 9));
      expect(
        occurrences(
          confirmed,
          DateTime.utc(2027, 4, 2, 9),
          DateTime.utc(2027, 4, 4),
        ),
        isEmpty,
      );
    },
  );

  test('W8 marking a dose taken asks the phone to clear its delivered notification', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    await med.setTexts(texts);
    final p = MedicationPlan(
      id: med.newId(),
      label: 'X',
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2026, 1, 1),
    );
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2026, 1, 1));
    final occ = '${p.id}@UTC@${todayIn('UTC', DateTime.now().toUtc())}@08:00';
    await med.record(DoseRecord(occ, DoseAction.taken, DateTime.now().toUtc()));
    expect(fake.lastClearDelivered!(occ, false), isTrue);
    expect(fake.lastClearDelivered!('$occ#snooze', false), isTrue);
  });
}
