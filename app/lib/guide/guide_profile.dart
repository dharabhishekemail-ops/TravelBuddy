import 'dart:convert';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/stored_changes.dart';

/// How Lina talks (CON-03).  The affectionate option CON-03 allows is an
/// explicit adult choice and is not offered.
enum GuideTone { friendly, professional, playful }

/// One thing the traveler asked Lina to keep in mind (HUM-04).
class GuideMemory {
  const GuideMemory({required this.id, required this.text, required this.at});

  final String id;
  final String text;
  final DateTime at;

  Map<String, Object?> toJson() => {
    'id': id,
    'text': text,
    'at': at.toUtc().toIso8601String(),
  };

  static GuideMemory? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = j['id'];
    final text = j['text'];
    final at = DateTime.tryParse('${j['at']}');
    if (id is! String || text is! String || text.trim().isEmpty || at == null) {
      return null;
    }
    return GuideMemory(id: id, text: text, at: at);
  }
}

/// The traveler's own Lina (HUM-04): her name, what she calls them, her
/// tone and what she remembers.  Kept only on this phone (PRV-01); every
/// part can be changed or erased at once (PRV-02).
class GuideProfile extends ChangeNotifier {
  GuideProfile._(this._prefs) {
    _read();
  }

  static Future<GuideProfile> load() async =>
      GuideProfile._(await SharedPreferences.getInstance());

  static const storeKey = 'guide.profile.v1';

  /// Where stored data that could not be fully read is set aside, with the
  /// time, before anything overwrites it (as the other stores do).
  static const corruptKey = 'guide.profile.v1.corrupt';

  /// Longest name, and longest thing to remember, in characters.
  static const maxName = 30;
  static const maxMemory = 200;

  /// How many things Lina keeps.
  static const maxMemories = 50;

  final SharedPreferences _prefs;
  final ChangeQueue _changes = ChangeQueue();
  final Random _random = Random.secure();

  String? _name;
  String? _callMe;
  GuideTone _tone = GuideTone.friendly;
  final List<GuideMemory> _memories = [];

  /// Stored text that could not be fully read, kept until it is set aside.
  String? _unread;

  /// True when stored data could not be fully read; a copy is kept.
  bool get recoveredFromCorruption => _recovered;
  bool _recovered = false;

  /// The name the traveler gave her; null means Lina.
  String? get name => _name;

  /// What she calls the traveler; null when not given.
  String? get callMe => _callMe;
  GuideTone get tone => _tone;

  /// Oldest first.
  List<GuideMemory> get memories => List.unmodifiable(_memories);
  GuideMemory? memory(String id) =>
      _memories.where((m) => m.id == id).firstOrNull;

  /// Reads what is stored; anything unreadable is left out, never guessed.
  void _read() {
    final raw = _prefs.getString(storeKey);
    if (raw == null) return;
    void unreadable() {
      _unread = raw;
      _recovered = true;
    }

    Object? j;
    try {
      j = jsonDecode(raw);
    } catch (_) {
      return unreadable();
    }
    if (j is! Map) return unreadable();
    final name = j['name'];
    final callMe = j['callMe'];
    _name = _cleanName(name);
    _callMe = _cleanName(callMe);
    if ((name != null && _name == null) ||
        (callMe != null && _callMe == null)) {
      unreadable();
    }
    final tone = j['tone'];
    final known = GuideTone.values.where((t) => t.name == tone).firstOrNull;
    if (tone != null && known == null) unreadable();
    _tone = known ?? GuideTone.friendly;
    final list = j['memories'];
    if (list != null && list is! List) unreadable();
    if (list is List) {
      for (final e in list) {
        final m = GuideMemory.fromJson(e);
        if (m == null || memory(m.id) != null) {
          unreadable();
          continue;
        }
        _memories.add(m);
      }
    }
  }

  static String? _cleanName(Object? v) {
    if (v is! String) return null;
    final t = v.trim();
    return t.isEmpty || t.length > maxName ? null : t;
  }

  String _encode() => jsonEncode({
    'version': 1,
    'name': _name,
    'callMe': _callMe,
    'tone': _tone.name,
    'memories': [for (final m in _memories) m.toJson()],
  });

