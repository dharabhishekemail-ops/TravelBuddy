/// Fields that a newer release of the app stored and this release does not
/// know (NFR-05).  When a faulty release is rolled back, the older app reads
/// the newer app's data; without this, its first save would write each record
/// back with only the fields it knows, and what the newer release added would
/// be gone when the fix ships.  Kept per record and written back underneath
/// this release's own fields, which always win.
///
/// Only the top level of each record is kept this way.  [clear] forgets
/// everything, for Delete everything (PRV-02).
library;

class FutureFields {
  final Map<String, Map<String, Object?>> _byId = {};
  Map<String, Object?> _top = const {};

  /// Remembers what the stored record [raw] holds beyond [known], this
  /// release's own encoding of the same record.
  void keep(String id, Map<String, Object?> raw, Map<String, Object?> known) {
    final extra = {
      for (final e in raw.entries)
        if (!known.containsKey(e.key)) e.key: e.value,
    };
    if (extra.isEmpty) {
      _byId.remove(id);
    } else {
      _byId[id] = extra;
    }
  }

  /// Remembers the store's top-level entries other than [known].
  void keepTop(Map<String, Object?> raw, Set<String> known) {
    _top = {
      for (final e in raw.entries)
        if (!known.contains(e.key)) e.key: e.value,
    };
  }

  /// [json] with the fields kept for record [id] underneath it.
  Map<String, Object?> onto(String id, Map<String, Object?> json) {
    final extra = _byId[id];
    return extra == null ? json : {...extra, ...json};
  }

  /// The store's [json] with the kept top-level entries underneath it.
  Map<String, Object?> top(Map<String, Object?> json) =>
      _top.isEmpty ? json : {..._top, ...json};

  void clear() {
    _byId.clear();
    _top = const {};
  }
}
