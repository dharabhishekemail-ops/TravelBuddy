import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/core/stored_changes.dart';

/// Refuses every write and remove after [armed] is set: by returning false,
/// or by throwing when [throws] is set.
class RefusingStore extends InMemorySharedPreferencesStore {
  RefusingStore(super.data) : super.withData();
  bool armed = false;
  bool throws = false;

  Future<bool> _answer(Future<bool> Function() ok) {
    if (!armed) return ok();
    return throws ? Future.error(StateError('full')) : Future.value(false);
  }

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      _answer(() => super.setValue(valueType, key, value));

  @override
  Future<bool> remove(String key) => _answer(() => super.remove(key));
}

Future<(SharedPreferences, RefusingStore)> setup(
  Map<String, Object> values,
) async {
  SharedPreferences.setMockInitialValues(values);
  final store = RefusingStore({
    for (final e in values.entries) 'flutter.${e.key}': e.value,
  });
  SharedPreferencesStorePlatform.instance = store;
  final prefs = await SharedPreferences.getInstance();
  store.armed = true;
  return (prefs, store);
}

void main() {
  final refused = throwsA(isA<StorageRefused>());

  test(
    'a refused string write puts back each kind of previous value',
    () async {
      final (prefs, _) = await setup({
        's': 'old',
        'b': true,
        'i': 3,
        'd': 1.5,
        'l': <String>['a'],
      });
      for (final k in ['s', 'b', 'i', 'd', 'l', 'missing']) {
        final before = prefs.get(k);
        await expectLater(storeString(prefs, k, 'new'), refused);
        expect(prefs.get(k), before, reason: k);
      }
    },
  );

  test(
    'a refused bool write and a refused remove put the value back',
    () async {
      final (prefs, _) = await setup({'b': false, 's': 'keep'});
      await expectLater(storeBool(prefs, 'b', true), refused);
      expect(prefs.getBool('b'), isFalse);
      await expectLater(removeStored(prefs, 's'), refused);
      expect(prefs.getString('s'), 'keep');
    },
  );

  test('a write that throws counts as refused', () async {
    final (prefs, store) = await setup({'s': 'old'});
    store.throws = true;
    await expectLater(storeString(prefs, 's', 'new'), refused);
    await expectLater(storeBool(prefs, 'b', true), refused);
    await expectLater(removeStored(prefs, 's'), refused);
    expect(prefs.getString('s'), 'old');
    expect(StorageRefused('s').toString(), 'StorageRefused(s)');
  });

  test('accepted writes are stored', () async {
    final (prefs, store) = await setup({});
    store.armed = false;
    await storeString(prefs, 's', 'v');
    await storeBool(prefs, 'b', true);
    await removeStored(prefs, 's');
    final all = await store.getAll();
    expect(all['flutter.b'], true);
    expect(all.containsKey('flutter.s'), isFalse);
  });

  test('the queue runs changes in order and survives a failed one', () async {
    final q = ChangeQueue();
    final order = <int>[];
    final a = q.run(() async {
      await Future<void>.delayed(const Duration(milliseconds: 5));
      order.add(1);
      throw StateError('x');
    });
    final b = q.run(() async => order.add(2));
    await expectLater(a, throwsStateError);
    await b;
    expect(order, [1, 2]);
  });
}
