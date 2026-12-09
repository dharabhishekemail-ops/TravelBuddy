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
  bool ok;
  try {
    ok = await prefs.setString(key, value);
  } catch (_) {
    ok = false;
  }
  if (!ok) await _refused(prefs, key);
}

/// Stores [value] under [key]; a refusal is thrown as an error.
Future<void> storeBool(SharedPreferences prefs, String key, bool value) async {
  bool ok;
  try {
    ok = await prefs.setBool(key, value);
  } catch (_) {
    ok = false;
  }
  if (!ok) await _refused(prefs, key);
}

/// Removes [key]; a refusal is thrown as an error.
Future<void> removeStored(SharedPreferences prefs, String key) async {
  bool ok;
  try {
    ok = await prefs.remove(key);
  } catch (_) {
    ok = false;
  }
  if (!ok) await _refused(prefs, key);
}

/// SharedPreferences changes its cache before the phone answers; after a
/// refusal the cache is read back from the phone, so nothing unstored is
/// read as stored.
Future<Never> _refused(SharedPreferences prefs, String key) async {
  try {
    await prefs.reload();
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
