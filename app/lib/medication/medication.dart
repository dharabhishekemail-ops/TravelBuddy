/// Medication routines (MED-01..05): personal scheduling assistance only.
///
/// The app stores the traveler's own words and times and never writes dosing
/// advice.  A schedule keeps its original IANA zone; travel changes only how
/// it is displayed, unless the traveler supplies and confirms a replacement.
library;

import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../trips/models.dart';

bool _tzReady = false;

/// Loads the IANA time-zone database once.
void ensureTimeZones() {
  if (_tzReady) return;
  tzdata.initializeTimeZones();
  _tzReady = true;
}

bool isKnownZone(String name) {
  ensureTimeZones();
  try {
    tz.getLocation(name);
    return true;
  } catch (_) {
    return false;
  }
}

/// A clock time without a date or zone.
class LocalTime implements Comparable<LocalTime> {
  const LocalTime(this.hour, this.minute)
    : assert(hour >= 0 && hour < 24),
      assert(minute >= 0 && minute < 60);

  factory LocalTime.parse(String s) {
    final m = RegExp(r'^([01]\d|2[0-3]):([0-5]\d)$').firstMatch(s);
    if (m == null) throw FormatException('not HH:mm', s);
    return LocalTime(int.parse(m[1]!), int.parse(m[2]!));
  }

  final int hour;
  final int minute;

  @override
  String toString() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  @override
  int compareTo(LocalTime o) => (hour * 60 + minute) - (o.hour * 60 + o.minute);

  @override
  bool operator ==(Object other) =>
      other is LocalTime && other.hour == hour && other.minute == minute;

  @override
  int get hashCode => Object.hash(hour, minute);
}

/// Times of day in one IANA zone.
class DoseSchedule {
  DoseSchedule({required this.zone, required List<LocalTime> times})
    : times = ([
        ...{...times},
      ]..sort()) {
    if (!isKnownZone(zone)) {
      throw ArgumentError.value(zone, 'zone', 'not an IANA zone');
    }
    if (this.times.isEmpty) throw ArgumentError('at least one time is needed');
  }

  final String zone;
  final List<LocalTime> times;

  Map<String, Object?> toJson() => {
    'zone': zone,
    'times': [for (final t in times) t.toString()],
  };

  factory DoseSchedule.fromJson(Map<String, Object?> j) => DoseSchedule(
    zone: j['zone']! as String,
    times: [
      for (final t in (j['times']! as List)) LocalTime.parse(t as String),
    ],
  );
}

/// One confirmed schedule, the plan dates confirmed with it, and the time it
/// was in force: from its confirmation until the next switch (null = still
/// in force).
class ScheduleSegment {
  const ScheduleSegment(
    this.schedule,
    this.from, {
    this.until,
    required this.startDate,
    this.endDate,
  });
  final DoseSchedule schedule;
  final DateTime from;
  final DateTime? until;
  final CalendarDate startDate;
  final CalendarDate? endDate;

  ScheduleSegment closedAt(DateTime t) => ScheduleSegment(
    schedule,
    from,
    until: t,
    startDate: startDate,
    endDate: endDate,
  );

  Map<String, Object?> toJson() => {
    'schedule': schedule.toJson(),
    'from': from.toUtc().toIso8601String(),
    'until': until?.toUtc().toIso8601String(),
    'startDate': startDate.toString(),
    'endDate': endDate?.toString(),
  };

  factory ScheduleSegment.fromJson(
    Map<String, Object?> j, {
    required CalendarDate planStart,
    CalendarDate? planEnd,
  }) => ScheduleSegment(
    DoseSchedule.fromJson((j['schedule']! as Map).cast()),
    DateTime.parse(j['from']! as String),
    until: j['until'] == null ? null : DateTime.parse(j['until']! as String),
    startDate: j['startDate'] == null
        ? planStart
        : CalendarDate.parse(j['startDate']! as String),
    endDate: j['startDate'] == null
        ? planEnd
        : (j['endDate'] == null
              ? null
              : CalendarDate.parse(j['endDate']! as String)),
  );
}

