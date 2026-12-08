/// Deciding what the traveler means and what matters right now (DAT-01,
/// DAT-07, LOC-03, ADV-02).  Pure functions; no network, no model.
library;

/// A place the traveler may mean, for example one of two airports.
class PlaceCandidate {
  const PlaceCandidate({
    required this.id,
    required this.name,
    this.code,
    this.countryIso2,
  });
  final String id;
  final String name;

  /// An operator or IATA code such as `HND`.
  final String? code;
  final String? countryIso2;
}

sealed class Resolved<T> {
  const Resolved();
}

class Single<T> extends Resolved<T> {
  const Single(this.value);
  final T value;
}

/// Ask one question with these options; never choose silently (DAT-01).
class Clarify<T> extends Resolved<T> {
  const Clarify(this.options);
  final List<T> options;
}

class NoMatch<T> extends Resolved<T> {
  const NoMatch();
}

/// Resolves which place is meant.  A code printed on the traveler's ticket
/// decides; then the trip's destination narrows; otherwise one clarification.
Resolved<PlaceCandidate> resolvePlace(
  List<PlaceCandidate> candidates, {
  String? ticketCode,
  String? tripCountry,
}) {
  if (candidates.isEmpty) return const NoMatch();
  if (ticketCode != null) {
    final byCode = candidates
        .where((c) => c.code?.toUpperCase() == ticketCode.toUpperCase())
        .toList();
    if (byCode.length == 1) return Single(byCode.single);
  }
  var pool = candidates;
  if (tripCountry != null) {
    final inCountry = candidates
        .where((c) => c.countryIso2 == tripCountry)
        .toList();
    if (inCountry.isNotEmpty) pool = inCountry;
  }
  return pool.length == 1 ? Single(pool.single) : Clarify(pool);
}

/// What a suggestion is about, in order of priority (DAT-07, UX-06).
enum SuggestionKind {
  safety,
  itinerary,
  routine,
  service,
  discovery,
  promotion,
}

/// Minutes a detour needs; null components are unknown (ADV-02, TRP-06).
class DetourPlan {
  const DetourPlan({
    required this.walkThere,
    required this.queue,
    required this.activity,
    required this.walkBack,
    required this.buffer,
  });

  final Duration? walkThere;
  final Duration? queue;
  final Duration? activity;
  final Duration? walkBack;

  /// Boarding or transfer buffer from the source's rules.
  final Duration buffer;

  bool get fullyKnown =>
      walkThere != null &&
      queue != null &&
      activity != null &&
      walkBack != null;

  /// Total when every part is known.
  Duration? get total =>
      fullyKnown ? walkThere! + queue! + activity! + walkBack! + buffer : null;

  /// True only when every part is known and the total fits in [available].
  /// An unknown queue never counts as fitting (ADV-02 accept).
  bool fitsIn(Duration available) => total != null && total! <= available;
}

class Suggestion {
  const Suggestion(this.id, this.kind, {this.detour});
  final String id;
  final SuggestionKind kind;

  /// The time the suggestion needs, for discovery and promotion.
  final DetourPlan? detour;
}

/// The traveler's situation at this moment.
class Moment {
  const Moment({
    this.timeToNextCommitment,
    this.safetyEventActive = false,
    this.offersOptedIn = false,
    this.isMinor = false,
  });

  /// Time until the next boarding, transfer or booking; null when none.
  final Duration? timeToNextCommitment;
  final bool safetyEventActive;
  final bool offersOptedIn;
  final bool isMinor;
}

/// Orders suggestions by priority and drops those that do not fit the moment:
/// promotions need opt-in, never reach minors, pause during safety events and
/// must fit the time budget; discovery must fit too (DAT-07, LOC-03, ADV-02,
/// SAF-05).
List<Suggestion> arrange(List<Suggestion> suggestions, Moment m) {
  bool fits(Suggestion s) {
    final available = m.timeToNextCommitment;
    if (s.detour == null || available == null) return true;
    return s.detour!.fitsIn(available);
  }

  final kept = suggestions.where((s) {
    switch (s.kind) {
      case SuggestionKind.safety:
      case SuggestionKind.itinerary:
      case SuggestionKind.routine:
      case SuggestionKind.service:
        return true;
      case SuggestionKind.discovery:
        return !m.safetyEventActive && fits(s);
      case SuggestionKind.promotion:
        return m.offersOptedIn && !m.isMinor && !m.safetyEventActive && fits(s);
    }
  }).toList();
  kept.sort((a, b) => a.kind.index - b.kind.index);
  return kept;
}
