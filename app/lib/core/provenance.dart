/// Facts with their provenance (DAT-02, DAT-03, DAT-06).
///
/// Every time-sensitive or consequential value the app shows or speaks is a
/// [Sourced] value: what it is, how fresh it is, who said so and until when it
/// holds.  Nothing is presented as live once it has expired, and nothing is
/// filled in from model guesswork where an operator or authority is the only
/// acceptable source (NFR-02, UC-14).
library;

/// How a fact is known (DAT-02).
enum FactStatus {
  /// From a real-time feed, within its validity.
  live,

  /// From a published timetable or plan.
  scheduled,

  /// Last known value; its live validity has passed or the source is offline.
  cached,

  /// A prediction such as a queue or walking time (DAT-06).
  estimated,

  /// Not known.  Shown as unknown, never guessed.
  unknown,
}

/// Who a fact comes from, in order of trust for operational facts (DAT-03).
enum SourceKind {
  officialAuthority,
  operator,
  firstParty,
  partner,
  thirdParty,
  traveler,
  model,
}

/// What a fact is about; decides which sources may answer it (DAT-03).
enum FactCategory {
  /// Platforms, departures, delays, cancellations.
  railOperations,

  /// Emergency numbers and official safety notices.
  emergency,

  /// Opening hours, photography or audio rules of a venue.
  venueRules,

  /// How a ticket is used: gates, QR, boarding.
  ticketInstructions,

  /// Seats, rooms, attraction slots.
  bookingInventory,

  /// Anything else, such as a local story.
  general,
}

class Source {
  const Source({
    required this.id,
    required this.name,
    required this.kind,
    this.url,
  });

  final String id;
  final String name;
  final SourceKind kind;
  final Uri? url;

  @override
  bool operator ==(Object other) => other is Source && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Source($id)';
}

class Sourced<T> {
  const Sourced({
    required T this.value,
    required this.status,
    required Source this.source,
    this.providerTime,
    this.retrievedAt,
    this.expiresAt,
  }) : reason = null;

  /// A fact that is not known, with the reason shown to the traveler.
  const Sourced.unknown(String this.reason)
    : value = null,
      status = FactStatus.unknown,
      source = null,
      providerTime = null,
      retrievedAt = null,
      expiresAt = null;

  final T? value;
  final FactStatus status;
  final Source? source;

  /// When the provider says the value was true.
  final DateTime? providerTime;

  /// When the app received it.
  final DateTime? retrievedAt;

  /// When it stops being valid as stated.
  final DateTime? expiresAt;

  /// Why the value is unknown; null when known.
  final String? reason;

  bool get isKnown => status != FactStatus.unknown;

  bool isExpiredAt(DateTime now) =>
      expiresAt != null && !now.isBefore(expiresAt!);

  /// The status to present at [now] (DAT-02): a live value past its expiry
  /// is only the last known value; it is never presented as live.
  FactStatus statusAt(DateTime now) {
    if (status == FactStatus.live && isExpiredAt(now)) return FactStatus.cached;
    return status;
  }

  /// True when a live value has expired: "live status unavailable".
  bool isStaleAt(DateTime now) => status == FactStatus.live && isExpiredAt(now);

  /// The same value as last known, for an offline fallback (DAT-05).
  Sourced<T> asCached() => isKnown
      ? Sourced<T>(
          value: value as T,
          status: status == FactStatus.live ? FactStatus.cached : status,
          source: source!,
          providerTime: providerTime,
          retrievedAt: retrievedAt,
          expiresAt: expiresAt,
        )
      : this;

  @override
  String toString() => isKnown
      ? 'Sourced($value, ${status.name}, ${source!.id})'
      : 'Sourced.unknown($reason)';
}

