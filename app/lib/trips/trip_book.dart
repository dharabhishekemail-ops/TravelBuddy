import 'dart:convert';

import '../core/future_fields.dart';

import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/stored_changes.dart';
import 'models.dart';

/// Raised when a new traveler cannot be told apart from an existing one.
class DuplicateTravelerException implements Exception {
  const DuplicateTravelerException(this.existing);
  final Traveler existing;
  @override
  String toString() => 'DuplicateTravelerException(${existing.name})';
}

/// The traveler's trips and companions, stored on the device (ACC-04, ACC-05).
///
/// Everything is written as one JSON document on every change, so a restart
/// restores exactly the last saved state.  Unreadable stored data is set aside
/// under keys starting with `[corruptKey].` (one per distinct backup), never
/// silently discarded; deleting a trip also removes it from those backups.  WP-23 moves this store to
/// encrypted storage.
class TripBook extends ChangeNotifier {
  TripBook._(this._prefs) {
    _restore();
  }

  static Future<TripBook> load() async {
    final book = TripBook._(await SharedPreferences.getInstance());
    await book._persistRecovery();
    return book;
  }

  static const storeKey = 'trips.v1';
  static const corruptKey = 'trips.v1.corrupt';
  static const welcomeKey = 'welcome.seen';
  static const draftKey = 'trips.draft.v1';

  final SharedPreferences _prefs;
  final Random _random = Random.secure();

  final List<Trip> _trips = [];
  final FutureFields _future = FutureFields();
  final List<Traveler> _travelers = [];
  String? _activeId;
  bool _recoveredFromCorruption = false;

  List<Trip> get trips => List.unmodifiable(_trips);
  List<Traveler> get travelers => List.unmodifiable(_travelers);
  Trip? get active => _activeId == null
      ? null
      : _trips.where((t) => t.id == _activeId).firstOrNull;

  /// A new trip half typed when the app was closed (ACC-04): the editor's
  /// fields, kept on this phone until the trip is saved or left on purpose.
  Map<String, Object?>? get draft {
    final raw = _prefs.getString(draftKey);
    if (raw == null) return null;
    try {
      return (jsonDecode(raw) as Map).cast<String, Object?>();
    } on Object {
      return null; // An unreadable draft is not offered.
    }
  }

  Future<void> saveDraft(Map<String, Object?> fields) =>
      _prefs.setString(draftKey, jsonEncode(fields));

  Future<void> clearDraft() => removeStored(_prefs, draftKey);

  /// True once after start-up if stored data could not be read.
  bool get recoveredFromCorruption => _recoveredFromCorruption;

  bool _welcomeSeenNow = false;
  bool get welcomeSeen =>
      _welcomeSeenNow || (_prefs.getBool(welcomeKey) ?? false);

  /// Best effort: if the phone refuses, the welcome shows again at the next
  /// start, which is harmless.
  Future<void> markWelcomeSeen() async {
    _welcomeSeenNow = true;
    try {
      await storeBool(_prefs, welcomeKey, true);
    } on StorageRefused {
      // Seen for this run only (_welcomeSeenNow).
    }
    notifyListeners();
  }

  Trip? trip(String id) => _trips.where((t) => t.id == id).firstOrNull;
  Traveler? traveler(String id) =>
      _travelers.where((t) => t.id == id).firstOrNull;
  Traveler? get self => _travelers.where((t) => t.isSelf).firstOrNull;

  /// Other trips whose dates share a day with [trip] (ACC-05).
  List<Trip> overlapping(Trip trip) => _trips
      .where((t) => t.id != trip.id && t.overlaps(trip))
      .toList(growable: false);

  String _newId(String prefix) =>
      '$prefix-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '-${_random.nextInt(1 << 32).toRadixString(36)}';