  /// One change at a time; a refused write puts everything back as it was
  /// and passes the error on.
  Future<T> _change<T>(T Function() apply) => _changes.run(() async {
    // Unreadable data is set aside before the first write replaces it.
    final unread = _unread;
    if (unread != null) {
      await storeString(
        _prefs,
        '$corruptKey.${DateTime.now().toUtc().microsecondsSinceEpoch}',
        unread,
      );
      _unread = null;
    }
    final name = _name;
    final callMe = _callMe;
    final tone = _tone;
    final memories = List.of(_memories);
    final T result;
    try {
      result = apply();
      await storeString(_prefs, storeKey, _encode());
    } catch (_) {
      _name = name;
      _callMe = callMe;
      _tone = tone;
      _memories
        ..clear()
        ..addAll(memories);
      notifyListeners();
      rethrow;
    }
    notifyListeners();
    return result;
  });

  static String? _nameInput(String? v, String what) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return null;
    if (t.length > maxName) {
      throw ArgumentError.value(v, what, 'at most $maxName characters');
    }
    return t;
  }

  /// Empty or null gives her back her own name.
  Future<void> setName(String? value) {
    final v = _nameInput(value, 'name');
    return _change(() => _name = v);
  }

  /// Empty or null: she does not use a name for the traveler.
  Future<void> setCallMe(String? value) {
    final v = _nameInput(value, 'callMe');
    return _change(() => _callMe = v);
  }

  Future<void> setTone(GuideTone tone) => _change(() => _tone = tone);

  /// Keeps [text] in mind; the same thing twice is kept once.
  Future<GuideMemory> remember(String text, DateTime now) {
    final t = text.trim();
    if (t.isEmpty) throw ArgumentError.value(text, 'text', 'empty');
    if (t.length > maxMemory) {
      throw ArgumentError.value(text, 'text', 'at most $maxMemory characters');
    }
    return _change(() {
      final same = _memories
          .where((m) => m.text.toLowerCase() == t.toLowerCase())
          .firstOrNull;
      if (same != null) return same;
      if (_memories.length >= maxMemories) throw const MemoryFull();
      final m = GuideMemory(
        id:
            'mem-${now.microsecondsSinceEpoch.toRadixString(36)}'
            '-${_random.nextInt(1 << 32).toRadixString(36)}',
        text: t,
        at: now,
      );
      _memories.add(m);
      return m;
    });
  }

  /// Forgets one thing; a missing id is not an error.
  Future<void> forget(String id) =>
      _change(() => _memories.removeWhere((m) => m.id == id));

  /// Puts back a forgotten thing in its place (Undo).
  Future<void> restore(GuideMemory m, int index) => _change(() {
    final again = m.text.toLowerCase();
    if (memory(m.id) != null ||
        _memories.any((x) => x.text.toLowerCase() == again)) {
      return;
    }
    _memories.insert(index.clamp(0, _memories.length), m);
  });

  /// A copy of unreadable data is kept on this phone.
  bool get hasSetAside =>
      _prefs.getKeys().any((k) => k.startsWith('$corruptKey.'));

  /// Erases every copy of unreadable data (PRV-02).
  Future<void> discardSetAside() => _changes.run(() async {
    if (_unread != null) {
      await storeString(_prefs, storeKey, _encode());
      _unread = null;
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
    _recovered = false;
    notifyListeners();
  });

  /// Lina forgets the traveler: her memories, the name she calls them and the
  /// name and tone they chose for her (PRV-02: delete everything).
  Future<void> eraseAll() async {
    await setName(null);
    await setCallMe(null);
    await setTone(GuideTone.friendly);
    await forgetAll();
  }

  /// Forgets everything Lina remembers, set-aside copies included.  A copy
  /// the phone refuses to delete stays listed in the recovered notice, where
  /// it can be deleted again; the list itself is cleared either way.
  Future<void> forgetAll() async {
    await _change(_memories.clear);
    try {
      await discardSetAside();
    } on StorageRefused {
      _recovered = true;
      notifyListeners();
    }
  }
}

/// Lina already keeps [GuideProfile.maxMemories] things.
class MemoryFull implements Exception {
  const MemoryFull();
}

/// The traveler's Lina, for every screen below the app root.
class GuideProfileScope extends InheritedNotifier<GuideProfile> {
  const GuideProfileScope({
    super.key,
    required GuideProfile profile,
    required super.child,
  }) : super(notifier: profile);

  /// Null when the app was built without a profile (some tests).
  static GuideProfile? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<GuideProfileScope>()?.notifier;
}
