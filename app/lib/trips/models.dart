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

CalendarDate? _dateOrNull(Object? v) {
  if (v is! String) return null;
  try {
    return CalendarDate.parse(v);
  } on FormatException {
    return null;
  }
}

class Traveler {
  const Traveler({
    required this.id,
    this.name,
    this.label,
    this.isSelf = false,
    this.stepFree = false,
    this.childAge,
    this.ageNotedOn,
  });

  final String id;

  /// A child's age in years (0-17) on [ageNotedOn]; null for an adult.
  /// Hotels and airlines price children by age, so searches send it.
  final int? childAge;
  final CalendarDate? ageNotedOn;

  bool get isChild => childAge != null;

  /// The child's age on [day]: the age given, plus the whole years since it
  /// was given (a 7-year-old noted today is 8 on a trip next year).  Never
  /// less than the age given; null for an adult.
  int? ageOn(CalendarDate? day) {
    final age = childAge;
    if (age == null) return null;
    final noted = ageNotedOn;
    if (day == null || noted == null) return age;
    var years = day.year - noted.year;
    if (day.month < noted.month ||
        (day.month == noted.month && day.day < noted.day)) {
      years--;
    }
    return age + (years < 0 ? 0 : years);
  }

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
    childAge: childAge,
    ageNotedOn: ageNotedOn,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'label': label,
    'isSelf': isSelf,
    'stepFree': stepFree,
    if (childAge != null) 'childAge': childAge,
    if (ageNotedOn != null) 'ageNotedOn': '$ageNotedOn',
  };

  factory Traveler.fromJson(Map<String, Object?> j) => Traveler(
    id: j['id']! as String,
    name: j['name'] as String?,
    label: j['label'] as String?,
    isSelf: (j['isSelf'] as bool?) ?? false,
    stepFree: (j['stepFree'] as bool?) ?? false,
    childAge: switch (j['childAge']) {
      final int a when a >= 0 && a <= 17 => a,
      _ => null,
    },
    ageNotedOn: _dateOrNull(j['ageNotedOn']),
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
    this.budget,
    this.costs,
    this.plan,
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

  /// The traveler's budget for the trip (WP-39, AGT-02 planning part).
  final TripBudget? budget;

  /// Shared costs (GRP-02).
  final TripCosts? costs;

  /// The day-by-day plan Lina researched with the traveler (AGT-01, AGT-02).
  final TripPlan? plan;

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
    TripBudget? Function()? budget,
    TripCosts? Function()? costs,
    TripPlan? Function()? plan,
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
    budget: budget == null ? this.budget : budget(),
    costs: costs == null ? this.costs : costs(),
    plan: plan == null ? this.plan : plan(),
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
    // Only when set, so trips without one are stored exactly as before.
    if (budget != null) 'budget': budget!.toJson(),
    if (costs != null) 'costs': costs!.toJson(),
    if (plan != null) 'plan': plan!.toJson(),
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
    budget: switch (j['budget']) {
      null => null,
      final Map<Object?, Object?> b => TripBudget.fromJson(
        b.cast<String, Object?>(),
      ),
      _ => throw const FormatException('bad budget'),
    },
    costs: switch (j['costs']) {
      null => null,
      final Map<Object?, Object?> c => TripCosts.fromJson(
        c.cast<String, Object?>(),
      ),
      _ => throw const FormatException('bad costs'),
    },
    plan: switch (j['plan']) {
      null => null,
      final Map<Object?, Object?> p => TripPlan.fromJson(
        p.cast<String, Object?>(),
      ),
      _ => throw const FormatException('bad plan'),
    },
    revision: (j['revision'] as int?) ?? 1,
  );
}

/// The number of days [t] lasts, first and last included; null without
/// dates.
int? tripDays(Trip t) => t.hasDates
    ? t.end!.toUtcDateTime().difference(t.start!.toUtcDateTime()).inDays + 1
    : null;

/// A trip's budget (WP-39 phase 1, AGT-02 planning part): the traveler's own
/// estimates in one currency, whole units, so every sum is exact.  The app
/// adds them up; Lina never does the arithmetic.
class TripBudget {
  const TripBudget({
    required this.currency,
    this.flightsPerPerson = 0,
    this.stayPerNight = 0,
    this.transportPerDay = 0,
    this.foodPerDay = 0,
    this.activities = 0,
    this.marginPercent = 10,
  });

  /// ISO 4217 code, for example INR.
  final String currency;
  final int flightsPerPerson;
  final int stayPerNight;

