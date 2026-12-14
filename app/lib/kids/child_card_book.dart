import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/stored_changes.dart';

/// A card for a lost child (KID-01): shown on the phone, shared or printed,
/// in the destination's language and in English.  Works offline and without
/// a pass.  The child's details stay on this phone, apart from trips and
/// anything a partner or analytics could see (PRV-02, SAF-05).
class ChildCard {
  const ChildCard({
    required this.id,
    required this.name,
    this.age,
    this.notes = '',
    required this.parentPhone,
    this.stay = '',
    this.photo,
  });

  final String id;
  final String name;
  final int? age;

  /// Allergies and medical notes.
  final String notes;
  final String parentPhone;

  /// Where the family is staying.
  final String stay;

  /// File name of the photo kept in the app's own files, if any.
  final String? photo;

  ChildCard copyWith({
    String? name,
    int? Function()? age,
    String? notes,
    String? parentPhone,
    String? stay,
    String? Function()? photo,
  }) => ChildCard(
    id: id,
    name: name ?? this.name,
    age: age == null ? this.age : age(),
    notes: notes ?? this.notes,
    parentPhone: parentPhone ?? this.parentPhone,
    stay: stay ?? this.stay,
    photo: photo == null ? this.photo : photo(),
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'age': age,
    'notes': notes,
    'parentPhone': parentPhone,
    'stay': stay,
    'photo': photo,
  };

  /// Every field is checked here, so a bad entry is set aside at start.
  factory ChildCard.fromJson(Map<String, Object?> j) {
    final name = j['name']! as String;
    final phone = j['parentPhone']! as String;
    if (name.trim().isEmpty || phone.trim().isEmpty) {
      throw const FormatException('name and phone are required');
    }
    final age = j['age'] as int?;
    if (age != null && (age < 0 || age > 17)) {
      throw const FormatException('age out of range');
    }
    return ChildCard(
      id: j['id']! as String,
      name: name,
      age: age,
      notes: (j['notes'] as String?) ?? '',
      parentPhone: phone,
      stay: (j['stay'] as String?) ?? '',
      // Cards saved before 14-Dec-2026 held a full path: keep the name.
      photo: switch (j['photo']) {
        final String p => photoName(p),
        _ => null,
      },
    );
  }
}

/// Where child photos are kept.  The app uses [FilePhotoStore]; tests use an
/// in-memory stand-in.  A card stores only the photo's file name: iOS can move
/// the app's folder on an update, so a full path would point nowhere.
abstract class PhotoStore {
  /// Finds the folder; until it is known, [fileFor] answers null.
  Future<void> init();

  /// Copies the picked photo at [sourcePath] into the app's own files and
  /// returns the kept copy's file name.
  Future<String> keep(String sourcePath, String cardId);

  /// The full path of the kept photo [name] now, or null before [init].
  String? fileFor(String name);

  /// Deletes a kept photo; a missing file is not an error.
  Future<void> remove(String name);

  /// Deletes kept photos written before [before] for which [inUse] (asked
  /// with the file name) answers false: left by a deletion that failed, or an
  /// editor closed abruptly.  A photo kept since then is never touched, and
  /// [inUse] is asked at the moment of deleting.
  Future<void> sweep(bool Function(String name) inUse, DateTime before);
}

/// The last part of a path, which is what a card stores.
String photoName(String pathOrName) => pathOrName.split('/').last;

class FilePhotoStore implements PhotoStore {
  FilePhotoStore({Future<Directory> Function()? root})
    : _root = root ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _root;
  String? _dir;

  Future<Directory> _folder() async {
    final dir = Directory('${(await _root()).path}/child_cards');
    _dir = dir.path;
    return dir;
  }

  @override
  Future<void> init() async => _folder();

  @override
  String? fileFor(String name) {
    final dir = _dir;
    return dir == null ? null : '$dir/${photoName(name)}';
  }

  @override
  Future<String> keep(String sourcePath, String cardId) async {
    final dir = await _folder();
    await dir.create(recursive: true);
    final stamp = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final name = '$cardId-$stamp.jpg';
    final copy = await File(sourcePath).copy('${dir.path}/$name');
    // A copy can keep the picked photo's old date (iOS); the sweep judges
    // age by this date, so the copy is stamped as new.
    await copy.setLastModified(DateTime.now());
    return name;
  }

