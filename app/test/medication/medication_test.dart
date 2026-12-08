import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/trips/models.dart';

MedicationPlan plan({
  String zone = 'Asia/Kolkata',
  List<String> times = const ['08:00', '20:00'],
  String start = '2027-04-01',
  bool confirmed = true,
  String label = 'Metformin 500 mg',
}) {
  final p = MedicationPlan(
    id: 'p1',
    label: label,
    instructions: 'One tablet with food, as my doctor said.',
    original: DoseSchedule(
      zone: zone,
      times: [for (final t in times) LocalTime.parse(t)],
    ),
    startDate: CalendarDate.parse(start),
  );
  // Confirmed well before every window these tests read.
  return confirmed ? p.confirmed(DateTime.utc(2026, 1, 1)) : p;
}

void main() {
  setUpAll(ensureTimeZones);

  test(
    'MED-01: a draft reminds nothing; confirming arms it; editing disarms it',
    () {
      final draft = plan(confirmed: false);
      final from = DateTime.utc(2027, 4, 1);
      final to = DateTime.utc(2027, 4, 3);
      expect(occurrences(draft, from, to), isEmpty);
      final armed = draft.confirmed(DateTime.utc(2027, 3, 31));
      expect(occurrences(armed, from, to), hasLength(4));
      final edited = armed.edited(
        original: DoseSchedule(
          zone: 'Asia/Kolkata',
          times: [LocalTime.parse('09:00')],
        ),
      );
      expect(edited.isConfirmed, isFalse);
      expect(edited.revision, armed.revision + 1);
      // The traveler's words are kept verbatim.
      expect(armed.instructions, 'One tablet with food, as my doctor said.');
    },
  );

  test('X04: 23:30 UTC on day 1 shows as 08:30 on day 2 at UTC+9', () {
    final p = plan(zone: 'UTC', times: ['23:30'], start: '2027-04-01');
    final o = occurrences(
      p,
      DateTime.utc(2027, 4, 1),
      DateTime.utc(2027, 4, 2),
    ).single;
    expect(o.localDate.toString(), '2027-04-01');
    final tokyo = viewIn(o, 'Asia/Tokyo');
    expect(tokyo.time.toString(), '08:30');
    expect(tokyo.date.toString(), '2027-04-02');
    expect(tokyo.dayShift, 1);
    // The schedule basis and its date stay as confirmed.
    expect(o.zone, 'UTC');
  });

  test('home schedule in India previewed in Japan: 08:00 IST is 11:30 JST', () {
    final p = plan();
    final first = occurrences(
      p,
      DateTime.utc(2027, 4, 1),
      DateTime.utc(2027, 4, 2),
    ).first;
    expect(first.localTime.toString(), '08:00');
    expect(viewIn(first, 'Asia/Tokyo').time.toString(), '11:30');
  });

  test('X05: a repeated DST hour gives one occurrence with one id, however often it is generated', () {
    // New York falls back on 7 Nov 2027: 01:30 happens twice.
    final p = plan(
      zone: 'America/New_York',
      times: ['01:30'],
      start: '2027-11-07',
    );
    final from = DateTime.utc(2027, 11, 7);
    final to = DateTime.utc(2027, 11, 8);
    final a = occurrences(p, from, to);
    final b = occurrences(p, from, to);
    expect(a, hasLength(1));
    expect(a.single.id, b.single.id);
    expect(reminderRequests([p, p], from, to), hasLength(1));
  });

  test(
    'a time inside a DST gap is moved forward and flagged, never dropped',
    () {
      // New York springs forward on 14 Mar 2027: 02:30 does not exist.
      final p = plan(
        zone: 'America/New_York',
        times: ['02:30'],
        start: '2027-03-14',
      );
      final o = occurrences(
        p,
        DateTime.utc(2027, 3, 14),
        DateTime.utc(2027, 3, 15),
      ).single;
      expect(o.movedByClockChange, isTrue);
      expect(o.localTime.toString(), '02:30');
    },
  );

  test('crossing the date line keeps one dose per confirmed occurrence', () {
    final p = plan(
      zone: 'Pacific/Auckland',
      times: ['09:00'],
      start: '2027-04-01',
    );
    final os = occurrences(
      p,
      DateTime.utc(2027, 3, 31),
      DateTime.utc(2027, 4, 5),
    );
    expect(os.map((o) => o.localDate.toString()).toSet(), hasLength(os.length));
    final honolulu = viewIn(os.first, 'Pacific/Honolulu');
    expect(honolulu.dayShift, -1);
  });

  test('MED-02: a replacement schedule is used only when active, and the original is kept', () {
    final home = plan();
    final trip = home
        .edited(
          replacement: () => DoseSchedule(
            zone: 'Asia/Tokyo',
            times: [LocalTime.parse('09:00')],
          ),
          replacementActive: true,
        )
        .confirmed(DateTime.utc(2027, 3, 31));
    final os = occurrences(
      trip,
      DateTime.utc(2027, 4, 1),
      DateTime.utc(2027, 4, 2),
    );
    expect(os.every((o) => o.zone == 'Asia/Tokyo'), isTrue);
    expect(trip.original.zone, 'Asia/Kolkata');
    final back = trip
        .edited(replacementActive: false)
        .confirmed(DateTime.utc(2027, 4, 10));
    expect(back.active.zone, 'Asia/Kolkata');
  });

  test('MED-03, X06: Taken records once, dismissal is never taken, missed after the grace period', () {
    final p = plan(times: ['08:00']);
    final o = occurrences(
      p,
      DateTime.utc(2027, 4, 1),
      DateTime.utc(2027, 4, 2),
    ).single;
    final log = DoseLog();
    expect(
      log.status(o, o.instant.subtract(const Duration(minutes: 5))),
      DoseStatus.upcoming,
    );
    expect(log.status(o, o.instant), DoseStatus.due);
    expect(
      log.status(o, o.instant.add(const Duration(hours: 2))),
      DoseStatus.missed,
    );

    log.record(DoseRecord(o.id, DoseAction.dismissed, o.instant));
    expect(
      log.status(o, o.instant.add(const Duration(minutes: 1))),
      DoseStatus.dismissed,
    );
    log.record(
      DoseRecord(
        o.id,
        DoseAction.snoozed,
        o.instant,
        snoozeUntil: o.instant.add(const Duration(minutes: 10)),
      ),
    );
    expect(
      log.status(o, o.instant.add(const Duration(minutes: 5))),
      DoseStatus.snoozed,
    );
    expect(log.record(DoseRecord(o.id, DoseAction.taken, o.instant)), isTrue);
    expect(log.record(DoseRecord(o.id, DoseAction.taken, o.instant)), isFalse);
    expect(
      log.records.where((r) => r.action == DoseAction.taken),
      hasLength(1),
    );
    expect(
      log.status(o, o.instant.add(const Duration(hours: 5))),
      DoseStatus.taken,
    );
  });

  test('MED-04, X11: reminders use generic wording unless the traveler chooses names', () {
    final p = plan();
    final from = DateTime.utc(2027, 4, 1);
    final to = DateTime.utc(2027, 4, 2);
    expect(reminderRequests([p], from, to).every((r) => !r.showName), isTrue);
    final ids = reminderRequests(
      [p],
      from,
      to,
    ).map((r) => r.notificationId).toList();
    expect(
      reminderRequests([p], from, to).map((r) => r.notificationId).toList(),
      ids,
    );
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('MED-01: similar medicine names are flagged for review', () {
    final existing = [plan(label: 'Metformin 500 mg')];
    expect(similarLabels('metformin 500mg', existing), hasLength(1));
    expect(similarLabels('Metformin', existing), hasLength(1));
    expect(similarLabels('Metfornin 500 mg', existing), hasLength(1));
    expect(similarLabels('Amlodipine 5 mg', existing), isEmpty);
  });

  test('times are unambiguous 24-hour values and zones must exist', () {
    expect(() => LocalTime.parse('8'), throwsFormatException);
    expect(() => LocalTime.parse('24:00'), throwsFormatException);
    expect(
      () =>
          DoseSchedule(zone: 'Mars/Olympus', times: [LocalTime.parse('08:00')]),
      throwsArgumentError,
    );
    expect(
      () => DoseSchedule(zone: 'UTC', times: const []),
      throwsArgumentError,
    );
  });
}