  /// Per person per day.
  final int transportPerDay;

  /// Per person per day.
  final int foodPerDay;

  /// For the whole trip.
  final int activities;

  /// Added for the unexpected, 0-50.
  final int marginPercent;

  /// The largest amount one line takes: a typing slip, not a budget.
  static const maxAmount = 100000000;
  static final _code = RegExp(r'^[A-Z]{3}$');

  /// Throws [FormatException] for a budget that may not be stored.
  void check() {
    if (!_code.hasMatch(currency)) throw const FormatException('currency');
    for (final v in [
      flightsPerPerson,
      stayPerNight,
      transportPerDay,
      foodPerDay,
      activities,
    ]) {
      if (v < 0 || v > maxAmount) throw const FormatException('amount');
    }
    if (marginPercent < 0 || marginPercent > 50) {
      throw const FormatException('margin');
    }
  }

  Map<String, Object?> toJson() => {
    'currency': currency,
    'flightsPerPerson': flightsPerPerson,
    'stayPerNight': stayPerNight,
    'transportPerDay': transportPerDay,
    'foodPerDay': foodPerDay,
    'activities': activities,
    'marginPercent': marginPercent,
  };

  factory TripBudget.fromJson(Map<String, Object?> j) {
    int n(String k) => (j[k] as int?) ?? 0;
    final b = TripBudget(
      currency: j['currency']! as String,
      flightsPerPerson: n('flightsPerPerson'),
      stayPerNight: n('stayPerNight'),
      transportPerDay: n('transportPerDay'),
      foodPerDay: n('foodPerDay'),
      activities: n('activities'),
      marginPercent: (j['marginPercent'] as int?) ?? 10,
    );
    b.check();
    return b;
  }

  /// The breakdown for [days] days and [travelers] people (at least one).
  /// Without dates ([days] null) the per-day and per-night lines cannot be
  /// counted, so there is no total.
  BudgetBreakdown breakdown({required int? days, required int travelers}) {
    final people = travelers < 1 ? 1 : travelers;
    final nights = days == null ? null : (days > 1 ? days - 1 : 0);
    final lines = <BudgetLine>[
      BudgetLine(BudgetItem.flights, flightsPerPerson, people: people),
      BudgetLine(BudgetItem.stay, stayPerNight, nights: nights),
      BudgetLine(
        BudgetItem.transport,
        transportPerDay,
        people: people,
        days: days,
      ),
      BudgetLine(BudgetItem.food, foodPerDay, people: people, days: days),
      BudgetLine(BudgetItem.activities, activities),
    ];
    if (days == null) return BudgetBreakdown(lines, null, null, null);
    final subtotal = lines.fold<int>(0, (s, l) => s + l.total!);
    // Rounded up: a margin never comes out smaller than asked.
    final margin = (subtotal * marginPercent + 99) ~/ 100;
    return BudgetBreakdown(lines, subtotal, margin, subtotal + margin);
  }
}

enum BudgetItem { flights, stay, transport, food, activities }

/// One line: [amount] times the people, days or nights it counts.
class BudgetLine {
  const BudgetLine(
    this.item,
    this.amount, {
    this.people,
    this.days,
    this.nights,
  });

  final BudgetItem item;
  final int amount;
  final int? people;
  final int? days;
  final int? nights;

  bool get _countsDays =>
      item == BudgetItem.transport || item == BudgetItem.food;

  /// Null when the line needs days or nights that are not known.
  int? get total {
    if (_countsDays && days == null) return null;
    if (item == BudgetItem.stay && nights == null) return null;
    return amount *
        (people ?? 1) *
        (_countsDays ? days! : 1) *
        (item == BudgetItem.stay ? nights! : 1);
  }
}

class BudgetBreakdown {
  const BudgetBreakdown(this.lines, this.subtotal, this.margin, this.total);
  final List<BudgetLine> lines;
  final int? subtotal;
  final int? margin;
  final int? total;
}

/// A trip's shared costs (GRP-02): every expense with its amount converted
/// once into [currency], the one the group settles in.
class TripCosts {
  const TripCosts({required this.currency, this.expenses = const []});

  /// ISO 4217: what the group settles in.
  final String currency;
  final List<TripExpense> expenses;

  static final _code = RegExp(r'^[A-Z]{3}$');

  Map<String, Object?> toJson() => {
    'currency': currency,
    'expenses': [for (final e in expenses) e.toJson()],
  };