  void _restore() {
    final raw = _prefs.getString(storeKey);
    if (raw == null) return;
    Map<String, Object?> j;
    try {
      j = (jsonDecode(raw) as Map).cast<String, Object?>();
    } catch (_) {
      _recoveredFromCorruption = true;
      // Emptied, so the same data is not backed up again on every start.
      _pendingBackup = raw;
      _pendingStore = null;
      return;
    }
    // Entries are read one by one: an unreadable trip or traveler is set
    // aside and reported, never allowed to take the others with it.
    List<Object?> listOf(String key) {
      final v = j[key];
      if (v == null) return const [];
      if (v is List) return v;
      _recoveredFromCorruption = true;
      return const [];
    }

    _future.keepTop(j, const {'version', 'travelers', 'trips', 'active'});
    for (final e in listOf('travelers')) {
      try {
        final m = (e as Map).cast<String, Object?>();
        final t = Traveler.fromJson(m);
        _travelers.add(t);
        _future.keep('traveler:${t.id}', m, t.toJson());
      } catch (_) {
        _recoveredFromCorruption = true;
      }
    }
    for (final e in listOf('trips')) {
      try {
        final m = (e as Map).cast<String, Object?>();
        final t = Trip.fromJson(m);
        _trips.add(t);
        _future.keep('trip:${t.id}', m, t.toJson());
      } catch (_) {
        _recoveredFromCorruption = true;
      }
    }
    // A trip keeps only travelers that could be read; otherwise it could
    // never be saved again.
    final known = {for (final t in _travelers) t.id};
    for (var i = 0; i < _trips.length; i++) {
      final ids = _trips[i].travelerIds;
      final kept = [
        for (final id in ids)
          if (known.contains(id)) id,
      ];
      if (kept.length != ids.length) {
        _recoveredFromCorruption = true;
        _trips[i] = _trips[i].copyWith(travelerIds: kept);
      }
    }
    // A trip that breaks the book's own rules could never be saved again;
    // it is set aside with the unreadable ones.
    _trips.removeWhere((t) {
      try {
        _validate(t);
        return false;
      } catch (_) {
        _recoveredFromCorruption = true;
        return true;
      }
    });
    final active = j['active'];
    if (active != null && active is! String) _recoveredFromCorruption = true;
    _activeId = active is String && _trips.any((t) => t.id == active)
        ? active
        : null;
    if (_recoveredFromCorruption) {
      // The readable part becomes the store, so the same backup is not
      // taken again on the next start.
      _pendingBackup = raw;
      _pendingStore = _encode();
    }
  }

  /// Recovery writes found at start-up, done by [_persistRecovery].
  String? _pendingBackup;
  String? _pendingStore;

  /// Writes the copy of unreadable data first, and changes the store only once
  /// the copy exists.  If the phone refuses a write, the store is left as it
  /// was and the next start tries again; nothing is lost.
  Future<void> _persistRecovery() async {
    if (_pendingBackup == null) return;
    try {
      await _ensureBackup();
      final store = _pendingStore;
      if (store == null) {
        await removeStored(_prefs, storeKey);
      } else {
        await storeString(_prefs, storeKey, store);
      }
    } catch (_) {
      // Start-up never fails on storage (ACC-04).  Until the copy exists,
      // every change first tries again to write it (_ensureBackup).
    }
  }

  /// Writes the pending copy of unreadable data; throws if the phone refuses,
  /// so nothing overwrites the store before the copy exists.
  Future<void> _ensureBackup() async {
    final raw = _pendingBackup;
    if (raw == null) return;
    await _keepBackup(raw);
    _pendingBackup = null;
  }

  /// Each backup has its own key and is taken once; an earlier one is never
  /// overwritten.
  Future<void> _keepBackup(String raw) async {
    final exists = _prefs.getKeys().any(
      (k) => k.startsWith('$corruptKey.') && _prefs.getString(k) == raw,
    );
    if (!exists) {
      await storeString(
        _prefs,
        '$corruptKey.${DateTime.now().toUtc().toIso8601String()}',
        raw,
      );
    }
  }

  String _encode() => jsonEncode(
    _future.top({
      'version': 1,
      'travelers': [
        for (final t in _travelers)
          _future.onto('traveler:${t.id}', t.toJson()),
      ],
      'trips': [
        for (final t in _trips) _future.onto('trip:${t.id}', t.toJson()),
      ],
      'active': _activeId,
    }),
  );

  final ChangeQueue _changes = ChangeQueue();

  /// Applies [apply] to the state in memory and stores the result, one change
  /// at a time.  If the phone refuses the write, the state before the change
  /// comes back and the error is passed on, so nothing is shown or erased
  /// that was not stored.  [stored] runs once the store holds the change.
  Future<T> _change<T>(T Function() apply, {Future<void> Function()? stored}) =>
      _changes.run(() async {
        await _ensureBackup();
        final trips = List.of(_trips);
        final travelers = List.of(_travelers);
        final activeId = _activeId;
        final T result;
        try {
          result = apply();
          await storeString(_prefs, storeKey, _encode());
        } catch (_) {
          _trips
            ..clear()
            ..addAll(trips);
          _travelers
            ..clear()
            ..addAll(travelers);
          _activeId = activeId;
          notifyListeners();
          rethrow;
        }
        notifyListeners();
        if (stored != null) await stored();
        return result;
      });

  /// True while a copy of unreadable data is kept on the phone.
  bool get hasSetAside =>
      _prefs.getKeys().any((k) => k.startsWith('$corruptKey.'));

