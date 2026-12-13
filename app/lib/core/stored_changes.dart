import 'package:shared_preferences/shared_preferences.dart';

/// The phone refused to store a value (full storage, a failed commit).
class StorageRefused implements Exception {
  StorageRefused(this.key);
  final String key;

  @override
  String toString() => 'StorageRefused($key)';
}

/// Stores [value] under [key]; a refusal, reported by the plugin as `false`
/// or as an error, is thrown as an error, never taken as stored.
Future<void> storeString(
  SharedPreferences prefs,
  String key,
  String value,
) async {
  final before = prefs.get(key);
  bool ok;
  try {
    ok = await prefs.setString(key, value);
  } catch (_) {
    ok = false;
  }
  if (!ok) await _refused(prefs, key, before);
}

/// Stores [value] under [key]; a refusal is thrown as an error.
Future<void> storeBool(SharedPreferences prefs, String key, bool value) async {
  final before = prefs.get(key);
  bool ok;
  try {
    ok = await prefs.setBool(key, value);
  } catch (_) {
    ok = false;
  }
  if (!ok) await _refused(prefs, key, before);
}

/// Removes [key]; a refusal is thrown as an error.
Future<void> removeStored(SharedPreferences prefs, String key) async {
  final before = prefs.get(key);
  bool ok;
  try {
    ok = await prefs.remove(key);
  } catch (_) {
    ok = false;
  }
  if (!ok) await _refused(prefs, key, before);
}

/// SharedPreferences changes its cache before the phone answers.  After a
/// refusal, only that key's cached value is put back to what it was (writing
/// back a value the phone already holds changes nothing there), so nothing
/// unstored is read as stored and other keys, including writes still in
/// flight, are left alone.
Future<Never> _refused(
  SharedPreferences prefs,
  String key,
  Object? before,
) async {
  try {
    switch (before) {
      case null:
        await prefs.remove(key);
      case final String v:
        await prefs.setString(key, v);
      case final bool v:
        await prefs.setBool(key, v);
      case final int v:
        await prefs.setInt(key, v);
      case final double v:
        await prefs.setDouble(key, v);
      case final List<String> v:
        await prefs.setStringList(key, v);
    }
  } catch (_) {}
  throw StorageRefused(key);
}

/// Runs changes one after another, so the state a change starts from, and the
/// state it puts back if the phone refuses it, is never another change's
/// half-finished work.
class ChangeQueue {
  Future<void> _tail = Future<void>.value();

  Future<T> run<T>(Future<T> Function() change) {
    final result = _tail.then((_) => change());
    _tail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}
