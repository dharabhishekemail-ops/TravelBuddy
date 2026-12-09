/// Trips and travelers (ACC-01, ACC-02, ACC-04, ACC-05).
///
/// Dates are calendar dates, never timestamps: a trip from 10 to 20 January
/// stays 10 to 20 January whatever the phone's time zone does (TRP-05, MED-02).
library;

/// A date without a time or zone, stored as `YYYY-MM-DD`.
class CalendarDate implements Comparable<CalendarDate> {
  const CalendarDate(this.year, this.month, this.day);

  factory CalendarDate.parse(String s) {
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(s);
    if (m == null) throw FormatException('not a calendar date', s);
    final d = CalendarDate(
      int.parse(m[1]!),
      int.parse(m[2]!),
      int.parse(m[3]!),
    );
    final check = DateTime.utc(d.year, d.month, d.day);
    if (check.year != d.year || check.month != d.month || check.day != d.day) {
      throw FormatException('no such day', s);
    }
    return d;
  }

  /// The calendar day a picker returned, taken from its local fields.
  factory CalendarDate.fromDateTime(DateTime t) =>
      CalendarDate(t.year, t.month, t.day);

  final int year;
  final int month;
  final int day;

  /// Midnight UTC of this day, for display through date formatters only.
  DateTime toUtcDateTime() => DateTime.utc(year, month, day);

  @override
  String toString() =>
      '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-'
      '${day.toString().padLeft(2, '0')}';

  @override
  int compareTo(CalendarDate other) =>
      toUtcDateTime().compareTo(other.toUtcDateTime());

  bool operator <(CalendarDate other) => compareTo(other) < 0;
  bool operator >(CalendarDate other) => compareTo(other) > 0;

  @override
  bool operator ==(Object other) =>
      other is CalendarDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);
}

class Traveler {
  const Traveler({
    required this.id,
    this.name,
    this.label,
    this.isSelf = false,
    this.stepFree = false,
  });

  final String id;

  /// Null only for the phone's owner, shown as "You" in the current language.
  final String? name;

  /// Tells two people with the same name apart, for example "Mum" (ACC-05).
  final String? label;
  final bool isSelf;

  /// TRP-01: routes for this traveler avoid stairs.
  final bool stepFree;

  Traveler copyWith({String? name, String? label, bool? stepFree}) => Traveler(
    id: id,
    name: name ?? this.name,
    label: label ?? this.label,
    isSelf: isSelf,
    stepFree: stepFree ?? this.stepFree,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'label': label,
    'isSelf': isSelf,
    'stepFree': stepFree,
  };

  factory Traveler.fromJson(Map<String, Object?> j) => Traveler(
    id: j['id']! as String,
    name: j['name'] as String?,
    label: j['label'] as String?,
    isSelf: (j['isSelf'] as bool?) ?? false,
    stepFree: (j['stepFree'] as bool?) ?? false,
  );
}

class Trip {
  const Trip({
    required this.id,
    required this.title,
    required this.destination,
    this.place,
    this.start,
    this.end,
    this.travelerIds = const [],
    this.replyLanguage,
    this.localLanguage,
    this.revision = 1,
  });

  final String id;
  final String title;

  /// ISO 3166-1 alpha-2 code from the coverage registry.
  final String destination;

  /// Free text typed by the traveler, for example "Asakusa" (ACC-01: works
  /// without location permission).
  final String? place;
  final CalendarDate? start;
  final CalendarDate? end;
  final List<String> travelerIds;

  /// BCP 47 tag the guide speaks to the traveler in; null = the app language
  /// (ACC-02: independent of the interface and of the interpreter pair).
  final String? replyLanguage;

  /// BCP 47 tag used with locals; null = the destination's first language.
  final String? localLanguage;

  /// Increases on every saved change, so later stages can apply updates once.
  final int revision;

  bool get hasDates => start != null && end != null;

  /// True when both trips have dates and the ranges share at least one day.
  bool overlaps(Trip other) =>
      hasDates &&
      other.hasDates &&
      !(end! < other.start! || start! > other.end!);

  Trip copyWith({
    String? title,
    String? destination,
    String? Function()? place,
    CalendarDate? Function()? start,
    CalendarDate? Function()? end,
    List<String>? travelerIds,
    String? Function()? replyLanguage,
    String? Function()? localLanguage,
  }) => Trip(
    id: id,
    title: title ?? this.title,
    destination: destination ?? this.destination,
    place: place == null ? this.place : place(),
    start: start == null ? this.start : start(),
    end: end == null ? this.end : end(),
    travelerIds: travelerIds ?? this.travelerIds,
    replyLanguage: replyLanguage == null ? this.replyLanguage : replyLanguage(),
    localLanguage: localLanguage == null ? this.localLanguage : localLanguage(),
    revision: revision + 1,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'destination': destination,
    'place': place,
    'start': start?.toString(),
    'end': end?.toString(),
    'travelerIds': travelerIds,
    'replyLanguage': replyLanguage,
    'localLanguage': localLanguage,
    'revision': revision,
  };

  factory Trip.fromJson(Map<String, Object?> j) => Trip(
    id: j['id']! as String,
    title: j['title']! as String,
    destination: j['destination']! as String,
    place: j['place'] as String?,
    start: j['start'] == null
        ? null
        : CalendarDate.parse(j['start']! as String),
    end: j['end'] == null ? null : CalendarDate.parse(j['end']! as String),
    // Read now, so a bad element fails here and not on a later save.
    travelerIds: [
      for (final x in (j['travelerIds'] as List?) ?? const []) x as String,
    ],
    replyLanguage: j['replyLanguage'] as String?,
    localLanguage: j['localLanguage'] as String?,
    revision: (j['revision'] as int?) ?? 1,
  );
}