  /// Erases every copy of unreadable data (PRV-02).
  /// Every copy is tried; if the phone refuses one, the rest still go and
  /// the error is passed on, and the notice stays.
  /// Deletes every trip and traveler, every copy of unreadable data, and
  /// the welcome's "seen" mark (PRV-02: delete everything).
  Future<void> eraseAll() async {
    _future.clear();
    await _change(() {
      _trips.clear();
      _travelers.clear();
      _activeId = null;
    });
    await discardSetAside();
    await clearDraft();
    _welcomeSeenNow = false;
    await removeStored(_prefs, welcomeKey);
    notifyListeners();
  }

  Future<void> discardSetAside() => _changes.run(() async {
    // One job in the change queue: a deletion's backup scrub can never
    // write a copy back after it was removed here.
    if (_pendingBackup != null) {
      // The unreadable original is still the store: replace it with the
      // readable part first, so no copy is left behind.
      await storeString(_prefs, storeKey, _encode());
      _pendingBackup = null;
    }
    Object? failure;
    for (final k in _prefs.getKeys().toList()) {
      if (!k.startsWith('$corruptKey.')) continue;
      try {
        await removeStored(_prefs, k);
      } catch (e) {
        failure = e;
      }
    }
    if (failure != null) {
      notifyListeners();
      throw failure;
    }
    _recoveredFromCorruption = false;
    notifyListeners();
  });

  /// The phone's owner, created on first use.
  Future<Traveler> ensureSelf() async => self ?? await _change(_selfInMemory);

  /// The owner, added to memory if missing; stored by the calling change.
  Traveler _selfInMemory() {
    final existing = self;
    if (existing != null) return existing;
    final me = Traveler(id: _newId('traveler'), isSelf: true);
    _travelers.insert(0, me);
    return me;
  }

  /// Lina names the traveler "self": on first use the traveler has no id
  /// yet, so "a trip for me and my wife" could not include them (journey
  /// simulation, 29-Dec-2026).  Other ids pass through unchanged.
  List<String>? resolveTravelers(List<String>? ids) => ids == null
      ? null
      : [
          for (final id in ids)
            if (id == 'self') _selfInMemory().id else id,
        ];

  static String _norm(String? s) => (s ?? '').trim().toLowerCase();

  /// Adds a companion.  Two travelers with the same name must differ by label,
  /// so their tickets are never mixed up (ACC-05).
  Future<Traveler> addTraveler({
    required String name,
    String? label,
    bool stepFree = false,
    int? childAge,
    DateTime? now,
  }) => _change(() {
    final n = name.trim();
    if (n.isEmpty) throw ArgumentError.value(name, 'name', 'empty');
    if (childAge != null && (childAge < 0 || childAge > 17)) {
      throw ArgumentError.value(childAge, 'childAge', 'a child is 0 to 17');
    }
    final l = (label ?? '').trim();
    for (final t in _travelers) {
      if (!t.isSelf &&
          _norm(t.name) == _norm(n) &&
          _norm(t.label) == _norm(l)) {
        throw DuplicateTravelerException(t);
      }
    }
    final traveler = Traveler(
      id: _newId('traveler'),
      name: n,
      label: l.isEmpty ? null : l,
      stepFree: stepFree,
      childAge: childAge,
      ageNotedOn: childAge == null
          ? null
          : CalendarDate.fromDateTime(now ?? DateTime.now()),
    );
    _travelers.add(traveler);
    return traveler;
  });

  /// Travellers of a shared trip (GRP-01), with the ids the group uses:
  /// added, or updated when already on the phone.  The phone's owner is
  /// never changed from another phone.
  Future<void> putSharedTravelers(List<Traveler> list) => _change(() {
    for (final t in list) {
      final i = _travelers.indexWhere((x) => x.id == t.id);
      if (i >= 0 && _travelers[i].isSelf) continue;
      final shared = Traveler(
        id: t.id,
        name: t.name,
        label: t.label,
        stepFree: t.stepFree,
        childAge: t.childAge,
        ageNotedOn: t.ageNotedOn,
      );
      if (i < 0) {
        _travelers.add(shared);
      } else {
        _travelers[i] = shared;
      }
    }
  });

  /// A title no other trip uses, so two similar trips stay distinguishable.
  String uniqueTitle(String wanted, {String? exceptId}) {
    final base = wanted.trim().isEmpty ? '?' : wanted.trim();
    final taken = {
      for (final t in _trips)
        if (t.id != exceptId) _norm(t.title),
    };
    if (!taken.contains(_norm(base))) return base;
    for (var i = 2; ; i++) {
      final candidate = '$base ($i)';
      if (!taken.contains(_norm(candidate))) return candidate;
    }
  }