class MedicationPlan {
  const MedicationPlan({
    required this.id,
    required this.label,
    required this.instructions,
    required this.original,
    required this.startDate,
    this.endDate,
    this.replacement,
    this.replacementActive = false,
    this.confirmedAt,
    this.history = const [],
    this.revision = 1,
  });

  final String id;

  /// Exactly as the traveler typed it from the package (MED-01).
  final String label;

  /// The traveler's or clinician's instructions, verbatim; never generated.
  final String instructions;

  /// The schedule in its original zone, as confirmed at home.
  final DoseSchedule original;

  /// A schedule the traveler supplied for the trip, if any (MED-02).
  final DoseSchedule? replacement;
  final bool replacementActive;

  /// Calendar days in the active schedule's zone.
  final CalendarDate startDate;
  final CalendarDate? endDate;

  /// Null = draft: nothing is reminded until the traveler confirms (MED-01).
  final DateTime? confirmedAt;

  /// Confirmed schedules, oldest first; the last one is in force.  Kept for
  /// two days after a switch so recent doses stay listed (MED-03).
  final List<ScheduleSegment> history;
  final int revision;

  /// When the schedule in force was confirmed in its current form (UTC).  No
  /// dose earlier than this is reminded, so confirming or switching never
  /// creates a dose in the past (MED-02: no silent changes).
  DateTime? get activeSince => history.isEmpty ? null : history.last.from;

  /// The schedule as last confirmed.  Its doses stay listed while the plan
  /// is being edited; reminders need a fresh confirmation (MED-01).
  DoseSchedule? get confirmedSchedule =>
      history.isEmpty ? null : history.last.schedule;

  String? get confirmedScheduleKey =>
      confirmedSchedule == null ? null : scheduleKey(confirmedSchedule!);

  bool get isConfirmed => confirmedAt != null;

  /// Identifies a schedule's zone and times; equal keys mean the same doses.
  static String scheduleKey(DoseSchedule s) => '${s.zone}|${s.times.join(',')}';

  DoseSchedule get active =>
      (replacementActive && replacement != null) ? replacement! : original;

  /// Any change to what or when clears the confirmation (MED-01).
  MedicationPlan edited({
    String? label,
    String? instructions,
    DoseSchedule? original,
    DoseSchedule? Function()? replacement,
    bool? replacementActive,
    CalendarDate? startDate,
    CalendarDate? Function()? endDate,
  }) => MedicationPlan(
    id: id,
    label: label ?? this.label,
    instructions: instructions ?? this.instructions,
    original: original ?? this.original,
    replacement: replacement == null ? this.replacement : replacement(),
    replacementActive: replacementActive ?? this.replacementActive,
    startDate: startDate ?? this.startDate,
    endDate: endDate == null ? this.endDate : endDate(),
    confirmedAt: null,
    history: history,
    revision: revision + 1,
  );

