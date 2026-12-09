/// Regression tests for the eleventh independent review of WP-22 (issue #19).
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/stored_changes.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/trips/trip_editor.dart';
import 'package:travelbuddy/widgets/run_safely.dart';

import '../helpers.dart';

class FlakyStore extends InMemorySharedPreferencesStore {
  FlakyStore(super.data) : super.withData();
  int refusals = 0;

  @override
  Future<bool> setValue(String valueType, String key, Object value) {
    if (refusals > 0) {
      refusals--;
      return Future.value(false);
    }
    return super.setValue(valueType, key, value);
  }

  @override
  Future<bool> remove(String key) {
    if (refusals > 0) {
      refusals--;
      return Future.value(false);
    }
    return super.remove(key);
  }
}

Future<FlakyStore> install(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  final store = FlakyStore({
    for (final e in values.entries) 'flutter.${e.key}': e.value,
  });
  SharedPreferencesStorePlatform.instance = store;
  return store;
}

class GatedPlatform extends FakeReminderPlatform {
  final gate = Completer<void>();

  @override
  Future<ReminderDelivery> delivery({
    bool ask = false,
    bool askExact = false,
  }) async {
    if (ask) await gate.future;
    return super.delivery(ask: ask, askExact: askExact);
  }
}

/// Notifications allowed, but nothing is pending any more: the last
/// notification of the course has fired.
class NothingPending extends FakeReminderPlatform {
  @override
  Future<List<ScheduledReminder>> replaceMedicineReminders(
    List<ScheduledReminder> reminders, {
    required String channelName,
    bool Function(String key, bool named)? clearDelivered,
  }) async {
    await super.replaceMedicineReminders(
      reminders,
      channelName: channelName,
      clearDelivered: clearDelivered,
    );
    return scheduled = const [];
  }
}

const texts = ReminderTexts(
  genericTitle: 'Routine reminder',
  genericBody: 'It is time for your routine.',
  namedTitle: _named,
  channelName: 'Medicine reminders',
);
String _named(String label) => 'Time for $label';

MedicationPlan draft(MedicationBook book, {CalendarDate? end}) =>
    MedicationPlan(
      id: book.newId(),
      label: 'Metformin',
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
      endDate: end,
    );

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  testWidgets('B1 a trip save the phone refuses says so and keeps the editor', (
    tester,
  ) async {
    final store = await install({'welcome.seen': true});
    final trips = await TripBook.load();
    final t = await trips.createTrip(title: 'Kyoto', destination: 'JP');
    phoneSurface(tester);
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: await currentSettings(),
        book: trips,
        medication: await currentMedication(),
        home: TripEditorScreen(tripId: t.id),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('trip-place')), 'Nara');
    store.refusals = 1;
    await scrollAndTap(tester, const Key('trip-save'));
    await tester.pumpAndSettle();
    expect(find.text('Could not save. Please try again.'), findsOneWidget);
    expect(find.byType(TripEditorScreen), findsOneWidget);
    expect(trips.trip(t.id)!.place, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'B2 the last dose of a course keeps Snooze after its notification fired',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication(NothingPending());
      final now = DateTime.utc(2027, 3, 1, 8, 5);
      await med.setTexts(texts, clock: () => now);
      final p = draft(med, end: const CalendarDate(2027, 3, 1));
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 3, 1));
      expect(med.hasPhoneReminders(p.id), isFalse, reason: 'nothing pending');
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
        find.byKey(Key('dose-snooze-$occ'), skipOffstage: false),
        findsOneWidget,
      );
    },
  );

  test(
    'B4 deleting the set-aside data also replaces an unwritten original',
    () async {
      const raw = '{"plans":[{"id":"x"';
      final store = await install({MedicationBook.storeKey: raw});
      store.refusals = 1; // the copy at start is refused
      final med = await currentMedication();
      expect((await store.getAll())['flutter.${MedicationBook.storeKey}'], raw);
      await med.discardSetAside();
      final all = await store.getAll();
      expect(all['flutter.${MedicationBook.storeKey}'], isNot(raw));
      expect(
        all.keys.where((k) => k.contains(MedicationBook.corruptKey)),
        isEmpty,
      );
      expect(med.hasSetAside, isFalse);
    },
  );

  test('B5 confirming after an edit made meanwhile keeps the edit', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = GatedPlatform();
    final med = await currentMedication(fake);
    final p = draft(med);
    await med.savePlan(p);
    final confirming = med.confirm(p.id, DateTime.utc(2027, 3, 1));
    await med.savePlan(med.plan(p.id)!.edited(label: 'Metformin 500'));
    fake.gate.complete();
    await confirming;
    expect(med.plan(p.id)!.label, 'Metformin 500');
    expect(med.plan(p.id)!.isConfirmed, isTrue);
  });

  test('B5 a plan deleted while confirming is not brought back', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = GatedPlatform();
    final med = await currentMedication(fake);
    final p = draft(med);
    await med.savePlan(p);
    final confirming = med.confirm(p.id, DateTime.utc(2027, 3, 1));
    await med.deletePlan(p.id);
    fake.gate.complete();
    await expectLater(confirming, throwsArgumentError);
    expect(med.plan(p.id), isNull);
  });

  test(
    'B6 a refused "welcome seen" or "exact asked" write is harmless',
    () async {
      final store = await install({});
      final trips = await TripBook.load();
      store.refusals = 1;
      await trips.markWelcomeSeen();
      final med = await currentMedication();
      store.refusals = 1;
      await med.askForDelivery();
      expect(med.delivery, ReminderDelivery.onTime);
    },
  );

  testWidgets('B7 only a storage refusal is reported as "could not save"', (
    tester,
  ) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      localized(
        Scaffold(
          body: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    await runSafely(ctx, () async => throw StorageRefused('k'));
    await tester.pump();
    expect(find.text('Could not save. Please try again.'), findsOneWidget);
    await expectLater(
      runSafely(ctx, () async => throw ArgumentError('defect')),
      throwsArgumentError,
    );
  });

  group('B3 iOS without a permission answer', () {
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
                  {
                    'id': 6,
                    'title': 't',
                    'body': 'b',
                    'payload': '${medicinePayloadPrefix}deleted@6',
                  },
                ];
              case 'getActiveNotifications':
                return [
                  {
                    'id': 7,
                    'title': 'Time for Warfarin',
                    'body': 'b',
                    'payload': '${medicinePayloadPrefix}p@7;named',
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

    test('a wanted reminder is kept; a deleted plan\'s is cancelled; named ones cleared', () async {
      final r = ScheduledReminder(
        id: 5,
        key: 'p@5',
        atUtc: DateTime.now().toUtc().add(const Duration(hours: 1)),
        title: 't',
        body: 'b',
      );
      final done = await LocalNotificationsPlatform().replaceMedicineReminders(
        [r],
        channelName: 'Medicine reminders',
        clearDelivered: (key, named) => named,
      );
      expect(done.map((x) => x.id), [5]);
      final cancelled = [
        for (final c in calls)
          if (c.method == 'cancel')
            c.arguments is Map ? (c.arguments as Map)['id'] : c.arguments,
      ];
      expect(cancelled, unorderedEquals([6, 7]));
      expect(calls.where((c) => c.method == 'zonedSchedule'), isEmpty);
    });
  });
}
