/// NFR-05: a faulty release rolled back loses no data.  The older app reads
/// what the newer one stored; its own saves keep every field it does not
/// know, under its own, and Delete everything leaves none of them behind.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';

import '../helpers.dart';

class NoPhotos implements PhotoStore {
  @override
  Future<void> init() async {}
  @override
  String? fileFor(String name) => null;
  @override
  Future<String> keep(String sourcePath, String recordId) async =>
      '$recordId.jpg';
  @override
  Future<void> remove(String name) async {}
  @override
  Future<void> sweep(bool Function(String) inUse, DateTime before) async {}
}

/// What a newer release would have written: extra fields on each record
/// and at the top of the store.
Future<void> newerRelease(String key, String list) async {
  final prefs = await SharedPreferences.getInstance();
  final j = jsonDecode(prefs.getString(key)!) as Map<String, dynamic>;
  j['version'] = 2;
  j['offlineMaps'] = {'kyoto': 'tiles-3'};
  for (final r in j[list] as List) {
    (r as Map)['seatMap'] = {'car': 7, 'seat': '12A'};
    r['title'] = r['title'];
  }
  await prefs.setString(key, jsonEncode(j));
}

Map<String, dynamic> stored(SharedPreferences prefs, String key) =>
    jsonDecode(prefs.getString(key)!) as Map<String, dynamic>;

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test('trips and travelers keep a newer release\'s fields through an edit '
      'and a new trip; this release\'s own fields win', () async {
    await freshSettings();
    final prefs = await SharedPreferences.getInstance();
    var book = await currentBook();
    await book.createTrip(title: 'Rome', destination: 'IT');
    await newerRelease(TripBook.storeKey, 'trips');

    // Rolled back: the older app starts, nothing is set aside.
    book = await currentBook();
    expect(book.recoveredFromCorruption, isFalse);
    expect(book.trips.single.title, 'Rome');
    await book.updateTrip(book.trips.single.copyWith(title: 'Roma'));
    await book.createTrip(title: 'Kyoto', destination: 'JP');

    final j = stored(prefs, TripBook.storeKey);
    expect(j['offlineMaps'], {'kyoto': 'tiles-3'});
    expect(j['version'], 1, reason: 'what this release writes');
    final trips = (j['trips'] as List).cast<Map<String, dynamic>>();
    final roma = trips.firstWhere((t) => t['title'] == 'Roma');
    expect(roma['seatMap'], {'car': 7, 'seat': '12A'});
    expect(
      trips.firstWhere((t) => t['title'] == 'Kyoto').containsKey('seatMap'),
      isFalse,
    );

    // Delete everything: nothing of the newer release stays.
    await book.eraseAll();
    await book.createTrip(title: 'Lisbon', destination: 'PT');
    expect(
      stored(prefs, TripBook.storeKey).containsKey('offlineMaps'),
      isFalse,
    );
  });

  test('wallet items keep a newer release\'s fields; erased with the '
      'rest', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    var wallet = await WalletBook.load(photos: NoPhotos());
    await wallet.save(
      const WalletItem(
        id: 'w1',
        kind: WalletKind.ticket,
        title: 'Shinkansen Nozomi 21',
      ),
    );
    await newerRelease(WalletBook.storeKey, 'items');
    wallet = await WalletBook.load(photos: NoPhotos());
    expect(wallet.items.single.title, 'Shinkansen Nozomi 21');
    await wallet.save(
      const WalletItem(
        id: 'w1',
        kind: WalletKind.ticket,
        title: 'Shinkansen Nozomi 21',
        used: true,
      ),
    );
    final j = stored(prefs, WalletBook.storeKey);
    expect(j['offlineMaps'], isNotNull);
    final item = (j['items'] as List).single as Map;
    expect(item['seatMap'], {'car': 7, 'seat': '12A'});
    expect(item['used'], isTrue);
    await wallet.eraseAll();
    expect(
      stored(prefs, WalletBook.storeKey).containsKey('offlineMaps'),
      isFalse,
    );
  });

  test('medicines keep a newer release\'s fields through a change', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    var med = await currentMedication();
    await med.savePlan(
      MedicationPlan(
        id: 'm1',
        label: 'Metformin 500 mg',
        instructions: 'One tablet with breakfast.',
        original: DoseSchedule(
          zone: 'Asia/Kolkata',
          times: [LocalTime.parse('08:00')],
        ),
        startDate: const CalendarDate(2027, 1, 1),
      ),
    );
    final prefsJson = stored(prefs, MedicationBook.storeKey);
    (prefsJson['plans'] as List).cast<Map<String, dynamic>>().single['refill'] =
        {'left': 20};
    prefsJson['pharmacy'] = 'Apollo';
    await prefs.setString(MedicationBook.storeKey, jsonEncode(prefsJson));

    med = await currentMedication();
    expect(med.plans.single.label, 'Metformin 500 mg');
    await med.setShowNames(true);
    final j = stored(prefs, MedicationBook.storeKey);
    expect(j['pharmacy'], 'Apollo');
    expect(((j['plans'] as List).single as Map)['refill'], {'left': 20});
    await med.eraseAll();
    expect(
      stored(prefs, MedicationBook.storeKey).containsKey('pharmacy'),
      isFalse,
    );
  });
}