  /// The traveler confirmed the read-back.  If the active schedule differs
  /// from the one confirmed last time, it takes effect from now.
  MedicationPlan confirmed(DateTime nowUtc) {
    final now = nowUtc.toUtc();
    final unchanged =
        history.isNotEmpty &&
        scheduleKey(active) == scheduleKey(history.last.schedule);
    final current = ScheduleSegment(
      active,
      unchanged ? history.last.from : now,
      startDate: startDate,
      endDate: endDate,
    );
    final next = [
      for (final seg in unchanged ? history.take(history.length - 1) : history)
        // A closed segment is kept two days, so its doses stay listed.
        if (seg.until == null ||
            seg.until!.isAfter(now.subtract(const Duration(days: 2))))
          seg.until == null ? seg.closedAt(now) : seg,
      current,
    ];
    return MedicationPlan(
      id: id,
      label: label,
      instructions: instructions,
      original: original,
      replacement: replacement,
      replacementActive: replacementActive,
      startDate: startDate,
      endDate: endDate,
      confirmedAt: now,
      history: next,
      revision: revision,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'label': label,
    'instructions': instructions,
    'original': original.toJson(),
    'replacement': replacement?.toJson(),
    'replacementActive': replacementActive,
    'startDate': startDate.toString(),
    'endDate': endDate?.toString(),
    'confirmedAt': confirmedAt?.toIso8601String(),
    'history': [for (final seg in history) seg.toJson()],
    'revision': revision,
  };

  factory MedicationPlan.fromJson(Map<String, Object?> j) {
    DateTime? time(String k) =>
        j[k] == null ? null : DateTime.parse(j[k]! as String);
    DoseSchedule? schedule(String k) =>
        j[k] == null ? null : DoseSchedule.fromJson((j[k]! as Map).cast());
    final startDate = CalendarDate.parse(j['startDate']! as String);
    final endDate = j['endDate'] == null
        ? null
        : CalendarDate.parse(j['endDate']! as String);
    final original = DoseSchedule.fromJson((j['original']! as Map).cast());
    final replacement = schedule('replacement');
    final replacementActive = (j['replacementActive'] as bool?) ?? false;
    final confirmedAt = time('confirmedAt');
    final stored = j['history'] as List?;
    List<ScheduleSegment> history;
    if (stored != null) {
      history = [
        for (final seg in stored)
          ScheduleSegment.fromJson(
            (seg as Map).cast(),
            planStart: startDate,
            planEnd: endDate,
          ),
      ];
    } else {
      // Data saved before histories existed, by any earlier build.
      final active = (replacementActive && replacement != null)
          ? replacement
          : original;
      final current =
          schedule('confirmedSchedule') ??
          (confirmedAt != null ? active : null);
      final since = time('activeSince') ?? confirmedAt;
      final previous = schedule('previousSchedule');
      final previousUntil = time('previousUntil');
      history = [
        if (previous != null && previousUntil != null)
          // The older format did not record when the previous schedule began;
          // a day before the switch keeps its recent doses listed.
          ScheduleSegment(
            previous,
            previousUntil.subtract(const Duration(days: 1)),
            until: previousUntil,
            startDate: startDate,
            endDate: endDate,
          ),
        if (current != null && since != null)
          ScheduleSegment(
            current,
            since,
            startDate: startDate,
            endDate: endDate,
          ),
      ];
    }
    return MedicationPlan(
      id: j['id']! as String,
      label: j['label']! as String,
      instructions: (j['instructions'] as String?) ?? '',
      original: original,
      replacement: replacement,
      replacementActive: replacementActive,
      startDate: startDate,
      endDate: endDate,
      confirmedAt: confirmedAt,
      history: history,
      revision: (j['revision'] as int?) ?? 1,
    );
  }
}

/// One planned dose.  Its id comes from the plan, the schedule's zone and the
/// local day and time, so a repeated DST hour, a reboot or a duplicate clock
/// event can never create a second one (MED-03, X05).
class DoseOccurrence {
  const DoseOccurrence({
    required this.id,
    required this.planId,
    required this.zone,
    required this.localDate,
    required this.localTime,
    required this.instant,
    required this.movedByClockChange,
  });

  final String id;
  final String planId;
  final String zone;
  final CalendarDate localDate;
  final LocalTime localTime;

  /// The moment it falls due, in UTC.
  final DateTime instant;