  void _validate(Trip t) {
    if (t.destination.length != 2) {
      throw ArgumentError.value(
        t.destination,
        'destination',
        'ISO 3166-1 alpha-2',
      );
    }
    if ((t.start == null) != (t.end == null)) {
      throw ArgumentError('start and end must both be set or both be empty');
    }
    if (t.hasDates && t.end! < t.start!) {
      throw ArgumentError('the trip cannot end before it starts');
    }
    for (final id in t.travelerIds) {
      if (traveler(id) == null) {
        throw ArgumentError.value(id, 'travelerIds', 'unknown traveler');
      }
    }
  }

  /// Creates a trip and makes it the active one: the traveler just chose it.
  Future<Trip> createTrip({
    required String title,
    required String destination,
    String? place,
    CalendarDate? start,
    CalendarDate? end,
    List<String>? travelerIds,
    String? replyLanguage,
    String? localLanguage,
  }) => _change(() {
    final me = _selfInMemory();
    final trip = Trip(
      id: _newId('trip'),
      title: uniqueTitle(title),
      destination: destination,
      place: (place ?? '').trim().isEmpty ? null : place!.trim(),
      start: start,
      end: end,
      // Nobody listed (Lina may send an empty list): the traveler alone,
      // never a trip with no one on it (journey simulation, 29-Dec-2026).
      travelerIds: (travelerIds == null || travelerIds.isEmpty)
          ? [me.id]
          : travelerIds,
      replyLanguage: replyLanguage,
      localLanguage: localLanguage,
    );
    _validate(trip);
    _trips.add(trip);
    _activeId = trip.id;
    return trip;
  });

  Future<Trip> updateTrip(Trip updated) => _change(() {
    final i = _trips.indexWhere((t) => t.id == updated.id);
    if (i < 0) throw ArgumentError.value(updated.id, 'id', 'unknown trip');
    // An edit may not leave a trip with nobody on it.  Only edits: a trip
    // stored that way earlier still loads (never set aside for it).
    if (updated.travelerIds.isEmpty) {
      throw ArgumentError.value(
        updated.travelerIds,
        'travelerIds',
        'a trip needs at least one traveler',
      );
    }
    final fixed = updated.title == _trips[i].title
        ? updated
        : Trip.fromJson({
            ...updated.toJson(),
            'title': uniqueTitle(updated.title, exceptId: updated.id),
          });
    _validate(fixed);
    _trips[i] = fixed;
    return fixed;
  });

  /// Explicit choice of the active trip (ACC-05); never guessed.
  Future<void> setActive(String? id) => _change(() {
    if (id != null && trip(id) == null) {
      throw ArgumentError.value(id, 'id', 'unknown trip');
    }
    _activeId = id;
  });

  /// Deletes a trip.  Travelers stay; if it was active, no trip is active
  /// until the traveler chooses one.
  Future<void> deleteTrip(String id) => _change(
    () {
      _trips.removeWhere((t) => t.id == id);
      if (_activeId == id) _activeId = null;
    },
    // Backups are scrubbed only once the store no longer holds the trip.  A
    // backup the phone fails to rewrite stays listed as set aside, where the
    // traveler can delete it.
    stored: () async {
      try {
        await _scrubBackups(id);
      } catch (_) {}
    },
  );

  /// PRV-02: erasing covers every stored copy.  A backup keeps everything
  /// except this trip; one that cannot be read, or that still holds the trip
  /// after filtering, is removed if it holds the trip's id.  Titles are not
  /// matched: another trip may carry the same title.
  Future<void> _scrubBackups(String id) async {
    for (final k in _prefs.getKeys().toList()) {
      if (!k.startsWith('$corruptKey.')) continue;
      final raw = _prefs.getString(k) ?? '';
      Map<String, Object?>? j;
      try {
        j = (jsonDecode(raw) as Map).cast<String, Object?>();
      } catch (_) {
        j = null;
      }
      if (j == null) {
        if (raw.contains('"id":"$id"')) await removeStored(_prefs, k);
        continue;
      }
      final trips = j['trips'];
      if (trips is List) {
        j['trips'] = [
          for (final t in trips)
            if (!(t is Map && t['id'] == id)) t,
        ];
      }
      if (j['active'] == id) j['active'] = null;
      final kept = jsonEncode(j);
      if (kept.contains('"id":"$id"')) {
        await removeStored(_prefs, k);
      } else {
        await storeString(_prefs, k, kept);
      }
    }
  }
}

/// Makes the [TripBook] available below the app root.
class TripScope extends InheritedNotifier<TripBook> {
  const TripScope({super.key, required TripBook book, required super.child})
    : super(notifier: book);

  /// Null where the app was built without trips (some tests).
  static TripBook? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TripScope>()?.notifier;

  static TripBook of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TripScope>();
    assert(scope != null, 'TripScope not found above this widget');
    return scope!.notifier!;
  }
}
