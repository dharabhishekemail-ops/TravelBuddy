/// Regression tests for the tenth independent review of WP-22 (issue #19).
/// Adapter findings (A1, A7, A8) are also tested over the real plugin channel
/// in test/notifications/local_notifications_platform_test.dart.
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

/// A phone store that refuses the next [refusals] writes, either by
/// returning false (what SharedPreferences reports) or by throwing.
class FlakyStore extends InMemorySharedPreferencesStore {
  FlakyStore(super.data, {this.refusals = 0, this.byFalse = true})
    : super.withData();

  int refusals;
  final bool byFalse;

  Future<bool> _refuse() {
    refusals--;
    return byFalse ? Future.value(false) : Future.error(StateError('full'));
  }

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      refusals > 0 ? _refuse() : super.setValue(valueType, key, value);

  @override
  Future<bool> remove(String key) =>
      refusals > 0 ? _refuse() : super.remove(key);
}

/// Loads [values] like the phone would, then puts [store] behind the cache.
Future<FlakyStore> install(
  Map<String, Object> values, {
  int refusals = 0,
  bool byFalse = true,
}) async {
  SharedPreferences.setMockInitialValues(values);
  final store = FlakyStore(
    {for (final e in values.entries) 'flutter.${e.key}': e.value},
    refusals: refusals,
    byFalse: byFalse,
  );
  SharedPreferencesStorePlatform.instance = store;
  return store;
}