  @override
  Future<void> remove(String name) async {
    final dir = await _folder();
    final f = File('${dir.path}/${photoName(name)}');
    if (await f.exists()) await f.delete();
  }

  @override
  Future<void> sweep(bool Function(String name) inUse, DateTime before) async {
    final dir = await _folder();
    if (!await dir.exists()) return;
    await for (final f in dir.list()) {
      if (f is! File) continue;
      if ((await f.lastModified()).isAfter(before)) continue;
      if (!inUse(photoName(f.path))) await f.delete();
    }
  }
}

/// The child cards on this phone.
class ChildCardBook extends ChangeNotifier {
  ChildCardBook._(this._prefs, this._photos) {
    _restore();
  }

  static Future<ChildCardBook> load({PhotoStore? photos}) async {
    final book = ChildCardBook._(
      await SharedPreferences.getInstance(),
      photos ?? FilePhotoStore(),
    );
    await book._persistRecovery();
    book._started = DateTime.now();
    // In the background, so a slow or unanswered file lookup never holds up
    // the app's start.
    unawaited(book.photosReady().catchError((Object _) {}));
    return book;
  }

  Future<void>? _ready;
  DateTime? _started;

  /// Completes once the photo folder is known: cards then show their
  /// photos, and photos no card uses are deleted (PRV-02; a photo of a card
  /// in a change not yet stored counts as in use).  A lookup that failed is
  /// tried again on the next call, so one slow or failed start never hides
  /// the photos, or skips the clean-up, for the whole session.
  Future<void> photosReady() => _ready ??= _photos.init().then(
    (_) {
      notifyListeners();
      final started = _started;
      _started = null;
      if (started != null) {
        unawaited(
          _photos
              .sweep((name) => _keeping > 0 || _photoInUse(name), started)
              .catchError((Object _) {}),
        );
      }
    },
    onError: (Object e, StackTrace s) {
      _ready = null;
      Error.throwWithStackTrace(e, s);
    },
  );

  static const storeKey = 'kids.v1';
  static const corruptKey = 'kids.v1.corrupt';

  final SharedPreferences _prefs;
  final PhotoStore _photos;
  final Random _random = Random.secure();
  final List<ChildCard> _cards = [];
  final ChangeQueue _changes = ChangeQueue();

  /// Photos of the cards as they were when the current change began: until
  /// it is stored (or undone) they stay in use.
  Set<String> _pinned = const {};

  /// Photos being copied in: their copies may still carry the picked
  /// photo's old date, so the clean-up leaves every photo alone meanwhile.
  int _keeping = 0;

  bool _photoInUse(String name) =>
      _pinned.contains(name) ||
      _cards.any((c) => c.photo != null && photoName(c.photo!) == name);

  /// The full path to show [card]'s photo, or null.  Null for a photo also
  /// while the folder is not known yet: the lookup is (re)started and the
  /// book notifies once it is known.
  String? photoFile(String? name) {
    if (name == null) return null;
    final file = _photos.fileFor(name);
    if (file == null) unawaited(photosReady().catchError((Object _) {}));
    return file;
  }

  bool _recovered = false;
  String? _pendingBackup;
  String? _pendingStore;

  List<ChildCard> get cards => List.unmodifiable(_cards);
  ChildCard? card(String id) => _cards.where((c) => c.id == id).firstOrNull;

  /// True when stored cards, or part of them, could not be read.
  bool get recoveredFromCorruption => _recovered;

  /// True while a copy of unreadable data is kept on the phone.
  bool get hasSetAside =>
      _prefs.getKeys().any((k) => k.startsWith('$corruptKey.'));

  String newId() =>
      'child-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '-${_random.nextInt(1 << 32).toRadixString(36)}';

