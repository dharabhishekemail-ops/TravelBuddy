/// Regression tests for the ninth independent review of WP-22 (issue #19).
/// The adapter finding (Z5) is tested over the real plugin channel in
/// test/notifications/local_notifications_platform_test.dart.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/stored_changes.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

/// A phone whose storage refuses every write from now on.  Reads come from
/// the values already loaded.
class FailingStore extends InMemorySharedPreferencesStore {
  FailingStore(super.data) : super.withData();

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      Future.error(StateError('storage full'));

  @override
  Future<bool> remove(String key) => Future.error(StateError('storage full'));
}

/// From here on, every write fails; undone after the test.
Future<void> failWrites() async {
  await SharedPreferences.getInstance();
  final store = SharedPreferencesStorePlatform.instance;
  SharedPreferencesStorePlatform.instance = FailingStore(
    Map.of(await store.getAll()),
  );
  addTearDown(() => SharedPreferencesStorePlatform.instance = store);
}

MedicationPlan draft(MedicationBook book, {String label = 'Metformin'}) =>
    MedicationPlan(
      id: book.newId(),
      label: label,
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );

Future<void> show(WidgetTester tester, MedicationBook med, Widget home) async {
  phoneSurface(tester);
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await freshSettings(),
      book: await currentBook(),
      medication: med,
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test('Z1 a trip whose traveler could not be read keeps the others and can be saved', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: jsonEncode({
        'travelers': [
          {'id': 'me', 'isSelf': true},
          {'id': 'broken', 'isSelf': 'yes'},
        ],
        'trips': [
          {
            'id': 't',
            'title': 'Kyoto',
            'destination': 'JP',
            'travelerIds': ['me', 'broken'],
          },
        ],
      }),
    });
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    expect(book.trips.single.travelerIds, ['me']);
    final saved = await book.updateTrip(
      book.trips.single.copyWith(title: 'Kyoto and Nara'),
    );
    expect(saved.title, 'Kyoto and Nara');
  });

  test('Z2 a trip with a bad traveler id is set aside at start, not on a later save', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: jsonEncode({
        'trips': [
          {
            'id': 'bad',
            'title': 'Osaka',
            'destination': 'JP',
            'travelerIds': ['me', 5],
          },
          {'id': 'good', 'title': 'Kyoto', 'destination': 'JP'},
        ],
      }),
    });
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    expect(book.trips.map((t) => t.id), ['good']);
    await book.createTrip(title: 'Nara', destination: 'JP');
    expect(book.trips, hasLength(2));
  });

  test(
    'Z3 a delete the phone cannot store deletes nothing, here or in backups',
    () async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform();
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 3, 1));
      final occ = '${p.id}@UTC@2027-03-01@08:00';
      await med.record(
        DoseRecord(occ, DoseAction.taken, DateTime.utc(2027, 3, 1, 8)),
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        '${MedicationBook.corruptKey}.x',
        jsonEncode({
          'plans': [p.toJson()],
        }),
      );
      await failWrites();
      await expectLater(med.deletePlan(p.id), throwsA(isA<StorageRefused>()));
      expect(med.plan(p.id), isNotNull);
      expect(med.log.records.map((r) => r.occurrenceId), [occ]);
      expect(prefs.getString('${MedicationBook.corruptKey}.x'), contains(p.id));
    },
  );

  test(
    'Z3 a dose record or names switch the phone cannot store is undone',
    () async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = draft(med);
      await med.savePlan(p);
      await failWrites();
      final occ = '${p.id}@UTC@2027-03-01@08:00';
      await expectLater(
        med.record(
          DoseRecord(occ, DoseAction.taken, DateTime.utc(2027, 3, 1, 8)),
        ),
        throwsA(isA<StorageRefused>()),
      );
      expect(med.log.records, isEmpty);
      await expectLater(med.setShowNames(true), throwsA(isA<StorageRefused>()));
      expect(med.showNamesInNotifications, isFalse);
    },
  );

  testWidgets('Z3 tapping Taken when the phone cannot store it says so', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 3, 1));
    final now = DateTime.utc(2027, 3, 1, 8, 5);
    await show(tester, med, MedicationListScreen(clock: () => now));
    await failWrites();
    final occ = '${p.id}@UTC@2027-03-01@08:00';
    await scrollAndTap(tester, Key('dose-taken-$occ'));
    await tester.pumpAndSettle();
    expect(find.text('Could not save. Please try again.'), findsOneWidget);
    expect(med.log.records, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Z4 Snooze is offered only where a snooze rings again', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final med = await currentMedication();
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 3, 1));
    final occ = '${p.id}@UTC@2027-03-01@08:00';
    final now = DateTime.utc(2027, 3, 1, 8, 5);
    expect(med.canRemindAgain(occ), isTrue);
    // Edited and saved without confirming: a draft reminds nothing.
    await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin 500'));
    expect(med.canRemindAgain(occ), isFalse);
    await show(tester, med, MedicationListScreen(clock: () => now));
    expect(
      find.byKey(Key('dose-taken-$occ'), skipOffstage: false),
      findsOneWidget,
    );
    expect(
      find.byKey(Key('dose-snooze-$occ'), skipOffstage: false),
      findsNothing,
    );
  });

  test('Z6 a recovery the phone cannot store leaves the store as it was and starts', () async {
    const raw = '{"plans":[{"id":"x"';
    SharedPreferences.setMockInitialValues({MedicationBook.storeKey: raw});
    await failWrites();
    final med = await currentMedication();
    expect(med.recoveredFromCorruption, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(MedicationBook.storeKey), raw);
  });

  test('Z6 a trip recovery the phone cannot store still starts', () async {
    const raw = '{"trips":[';
    SharedPreferences.setMockInitialValues({TripBook.storeKey: raw});
    await failWrites();
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(TripBook.storeKey), raw);
  });
}