/// Lower is more trusted.  Null means the kind may not answer this category.
int? trustRank(SourceKind kind, FactCategory category) {
  switch (category) {
    case FactCategory.railOperations:
    case FactCategory.emergency:
      // Verified local authority and operator first; never the model, never
      // an unverified traveler statement (DAT-03, NFR-02).
      return switch (kind) {
        SourceKind.officialAuthority => 0,
        SourceKind.operator => 1,
        SourceKind.firstParty => 2,
        SourceKind.partner => 3,
        SourceKind.thirdParty => 4,
        SourceKind.traveler => null,
        SourceKind.model => null,
      };
    case FactCategory.venueRules:
    case FactCategory.ticketInstructions:
    case FactCategory.bookingInventory:
      // First-party sources for venue rules, ticket use and inventory.
      return switch (kind) {
        SourceKind.firstParty => 0,
        SourceKind.operator => 1,
        SourceKind.officialAuthority => 2,
        SourceKind.partner => 3,
        SourceKind.thirdParty => 4,
        SourceKind.traveler => 5,
        SourceKind.model => null,
      };
    case FactCategory.general:
      return switch (kind) {
        SourceKind.officialAuthority => 0,
        SourceKind.firstParty => 1,
        SourceKind.operator => 2,
        SourceKind.partner => 3,
        SourceKind.thirdParty => 4,
        SourceKind.traveler => 5,
        SourceKind.model => 6,
      };
  }
}

/// The outcome of choosing among conflicting reports of one fact.
class Resolution<T> {
  const Resolution(this.chosen, this.overruled);

  /// The value to present, or unknown with a reason.
  final Sourced<T> chosen;

  /// Other known reports, most trusted first; shown on request.
  final List<Sourced<T>> overruled;

  /// True when an overruled report says something different (DAT-03 accept:
  /// the conflict is presented with the verified update and its source).
  bool get hasConflict =>
      overruled.any((o) => o.isKnown && o.value != chosen.value);
}

/// Picks the report to present (DAT-03): a valid report beats an expired one,
/// then the more trusted source, then the newer provider time.  Sources that
/// may not answer the category are ignored; if none remains, unknown.
Resolution<T> resolveReports<T>(
  List<Sourced<T>> reports,
  FactCategory category,
  DateTime now,
) {
  final eligible = [
    for (final r in reports)
      if (r.isKnown && trustRank(r.source!.kind, category) != null) r,
  ];
  if (eligible.isEmpty) {
    return const Resolution(
      Sourced.unknown('No acceptable source reports this.'),
      [],
    );
  }
  int compare(Sourced<T> a, Sourced<T> b) {
    final ea = a.isExpiredAt(now) ? 1 : 0;
    final eb = b.isExpiredAt(now) ? 1 : 0;
    if (ea != eb) return ea - eb;
    final ra = trustRank(a.source!.kind, category)!;
    final rb = trustRank(b.source!.kind, category)!;
    if (ra != rb) return ra - rb;
    final ta = a.providerTime ?? a.retrievedAt;
    final tb = b.providerTime ?? b.retrievedAt;
    if (ta == null || tb == null) return 0;
    return tb.compareTo(ta);
  }

  eligible.sort(compare);
  return Resolution(eligible.first, eligible.skip(1).toList(growable: false));
}

/// What one provider's feed contains (DAT-06).
class ProviderCoverage {
  const ProviderCoverage(this.source, this.fields);
  final Source source;
  final Set<String> fields;

  /// A field from this provider, or unknown with the reason when the provider
  /// does not supply it or this update omits it.  A timetable without
  /// platforms never yields a platform (DAT-06 accept).
  Sourced<T> field<T>(
    String name,
    T? value, {
    required FactStatus status,
    DateTime? providerTime,
    DateTime? retrievedAt,
    DateTime? expiresAt,
  }) {
    if (!fields.contains(name)) {
      return Sourced.unknown('${source.name} does not provide $name.');
    }
    if (value == null) {
      return Sourced.unknown('${source.name} did not include $name this time.');
    }
    return Sourced(
      value: value,
      status: status,
      source: source,
      providerTime: providerTime,
      retrievedAt: retrievedAt,
      expiresAt: expiresAt,
    );
  }
}