  void _restore() {
    final raw = _prefs.getString(storeKey);
    if (raw == null) return;
    Map<String, Object?> j;
    try {
      j = (jsonDecode(raw) as Map).cast<String, Object?>();
    } catch (_) {
      _recovered = true;
      _pendingBackup = raw;
      _pendingStore = null;
      return;
    }
    final list = j['cards'];
    if (list != null && list is! List) _recovered = true;
    for (final e in list is List ? list : const []) {
      try {
        _cards.add(ChildCard.fromJson((e as Map).cast<String, Object?>()));
      } catch (_) {
        _recovered = true;
      }
    }
    if (_recovered) {
      _pendingBackup = raw;
      _pendingStore = _encode();
    }
  }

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
      // Start-up never fails on storage.  Until the copy exists, every change
      // first tries again to write it.
    }
  }

  Future<void> _ensureBackup() async {
    final raw = _pendingBackup;
    if (raw == null) return;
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
    _pendingBackup = null;
  }

  String _encode() => jsonEncode({
    'version': 1,
    'cards': [for (final c in _cards) c.toJson()],
  });

  /// One change at a time; a refused write puts the cards back as they were
  /// and passes the error on.  [stored] runs once the store holds the change.
  Future<T> _change<T>(T Function() apply, {Future<void> Function()? stored}) =>
      _changes.run(() async {
        await _ensureBackup();
        final before = List.of(_cards);
        _pinned = {
          for (final c in before)
            if (c.photo != null) photoName(c.photo!),
        };
        final T result;
        try {
          result = apply();
          await storeString(_prefs, storeKey, _encode());
        } catch (_) {
          _cards
            ..clear()
            ..addAll(before);
          notifyListeners();
          rethrow;
        } finally {
          _pinned = const {};
        }
        notifyListeners();
        if (stored != null) await stored();
        return result;
      });

  /// Keeps a picked photo for [cardId]; the copy is only used once a card
  /// that names it is saved.  Call [discardPhoto] for one that is not used.
  Future<String> keepPhoto(String sourcePath, String cardId) async {
    _keeping++;
    try {
      return await _photos.keep(sourcePath, cardId);
    } finally {
      _keeping--;
    }
  }

  /// Deletes a kept photo that no saved card uses.
  Future<void> discardPhoto(String name) async {
    if (_photoInUse(photoName(name))) return;
    try {
      await _photos.remove(name);
    } catch (_) {}
  }

  /// Adds or replaces a card.  A photo the card no longer uses is deleted
  /// once the change is stored.
  Future<void> save(ChildCard card) {
    if (card.name.trim().isEmpty || card.parentPhone.trim().isEmpty) {
      throw ArgumentError('name and phone are required');
    }
    String? old;
    return _change(
      () {
        // Read inside the queued change, so overlapping saves each see the
        // photo the one before them stored.
        old = this.card(card.id)?.photo;
        final i = _cards.indexWhere((c) => c.id == card.id);
        if (i < 0) {
          _cards.add(card);
        } else {
          _cards[i] = card;
        }
      },
      stored: () async {
        final previous = old;
        // Not awaited: a slow photo folder never holds up the save.
        if (previous != null && previous != card.photo) {
          unawaited(discardPhoto(previous));
        }
      },
    );
  }

  /// Deletes a card, its photo and its copies in backups (PRV-02).
  Future<void> delete(String id) {
    String? photo;
    return _change(
      () {
        photo = card(id)?.photo;
        _cards.removeWhere((c) => c.id == id);
      },
      stored: () async {
        final p = photo;
        // Not awaited: a slow photo folder never holds up the delete.
        if (p != null) unawaited(discardPhoto(p));
        try {
          await _scrubBackups(id);
        } catch (_) {}
      },
    );
  }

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
      final list = j['cards'];
      if (list is List) {
        j['cards'] = [
          for (final c in list)
            if (!(c is Map && c['id'] == id)) c,
        ];
      }
      final kept = jsonEncode(j);
      if (kept.contains('"id":"$id"')) {
        await removeStored(_prefs, k);
      } else {
        await storeString(_prefs, k, kept);
      }
    }
  }

  /// Erases every copy of unreadable data (PRV-02).
  Future<void> discardSetAside() => _changes.run(() async {
    if (_pendingBackup != null) {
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
    _recovered = false;
    notifyListeners();
  });
}

/// Makes the [ChildCardBook] available below the app root.
class ChildCardScope extends InheritedNotifier<ChildCardBook> {
  const ChildCardScope({
    super.key,
    required ChildCardBook book,
    required super.child,
  }) : super(notifier: book);

  /// Null when the app was built without child cards (some tests).
  static ChildCardBook? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ChildCardScope>()?.notifier;

  static ChildCardBook of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ChildCardScope>();
    assert(scope != null, 'ChildCardScope not found above this widget');
    return scope!.notifier!;
  }
}
