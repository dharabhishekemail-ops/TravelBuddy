import 'dart:async';

import 'future_fields.dart';

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'stored_changes.dart';

/// Where kept photos are stored.  The app uses [FilePhotoStore]; tests use an
/// in-memory stand-in.  A record stores only the photo's file name: iOS can
/// move the app's folder on an update, so a full path would point nowhere.
abstract class PhotoStore {
  /// Finds the folder; until it is known, [fileFor] answers null.
  Future<void> init();

  /// Copies the picked photo at [sourcePath] into the app's own files and
  /// returns the kept copy's file name.
  Future<String> keep(String sourcePath, String recordId);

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

/// The last part of a path, which is what a record stores.
String photoName(String pathOrName) => pathOrName.split('/').last;

class FilePhotoStore implements PhotoStore {
  FilePhotoStore({
    Future<Directory> Function()? root,
    this.folder = 'child_cards',
  }) : _root = root ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _root;

  /// The folder under the app's support directory: one per kind of record.
  final String folder;
  String? _dir;

  Future<Directory> _folder() async {
    final dir = Directory('${(await _root()).path}/$folder');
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
  Future<String> keep(String sourcePath, String recordId) async {
    final dir = await _folder();
    await dir.create(recursive: true);
    final stamp = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
    final name = '$recordId-$stamp.jpg';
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

/// Records with an optional photo, kept on this phone (child cards, wallet
/// items): one change at a time, a refused write undone, unreadable data set
/// aside and recoverable, deleted records scrubbed from those copies, and
/// photos no record uses deleted (PRV-02).  Moved unchanged from the child
/// card book on 27-Dec-2026 so the wallet shares the proven machinery.
abstract class PhotoRecordBook<T> extends ChangeNotifier {
  PhotoRecordBook(
    SharedPreferences prefs,
    PhotoStore photos, {
    required this._storeKey,
    required this._listKey,
    required this._idPrefix,
  }) : _prefs = prefs,
       _photos = photos {
    _restore();
  }

  /// Reads one stored record; throws for a bad one, which is set aside.
  T decode(Map<String, Object?> json);
  Map<String, Object?> encode(T record);
  String idOf(T record);

  /// The file names of the record's photos (none, one, or several: a ride
  /// keeps the car and the driver's ID card).
  List<String> photosOf(T record);

  /// Throws [ArgumentError] for a record that may not be saved.
  void check(T record) {}

  /// Finishes loading: keeps a copy of unreadable data and starts finding
  /// the photo folder.  Called once by the subclass's `load`.
  Future<void> start() async {
    await _persistRecovery();
    _started = DateTime.now();
    // In the background, so a slow or unanswered file lookup never holds up
    // the app's start.
    unawaited(photosReady().catchError((Object _) {}));
  }

  Future<void>? _ready;
  DateTime? _started;

  /// Completes once the photo folder is known: records then show their
  /// photos, and photos no record uses are deleted (PRV-02; a photo of a
  /// record in a change not yet stored counts as in use).  A lookup that
  /// failed is tried again on the next call, so one slow or failed start
  /// never hides the photos, or skips the clean-up, for the whole session.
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

  final String _storeKey;

  /// The JSON list that holds the records ('cards', 'items').
  final String _listKey;

  /// Starts every new id ('child', 'wallet').
  final String _idPrefix;

  String get _corruptKey => '$_storeKey.corrupt';

  final SharedPreferences _prefs;
  final PhotoStore _photos;
  final Random _random = Random.secure();
  final List<T> _records = [];
  final ChangeQueue _changes = ChangeQueue();

  /// Photos of the records as they were when the current change began: until
  /// it is stored (or undone) they stay in use.
  Set<String> _pinned = const {};

  /// Photos being copied in: their copies may still carry the picked
  /// photo's old date, so the clean-up leaves every photo alone meanwhile.
  int _keeping = 0;

  bool _photoInUse(String name) =>
      _pinned.contains(name) ||
      _records.any((r) => photosOf(r).any((p) => photoName(p) == name));

  /// The full path to show a photo, or null.  Null for a photo also while
  /// the folder is not known yet: the lookup is (re)started and the book
  /// notifies once it is known.
  String? photoFile(String? name) {
    if (name == null) return null;
    final file = _photos.fileFor(name);
    if (file == null) unawaited(photosReady().catchError((Object _) {}));
    return file;
  }

  bool _recovered = false;
  String? _pendingBackup;
  String? _pendingStore;

  List<T> get records => List.unmodifiable(_records);
  T? record(String id) => _records.where((r) => idOf(r) == id).firstOrNull;

  /// True when stored records, or part of them, could not be read.
  bool get recoveredFromCorruption => _recovered;

  /// True while a copy of unreadable data is kept on the phone.
  bool get hasSetAside =>
      _prefs.getKeys().any((k) => k.startsWith('$_corruptKey.'));

  String newId() =>
      '$_idPrefix-${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}'
      '-${_random.nextInt(1 << 32).toRadixString(36)}';

  void _restore() {
    final raw = _prefs.getString(_storeKey);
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
    _future.keepTop(j, {'version', _listKey});
    final list = j[_listKey];
    if (list != null && list is! List) _recovered = true;
    for (final e in list is List ? list : const []) {
      try {
        final m = (e as Map).cast<String, Object?>();
        final r = decode(m);
        _records.add(r);
        _future.keep(idOf(r), m, encode(r));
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
        await removeStored(_prefs, _storeKey);
      } else {
        await storeString(_prefs, _storeKey, store);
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
      (k) => k.startsWith('$_corruptKey.') && _prefs.getString(k) == raw,
    );
    if (!exists) {
      await storeString(
        _prefs,
        '$_corruptKey.${DateTime.now().toUtc().toIso8601String()}',
        raw,
      );
    }
    _pendingBackup = null;
  }

  String _encode() => jsonEncode(
    _future.top({
      'version': 1,
      _listKey: [for (final r in _records) _future.onto(idOf(r), encode(r))],
    }),
  );

  /// What a newer release stored that this one does not know (NFR-05).
  final FutureFields _future = FutureFields();

  /// One change at a time; a refused write puts the records back as they
  /// were and passes the error on.  [stored] runs once the store holds the
  /// change.
  Future<R> _change<R>(R Function() apply, {Future<void> Function()? stored}) =>
      _changes.run(() async {
        await _ensureBackup();
        final before = List.of(_records);
        _pinned = {
          for (final r in before)
            for (final p in photosOf(r)) photoName(p),
        };
        final R result;
        try {
          result = apply();
          await storeString(_prefs, _storeKey, _encode());
        } catch (_) {
          _records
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

  /// Keeps a picked photo for [recordId]; the copy is only used once a record
  /// that names it is saved.  Call [discardPhoto] for one that is not used.
  Future<String> keepPhoto(String sourcePath, String recordId) async {
    _keeping++;
    try {
      return await _photos.keep(sourcePath, recordId);
    } finally {
      _keeping--;
    }
  }

  /// Deletes a kept photo that no saved record uses.
  Future<void> discardPhoto(String name) async {
    if (_photoInUse(photoName(name))) return;
    try {
      await _photos.remove(name);
    } catch (_) {}
  }

  /// Adds or replaces a record.  A photo the record no longer uses is
  /// deleted once the change is stored.
  Future<void> save(T record) {
    check(record);
    final id = idOf(record);
    var old = const <String>[];
    return _change(
      () {
        // Read inside the queued change, so overlapping saves each see the
        // photos the one before them stored.
        final was = this.record(id);
        old = was == null ? const [] : photosOf(was);
        final i = _records.indexWhere((r) => idOf(r) == id);
        if (i < 0) {
          _records.add(record);
        } else {
          _records[i] = record;
        }
      },
      stored: () async {
        final now = photosOf(record);
        // Not awaited: a slow photo folder never holds up the save.
        for (final previous in old) {
          if (!now.contains(previous)) unawaited(discardPhoto(previous));
        }
      },
    );
  }

  /// Deletes a record, its photo and its copies in backups (PRV-02).
  Future<void> delete(String id) {
    var photos = const <String>[];
    return _change(
      () {
        final was = record(id);
        photos = was == null ? const [] : photosOf(was);
        _records.removeWhere((r) => idOf(r) == id);
      },
      stored: () async {
        // Not awaited: a slow photo folder never holds up the delete.
        for (final p in photos) {
          unawaited(discardPhoto(p));
        }
        try {
          await _scrubBackups(id);
        } catch (_) {}
      },
    );
  }

  Future<void> _scrubBackups(String id) async {
    for (final k in _prefs.getKeys().toList()) {
      if (!k.startsWith('$_corruptKey.')) continue;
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
      final list = j[_listKey];
      if (list is List) {
        j[_listKey] = [
          for (final r in list)
            if (!(r is Map && r['id'] == id)) r,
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

  /// Deletes every record, its photo and its backup copies, then every copy
  /// of unreadable data (PRV-02: delete everything).
  Future<void> eraseAll() async {
    _future.clear();
    for (final id in [for (final r in _records) idOf(r)]) {
      await delete(id);
    }
    await discardSetAside();
  }

  /// Erases every copy of unreadable data (PRV-02).
  Future<void> discardSetAside() => _changes.run(() async {
    if (_pendingBackup != null) {
      await storeString(_prefs, _storeKey, _encode());
      _pendingBackup = null;
    }
    Object? failure;
    for (final k in _prefs.getKeys().toList()) {
      if (!k.startsWith('$_corruptKey.')) continue;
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