  /// The local time did not exist (DST gap) and was moved forward.
  final bool movedByClockChange;
}

/// Doses of [plan] due in [fromUtc, toUtc) that may be reminded: only a
/// confirmed plan, only its active schedule, only from [MedicationPlan.activeSince].
List<DoseOccurrence> occurrences(
  MedicationPlan plan,
  DateTime fromUtc,
  DateTime toUtc,
) {
  if (!plan.isConfirmed) return const [];
  var from = fromUtc;
  if (plan.activeSince != null && plan.activeSince!.isAfter(from)) {
    from = plan.activeSince!;
  }
  return _scheduleOccurrences(
    plan.id,
    plan.active,
    plan.startDate,
    plan.endDate,
    from,
    toUtc,
  );
}

/// Doses of [plan] to list in the app in [fromUtc, toUtc): the last confirmed
/// schedule from its start (even while the plan is being edited), plus the
/// previous schedule until it was switched away from (MED-03: a due or
/// missed dose is never hidden).
List<DoseOccurrence> listedOccurrences(
  MedicationPlan plan,
  DateTime fromUtc,
  DateTime toUtc,
) {
  final out = <DoseOccurrence>[];
  for (final seg in plan.history) {
    // Each schedule's doses only while it was in force.
    final from = seg.from.isAfter(fromUtc) ? seg.from : fromUtc;
    final until = seg.until;
    final to = (until != null && until.isBefore(toUtc)) ? until : toUtc;
    out.addAll(
      _scheduleOccurrences(
        plan.id,
        seg.schedule,
        seg.startDate,
        seg.endDate,
        from,
        to,
      ),
    );
  }
  final seen = <String>{};
  return [
    for (final o in out..sort((a, b) => a.instant.compareTo(b.instant)))
      if (seen.add(o.id)) o,
  ];
}

List<DoseOccurrence> _scheduleOccurrences(
  String planId,
  DoseSchedule schedule,
  CalendarDate startDate,
  CalendarDate? endDate,
  DateTime fromUtc,
  DateTime toUtc,
) {
  if (!fromUtc.isBefore(toUtc)) return const [];
  ensureTimeZones();
  final loc = tz.getLocation(schedule.zone);
  final first = tz.TZDateTime.from(fromUtc.toUtc(), loc);
  final last = tz.TZDateTime.from(toUtc.toUtc(), loc);
  final out = <DoseOccurrence>[];
  var day = DateTime.utc(
    first.year,
    first.month,
    first.day,
  ).subtract(const Duration(days: 1));
  final lastDay = DateTime.utc(
    last.year,
    last.month,
    last.day,
  ).add(const Duration(days: 1));
  while (!day.isAfter(lastDay)) {
    final date = CalendarDate(day.year, day.month, day.day);
    final inRange =
        !(date < startDate) && (endDate == null || !(date > endDate));
    if (inRange) {
      for (final t in schedule.times) {
        final at = tz.TZDateTime(
          loc,
          date.year,
          date.month,
          date.day,
          t.hour,
          t.minute,
        );
        final moved =
            at.hour != t.hour || at.minute != t.minute || at.day != date.day;
        final utc = at.toUtc();
        if (!utc.isBefore(fromUtc.toUtc()) && utc.isBefore(toUtc.toUtc())) {
          out.add(
            DoseOccurrence(
              id: '$planId@${schedule.zone}@$date@$t',
              planId: planId,
              zone: schedule.zone,
              localDate: date,
              localTime: t,
              instant: DateTime.fromMillisecondsSinceEpoch(
                utc.millisecondsSinceEpoch,
                isUtc: true,
              ),
              movedByClockChange: moved,
            ),
          );
        }
      }
    }
    day = day.add(const Duration(days: 1));
  }
  out.sort((a, b) => a.instant.compareTo(b.instant));
  return out;
}

/// Rebuilds a dose from its id (`plan@zone@YYYY-MM-DD@HH:mm`), so doses
/// logged under an earlier schedule can still be listed after a switch.
/// Returns null for an id it cannot read.
DoseOccurrence? occurrenceFromId(String id) {
  final parts = id.split('@');
  if (parts.length != 4) return null;
  try {
    ensureTimeZones();
    final date = CalendarDate.parse(parts[2]);
    final time = LocalTime.parse(parts[3]);
    final at = tz.TZDateTime(
      tz.getLocation(parts[1]),
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    return DoseOccurrence(
      id: id,
      planId: parts[0],
      zone: parts[1],
      localDate: date,
      localTime: time,
      instant: DateTime.fromMillisecondsSinceEpoch(
        at.millisecondsSinceEpoch,
        isUtc: true,
      ),
      movedByClockChange:
          at.hour != time.hour ||
          at.minute != time.minute ||
          at.day != date.day,
    );
  } catch (_) {
    return null;
  }
}

/// Today's date in [zone] at [nowUtc]: a plan starts on its own zone's date,
/// not the phone's (the two can differ by a day).
CalendarDate todayIn(String zone, DateTime nowUtc) {
  ensureTimeZones();
  final t = tz.TZDateTime.from(nowUtc.toUtc(), tz.getLocation(zone));
  return CalendarDate(t.year, t.month, t.day);
}

/// The start date for a new plan: the earliest "today" among its schedules'
/// zones, so the first doses of whichever schedule is active are never lost.
/// Doses before the confirmation are excluded by `activeSince`.
CalendarDate startDateFor(List<DoseSchedule> schedules, DateTime nowUtc) {
  final days = [for (final sc in schedules) todayIn(sc.zone, nowUtc)]..sort();
  return days.first;
}

/// How a dose's moment reads in another zone, for the destination preview
/// (MED-02, X04).
class ZonedView {
  const ZonedView(this.date, this.time, this.dayShift);
  final CalendarDate date;
  final LocalTime time;

  /// Days later (+) or earlier (-) than the schedule's own date.
  final int dayShift;
}

ZonedView viewIn(DoseOccurrence o, String zone) {
  ensureTimeZones();
  final t = tz.TZDateTime.from(o.instant, tz.getLocation(zone));
  final date = CalendarDate(t.year, t.month, t.day);
  final shift = date
      .toUtcDateTime()
      .difference(o.localDate.toUtcDateTime())
      .inDays;
  return ZonedView(date, LocalTime(t.hour, t.minute), shift);
}

enum DoseAction { taken, snoozed, dismissed }

class DoseRecord {
  const DoseRecord(this.occurrenceId, this.action, this.at, {this.snoozeUntil});
  final String occurrenceId;
  final DoseAction action;
  final DateTime at;
  final DateTime? snoozeUntil;

  Map<String, Object?> toJson() => {
    'occurrence': occurrenceId,
    'action': action.name,
    'at': at.toUtc().toIso8601String(),
    'snoozeUntil': snoozeUntil?.toUtc().toIso8601String(),
  };

  factory DoseRecord.fromJson(Map<String, Object?> j) => DoseRecord(
    j['occurrence']! as String,
    DoseAction.values.byName(j['action']! as String),
    DateTime.parse(j['at']! as String),
    snoozeUntil: j['snoozeUntil'] == null
        ? null
        : DateTime.parse(j['snoozeUntil']! as String),
  );
}

enum DoseStatus { upcoming, due, snoozed, taken, dismissed, missed }

/// What the traveler recorded (MED-03).  Taken is recorded once; dismissal is
/// never taken; nothing is inferred from a dismissed notification (MED-05).
class DoseLog {
  DoseLog([List<DoseRecord>? records]) : _records = [...?records];

  static const grace = Duration(hours: 1);
  final List<DoseRecord> _records;

  List<DoseRecord> get records => List.unmodifiable(_records);

  /// Returns false when the record changes nothing (a second Taken tap).
  bool record(DoseRecord r) {
    final forThis = _records.where((x) => x.occurrenceId == r.occurrenceId);
    if (forThis.any((x) => x.action == DoseAction.taken)) return false;
    _records.add(r);
    return true;
  }

  DoseStatus status(DoseOccurrence o, DateTime nowUtc) {
    final forThis = _records.where((x) => x.occurrenceId == o.id).toList();
    if (forThis.any((x) => x.action == DoseAction.taken)) {
      return DoseStatus.taken;
    }
    if (forThis.isNotEmpty && forThis.last.action == DoseAction.dismissed) {
      return DoseStatus.dismissed;
    }
    // A snooze moves the end of the due window with it, so a snooze's
    // reminder never arrives for a dose already shown as missed.
    var dueUntil = o.instant;
    for (final r in forThis) {
      if (r.action == DoseAction.snoozed &&
          r.snoozeUntil != null &&
          r.snoozeUntil!.isAfter(dueUntil)) {
        dueUntil = r.snoozeUntil!;
      }
    }
    if (forThis.isNotEmpty &&
        forThis.last.action == DoseAction.snoozed &&
        forThis.last.snoozeUntil != null &&
        nowUtc.isBefore(forThis.last.snoozeUntil!)) {
      return DoseStatus.snoozed;
    }
    if (nowUtc.isBefore(o.instant)) return DoseStatus.upcoming;
    if (nowUtc.isBefore(dueUntil.add(grace))) return DoseStatus.due;
    return DoseStatus.missed;
  }
}

/// A notification the platform should deliver.  The id is stable for the
/// dose, so scheduling the same set twice replaces rather than duplicates.
class ReminderRequest {
  const ReminderRequest(
    this.notificationId,
    this.occurrenceId,
    this.at,
    this.showName,
  );
  final int notificationId;
  final String occurrenceId;
  final DateTime at;

  /// False = generic lock-screen wording, the default (MED-04, X11).
  final bool showName;
}

/// FNV-1a, 31 bits: stable across runs and platforms.
int stableNotificationId(String s) {
  var h = 0x811c9dc5;
  for (final c in s.codeUnits) {
    h ^= c;
    h = (h * 0x01000193) & 0xffffffff;
  }
  return h & 0x7fffffff;
}

List<ReminderRequest> reminderRequests(
  Iterable<MedicationPlan> plans,
  DateTime fromUtc,
  DateTime toUtc, {
  bool showNames = false,
}) {
  final occs = <String, DoseOccurrence>{};
  for (final p in plans) {
    for (final o in occurrences(p, fromUtc, toUtc)) {
      occs.putIfAbsent(o.id, () => o);
    }
  }
  final ordered = occs.values.toList()..sort((a, b) => a.id.compareTo(b.id));
  final used = <int>{};
  final out = <ReminderRequest>[];
  for (final o in ordered) {
    // A collision moves to the next free id; no dose is ever dropped.
    var id = stableNotificationId(o.id);
    while (!used.add(id)) {
      id = (id + 1) & 0x7fffffff;
    }
    out.add(ReminderRequest(id, o.id, o.instant, showNames));
  }
  out.sort((a, b) => a.at.compareTo(b.at));
  return out;
}

/// Labels that could be confused with [label] (MED-01: similar names need
/// review).  Compares letters and digits only, case-insensitively.
List<MedicationPlan> similarLabels(
  String label,
  Iterable<MedicationPlan> plans, {
  String? exceptId,
}) {
  String norm(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');
  final a = norm(label);
  if (a.isEmpty) return const [];
  return [
    for (final p in plans)
      if (p.id != exceptId)
        if (norm(p.label) case final b when b.isNotEmpty && _close(a, b)) p,
  ];
}

bool _close(String a, String b) {
  if (a == b) return true;
  if (a.length >= 4 && b.length >= 4 && (a.contains(b) || b.contains(a))) {
    return true;
  }
  return _levenshtein(a, b) <= (a.length < 6 ? 1 : 2);
}

int _levenshtein(String a, String b) {
  var prev = List<int>.generate(b.length + 1, (i) => i);
  for (var i = 1; i <= a.length; i++) {
    final cur = List<int>.filled(b.length + 1, 0)..[0] = i;
    for (var j = 1; j <= b.length; j++) {
      final cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
      cur[j] = [
        prev[j] + 1,
        cur[j - 1] + 1,
        prev[j - 1] + cost,
      ].reduce((x, y) => x < y ? x : y);
    }
    prev = cur;
  }
  return prev[b.length];
}
