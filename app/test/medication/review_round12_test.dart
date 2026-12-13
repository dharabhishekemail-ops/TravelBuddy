/// Regression tests for the twelfth independent review of WP-22 (issue #19).
library;

import 'dart:async';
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
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

/// Refuses the next [refusals] writes; a write to [slowKey] waits for [gate].
class FlakyStore extends InMemorySharedPreferencesStore {
  FlakyStore(super.data) : super.withData();
  int refusals = 0;
  String? slowKey;
  Completer<void> gate = Completer<void>();

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (key == 'flutter.$slowKey') await gate.future;
    if (refusals > 0) {
      refusals--;
      return false;
    }
    return super.setValue(valueType, key, value);
  }

  @override
  Future<bool> remove(String key) async {
    if (refusals > 0) {
      refusals--;
      return false;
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

MedicationPlan draft(MedicationBook book) => MedicationPlan(
  id: book.newId(),
  label: 'Metformin',
  instructions: '',
  original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
  startDate: const CalendarDate(2027, 3, 1),
);

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test(
    'C1 deleting the set-aside data while a plan is deleted leaves no copy',
    () async {
      final store = await install({});
      final med = await currentMedication();
      final p = draft(med);
      await med.savePlan(p);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        '${MedicationBook.corruptKey}.x',
        jsonEncode({
          'plans': [p.toJson(), planOther],
        }),
      );
      // Both at once, as two quick taps would start them.
      final deleting = med.deletePlan(p.id);
      final discarding = med.discardSetAside();
      await Future.wait([deleting, discarding]);
      expect(
        (await store.getAll()).keys.where(
          (k) => k.contains(MedicationBook.corruptKey),
        ),
        isEmpty,
      );
      expect(med.hasSetAside, isFalse);
    },
  );

  test('C1 the same holds for trips', () async {
    final store = await install({
      '${TripBook.corruptKey}.x': jsonEncode({
        'trips': [
          {'id': 'other', 'title': 'Osaka', 'destination': 'JP'},
        ],
      }),
    });
    final book = await TripBook.load();
    final t = await book.createTrip(title: 'Kyoto', destination: 'JP');
    await Future.wait([book.deleteTrip(t.id), book.discardSetAside()]);
    expect(
      (await store.getAll()).keys.where((k) => k.contains(TripBook.corruptKey)),
      isEmpty,
    );
  });

  test(
    'C2 "Later" on the welcome works for this run when the phone refuses',
    () async {
      final store = await install({});
      final book = await TripBook.load();
      store.refusals = 1;
      await book.markWelcomeSeen();
      expect(book.welcomeSeen, isTrue);
    },
  );

  test(
    'C3 a refused write does not hide another write still in flight',
    () async {
      final store = await install({});
      final prefs = await SharedPreferences.getInstance();
      store.slowKey = 'other';
      final slow = prefs.setString('other', 'kept');
      store.refusals = 1;
      await expectLater(
        storeString(prefs, 'refused', 'x'),
        throwsA(isA<StorageRefused>()),
      );
      expect(prefs.getString('refused'), isNull);
      expect(prefs.getString('other'), 'kept');
      store.gate.complete();
      await slow;
      expect((await store.getAll())['flutter.other'], 'kept');
    },
  );

  test(
    'C3 a refused write puts the previous value back in the cache',
    () async {
      final store = await install({'k': 'old'});
      final prefs = await SharedPreferences.getInstance();
      store.refusals = 1;
      await expectLater(
        storeString(prefs, 'k', 'new'),
        throwsA(isA<StorageRefused>()),
      );
      expect(prefs.getString('k'), 'old');
      expect((await store.getAll())['flutter.k'], 'old');
    },
  );

  test(
    'C4 a stored trip that breaks the rules is set aside, not left unsavable',
    () async {
      SharedPreferences.setMockInitialValues({
        TripBook.storeKey: jsonEncode({
          'trips': [
            {
              'id': 'half',
              'title': 'Osaka',
              'destination': 'JP',
              'start': '2027-03-01',
            },
            {'id': 'good', 'title': 'Kyoto', 'destination': 'JP'},
          ],
          'active': 'half',
        }),
      });
      final book = await TripBook.load();
      expect(book.recoveredFromCorruption, isTrue);
      expect(book.trips.map((t) => t.id), ['good']);
      expect(book.active, isNull);
    },
  );

  testWidgets(
    'C5 confirming a plan deleted meanwhile closes the screen, no false save failure',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final fake = GatedPlatform();
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      phoneSurface(tester);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: await freshSettings(),
          book: await currentBook(),
          medication: med,
          home: const MedicationListScreen(),
        ),
      );
      await tester.pumpAndSettle();
      final navigator = Navigator.of(
        tester.element(find.byType(MedicationListScreen)),
      );
      unawaited(
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => MedicationReviewScreen(planId: p.id),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('med-confirm'));
      await tester.pump();
      // Deleted elsewhere while the permission question is open.
      await med.deletePlan(p.id);
      fake.gate.complete();
      await tester.pumpAndSettle();
      expect(find.text('Could not save. Please try again.'), findsNothing);
      expect(tester.takeException(), isNull);
      expect(find.byType(MedicationReviewScreen), findsNothing);
      expect(find.byType(MedicationListScreen), findsOneWidget);
    },
  );
}

final planOther = {
  'id': 'other',
  'label': 'Aspirin',
  'instructions': '',
  'original': {
    'zone': 'UTC',
    'times': ['09:00'],
  },
  'startDate': '2026-01-01',
};