MedicationPlan draft(MedicationBook book, {String label = 'Metformin'}) =>
    MedicationPlan(
      id: book.newId(),
      label: label,
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test(
    'A2 a write the phone answers with "false" is undone, not kept',
    () async {
      final store = await install({});
      final med = await currentMedication();
      final p = draft(med);
      await med.savePlan(p);
      store.refusals = 1;
      final occ = '${p.id}@UTC@2027-03-01@08:00';
      await expectLater(
        med.record(
          DoseRecord(occ, DoseAction.taken, DateTime.utc(2027, 3, 1, 8)),
        ),
        throwsA(anything),
      );
      expect(med.log.records, isEmpty);
      store.refusals = 1;
      await expectLater(med.deletePlan(p.id), throwsA(anything));
      expect(med.plan(p.id), isNotNull);
    },
  );

  test('A3 when the copy of unreadable data cannot be written, no save overwrites it', () async {
    const raw =
        '{"plans":[{"id":"bad","label":"X","original":{"zone":"Mars/Base","times":["08:00"]},"startDate":"2026-01-01"}]}';
    // The backup write at start is refused.
    final store = await install({MedicationBook.storeKey: raw}, refusals: 1);
    final med = await currentMedication();
    expect(med.recoveredFromCorruption, isTrue);
    expect((await store.getAll())['flutter.${MedicationBook.storeKey}'], raw);
    // Still refused: the change fails and the store keeps the original.
    store.refusals = 1;
    await expectLater(med.setShowNames(true), throwsA(anything));
    expect((await store.getAll())['flutter.${MedicationBook.storeKey}'], raw);
    // Storage works again: the copy is written first, then the change.
    await med.setShowNames(true);
    final all = await store.getAll();
    expect(
      all.entries.where(
        (e) =>
            e.key.startsWith('flutter.${MedicationBook.corruptKey}.') &&
            e.value == raw,
      ),
      hasLength(1),
    );
    expect(all['flutter.${MedicationBook.storeKey}'], isNot(raw));
  });

  test(
    'A4 a failed change never takes a later stored change with it',
    () async {
      final store = await install({});
      final med = await currentMedication();
      final p = draft(med);
      await med.savePlan(p);
      final a = '${p.id}@UTC@2027-03-01@08:00';
      final b = '${p.id}@UTC@2027-03-02@08:00';
      store.refusals = 1;
      // Both taps at once: A is refused, B is stored.
      final first = med.record(
        DoseRecord(a, DoseAction.taken, DateTime.utc(2027, 3, 1, 8)),
      );
      final second = med.record(
        DoseRecord(b, DoseAction.taken, DateTime.utc(2027, 3, 2, 8)),
      );
      await expectLater(first, throwsA(anything));
      expect(await second, isTrue);
      expect(med.log.records.map((r) => r.occurrenceId), [b]);
      final stored = jsonDecode(
        (await store.getAll())['flutter.${MedicationBook.storeKey}']! as String,
      );
      expect([for (final r in stored['log'] as List) r['occurrence']], [b]);
    },
  );

  testWidgets('A5 Snooze is not offered when the phone delivers no reminders', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform(allowed: ReminderDelivery.off);
    final med = await currentMedication(fake);
    final now = DateTime.utc(2027, 3, 1, 8, 5);
    await med.setTexts(
      const ReminderTexts(
        genericTitle: 'Routine reminder',
        genericBody: 'It is time for your routine.',
        namedTitle: _named,
        channelName: 'Medicine reminders',
      ),
      clock: () => now,
    );
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 3, 1));
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await freshSettings(),
        book: await currentBook(),
        medication: med,
        home: MedicationListScreen(clock: () => now),
      ),
    );
    await tester.pumpAndSettle();
    final occ = '${p.id}@UTC@2027-03-01@08:00';
    expect(
      find.byKey(Key('dose-taken-$occ'), skipOffstage: false),
      findsOneWidget,
    );
    expect(
      find.byKey(Key('dose-snooze-$occ'), skipOffstage: false),
      findsNothing,
    );
  });

  test('A6 a trip delete the phone cannot store deletes nothing, here or in backups', () async {
    final store = await install({
      '${TripBook.corruptKey}.x': '{"trips":[{"id":"t"',
    });
    final book = await TripBook.load();
    final t = await book.createTrip(title: 'Kyoto', destination: 'JP');
    store.refusals = 1;
    await expectLater(book.deleteTrip(t.id), throwsA(anything));
    expect(book.trip(t.id), isNotNull);
    expect(book.active?.id, t.id);
    expect(
      (await store.getAll())['flutter.${TripBook.corruptKey}.x'],
      '{"trips":[{"id":"t"',
    );
  });

  testWidgets('A9 a set-aside copy the phone refuses to delete is reported', (
    tester,
  ) async {
    final store = await install({
      'welcome.seen': true,
      '${TripBook.corruptKey}.x': '{"trips":[',
    });
    final trips = await TripBook.load();
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: trips,
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    store.refusals = 1;
    await tester.tap(find.byKey(const Key('trip-discard-set-aside')));
    await tester.pumpAndSettle();
    expect(find.text('Could not save. Please try again.'), findsOneWidget);
    expect(find.byKey(const Key('trip-recovered')), findsOneWidget);
  });

  group('A8 iOS without a permission answer', () {
    const channel = MethodChannel('dexterous.com/flutter/local_notifications');
    final calls = <MethodCall>[];
    setUp(() {
      calls.clear();
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      IOSFlutterLocalNotificationsPlugin.registerWith();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            switch (call.method) {
              case 'initialize':
                return true;
              case 'checkPermissions':
                return null;
              case 'pendingNotificationRequests':
                return [
                  {
                    'id': 5,
                    'title': 't',
                    'body': 'b',
                    'payload': '${medicinePayloadPrefix}p@5',
                  },
                ];
              default:
                return null;
            }
          });
    });
    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    test('pending reminders are left as they are', () async {
      final r = ScheduledReminder(
        id: 5,
        key: 'p@5',
        atUtc: DateTime.now().toUtc().add(const Duration(hours: 1)),
        title: 't',
        body: 'b',
      );
      final done = await LocalNotificationsPlatform().replaceMedicineReminders([
        r,
      ], channelName: 'Medicine reminders');
      expect(done.map((x) => x.id), [5]);
      expect(calls.where((c) => c.method == 'cancel'), isEmpty);
      expect(calls.where((c) => c.method == 'zonedSchedule'), isEmpty);
    });
  });
}

String _named(String label) => 'Time for $label';