  factory TripCosts.fromJson(Map<String, Object?> j) {
    final currency = j['currency']! as String;
    if (!_code.hasMatch(currency)) throw const FormatException('currency');
    return TripCosts(
      currency: currency,
      expenses: [
        for (final e in (j['expenses'] as List?) ?? const [])
          TripExpense.fromJson((e as Map).cast<String, Object?>()),
      ],
    );
  }
}

/// What an expense was for (the budget's lines, and anything else).
enum ExpenseKind { flights, stay, transport, food, activities, other }

/// One expense: paid by one person, shared equally by [splitAmong].
class TripExpense {
  const TripExpense({
    required this.id,
    required this.title,
    required this.kind,
    required this.amount,
    required this.currency,
    required this.baseAmount,
    required this.paidBy,
    required this.splitAmong,
    required this.date,
    this.rate,
    this.rateOn,
  });

  final String id;
  final String title;
  final ExpenseKind kind;

  /// Minor units of [currency], as paid.
  final int amount;
  final String currency;

  /// Minor units of the trip's settle currency: converted once, at [rate].
  final int baseAmount;

  /// One unit of [currency] in the settle currency, as the traveler entered
  /// it ("91.50"), and the day they entered it; null in the settle currency.
  final String? rate;
  final CalendarDate? rateOn;

  final String paidBy;
  final List<String> splitAmong;
  final CalendarDate date;

  static const maxMinor = 1000000000000;

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'kind': kind.name,
    'amount': amount,
    'currency': currency,
    'baseAmount': baseAmount,
    'rate': rate,
    'rateOn': rateOn?.toString(),
    'paidBy': paidBy,
    'splitAmong': splitAmong,
    'date': date.toString(),
  };

  factory TripExpense.fromJson(Map<String, Object?> j) {
    final e = TripExpense(
      id: j['id']! as String,
      title: j['title']! as String,
      kind: ExpenseKind.values.byName(j['kind']! as String),
      amount: j['amount']! as int,
      currency: j['currency']! as String,
      baseAmount: j['baseAmount']! as int,
      rate: j['rate'] as String?,
      rateOn: switch (j['rateOn']) {
        final String s => CalendarDate.parse(s),
        _ => null,
      },
      paidBy: j['paidBy']! as String,
      splitAmong: [
        for (final p in (j['splitAmong'] as List?) ?? const []) p as String,
      ],
      date: CalendarDate.parse(j['date']! as String),
    );
    e.check();
    return e;
  }

  /// Throws [FormatException] for an expense that may not be stored.
  void check() {
    if (title.trim().isEmpty) throw const FormatException('title');
    if (amount <= 0 ||
        amount > maxMinor ||
        baseAmount < 0 ||
        baseAmount > maxMinor) {
      throw const FormatException('amount');
    }
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      throw const FormatException('currency');
    }
    if (splitAmong.isEmpty || splitAmong.toSet().length != splitAmong.length) {
      throw const FormatException('split');
    }
    if (paidBy.isEmpty) throw const FormatException('paidBy');
  }
}

/// A trip's plan as Lina researched it with the traveler (AGT-01, AGT-02):
/// a short summary, how to get there, one entry per day, and where the facts
/// came from, with the time it was made.  The traveler sees exactly what she
/// says (HUM-03); places, routes and times are from her search, so the plan
/// says when it was made and to check bookings and opening hours.
class TripPlan {
  TripPlan({
    required this.summary,
    required this.days,
    this.gettingThere = '',
    this.sources = const [],
    required this.madeAt,
  });

  static const maxDays = 30;
  static const maxText = 2000;

  final String summary;
  final String gettingThere;

  /// One text per day, in order ("Day 1" is the first).
  final List<String> days;

  /// Web pages the facts came from (https links).
  final List<String> sources;
  final DateTime madeAt;

  Map<String, Object?> toJson() => {
    'summary': summary,
    'gettingThere': gettingThere,
    'days': days,
    'sources': sources,
    'madeAt': madeAt.toUtc().toIso8601String(),
  };

  factory TripPlan.fromJson(Map<String, Object?> j) => TripPlan(
    summary: (j['summary'] as String?) ?? '',
    gettingThere: (j['gettingThere'] as String?) ?? '',
    days: [for (final d in (j['days'] as List?) ?? const []) d as String],
    sources: [for (final x in (j['sources'] as List?) ?? const []) x as String],
    madeAt: DateTime.parse(j['madeAt']! as String),
  );
}
