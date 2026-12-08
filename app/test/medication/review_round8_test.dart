/// Regression tests for the eighth independent review of WP-22 (issue #19).
/// The adapter's cap and named payloads are tested over the real plugin
/// channel in test/notifications/local_notifications_platform_test.dart.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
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

const texts = ReminderTexts(
  genericTitle: 'Routine reminder',
  genericBody: 'It is time for your routine.',
  namedTitle: _named,
  channelName: 'Medicine reminders',
);
String _named(String label) => 'Time for $label';

MedicationPlan draft(MedicationBook book, {String label = 'Metformin'}) =>
    MedicationPlan(
      id: book.newId(),
      label: label,
      instructions: '',
      original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
      startDate: const CalendarDate(2027, 3, 1),
    );

/// Holds the permission question open until [gate] completes.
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

/// A phone whose storage refuses every write.
class FailingStore extends InMemorySharedPreferencesStore {
  FailingStore() : super.empty();

  @override
  Future<bool> setValue(String valueType, String key, Object value) =>
      Future.error(StateError('storage full'));
}

Future<void> show(
  WidgetTester tester,
  MedicationBook med,
  Widget? home, {
  TripBook? trips,
}) async {
  phoneSurface(tester);
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: await freshSettings(),
      book: trips ?? await currentBook(),
      medication: med,
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

Future<List<String>> backups(String prefix) async {
  final prefs = await SharedPreferences.getInstance();
  return [
    for (final k in prefs.getKeys())
      if (k.startsWith('$prefix.')) prefs.getString(k)!,
  ];
}

Map<String, Object?> planJson(String id, {String zone = 'UTC'}) => {
  'id': id,
  'label': 'Plan $id',
  'instructions': '',
  'original': {
    'zone': zone,
    'times': ['08:00'],
  },
  'startDate': '2026-01-01',
};

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  test('Y2 deleting a plan clears its delivered notifications; other plans keep theirs', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    await med.setTexts(texts, clock: () => DateTime.utc(2027, 3, 1, 7));
    final a = draft(med, label: 'A');
    final b = draft(med, label: 'B');
    for (final p in [a, b]) {
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 3, 1));
    }
    await med.deletePlan(a.id);
    final clear = fake.lastClearDelivered!;
    expect(clear('${a.id}@UTC@2027-03-01@08:00', false), isTrue);
    expect(clear('${a.id}@UTC@2027-03-01@08:00#snooze', false), isTrue);
    expect(clear('${b.id}@UTC@2027-03-01@08:00', false), isFalse);
  });

  test('Y2 turning names off clears delivered notifications that name the medicine', () async {
    SharedPreferences.setMockInitialValues({});
    final fake = FakeReminderPlatform();
    final med = await currentMedication(fake);
    await med.setTexts(texts, clock: () => DateTime.utc(2027, 3, 1, 7));
    final p = draft(med);
    await med.savePlan(p);
    await med.confirm(p.id, DateTime.utc(2027, 3, 1));
    await med.setShowNames(true);
    expect(fake.lastRequested.every((r) => r.named), isTrue);
    expect(fake.lastRequested.first.title, 'Time for Metformin');
    await med.setShowNames(false);
    expect(fake.lastRequested.any((r) => r.named), isFalse);
    final key = '${p.id}@UTC@2027-03-01@08:00';
    expect(fake.lastClearDelivered!(key, true), isTrue);
    expect(fake.lastClearDelivered!(key, false), isFalse);
  });

  test(
    'Y3 records of a plan that cannot be read stay only in the backup',
    () async {
      SharedPreferences.setMockInitialValues({
        MedicationBook.storeKey: jsonEncode({
          'plans': [planJson('ok'), planJson('bad', zone: 'Mars/Base')],
          'log': [
            {
              'occurrence': 'bad@Mars/Base@2026-01-02@08:00',
              'action': 'taken',
              'at': '2026-01-02T08:01:00.000Z',
            },
            {
              'occurrence': 'ok@UTC@2026-01-02@08:00',
              'action': 'taken',
              'at': '2026-01-02T08:01:00.000Z',
            },
          ],
        }),
      });
      final med = await currentMedication();
      expect(med.recoveredFromCorruption, isTrue);
      expect(med.log.records.map((r) => r.occurrenceId), [
        'ok@UTC@2026-01-02@08:00',
      ]);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(MedicationBook.storeKey), isNot(contains('bad@')));
      expect(
        (await backups(MedicationBook.corruptKey)).single,
        contains('bad@'),
      );
    },
  );

  testWidgets('Y3 the set-aside medicine copy can be deleted from the list', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'welcome.seen': true,
      MedicationBook.storeKey: '{"plans":[{"id":"x","label":"Warfarin"',
    });
    final med = await currentMedication();
    // A later start: the data is no longer "just recovered", but the copy
    // is still on the phone, so the notice and the delete button stay.
    final later = await currentMedication();
    expect(later.recoveredFromCorruption, isFalse);
    expect(later.hasSetAside, isTrue);
    await show(tester, later, const MedicationListScreen());
    expect(find.byKey(const Key('med-recovered')), findsOneWidget);
    await tester.tap(find.byKey(const Key('med-discard-set-aside')));
    await tester.pumpAndSettle();
    expect(await backups(MedicationBook.corruptKey), isEmpty);
    expect(find.byKey(const Key('med-recovered')), findsNothing);
    expect(med.hasSetAside, isFalse);
  });

  test('Y4 one unreadable trip does not take the others with it', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: jsonEncode({
        'travelers': [
          {'id': 'me', 'isSelf': true},
          {'id': 'broken', 'isSelf': 'yes'},
        ],
        'trips': [
          {'id': 'good', 'title': 'Kyoto', 'destination': 'JP'},
          {
            'id': 'bad',
            'title': 'Osaka',
            'destination': 'JP',
            'start': '2027-02-30',
          },
        ],
        'active': 'good',
      }),
    });
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    expect(book.trips.map((t) => t.id), ['good']);
    expect(book.active?.id, 'good');
    expect(book.travelers.map((t) => t.id), ['me']);
    expect((await backups(TripBook.corruptKey)).single, contains('Osaka'));
    // The readable part is the store now: the next start is clean.
    final again = await TripBook.load();
    expect(again.recoveredFromCorruption, isFalse);
    expect(again.trips.map((t) => t.id), ['good']);
  });

  test('Y4 an active trip that is not text is reported, not fatal', () async {
    SharedPreferences.setMockInitialValues({
      TripBook.storeKey: jsonEncode({
        'trips': [
          {'id': 'good', 'title': 'Kyoto', 'destination': 'JP'},
        ],
        'active': 7,
      }),
    });
    final book = await TripBook.load();
    expect(book.recoveredFromCorruption, isTrue);
    expect(book.trips, hasLength(1));
    expect(book.active, isNull);
  });

  testWidgets('Y3 the set-aside trip copy can be deleted from the trip tab', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'welcome.seen': true,
      TripBook.storeKey: '{"trips":[{"id":"old","title":"Secret"',
    });
    final trips = await TripBook.load();
    await show(tester, await currentMedication(), null, trips: trips);
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('trip-recovered')), findsOneWidget);
    await tester.tap(find.byKey(const Key('trip-discard-set-aside')));
    await tester.pumpAndSettle();
    expect(await backups(TripBook.corruptKey), isEmpty);
    expect(find.byKey(const Key('trip-recovered')), findsNothing);
  });

  testWidgets(
    'Y5 a review screen closed while confirming does not close the list',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final fake = GatedPlatform();
      final med = await currentMedication(fake);
      final p = draft(med);
      await med.savePlan(p);
      await show(tester, med, const MedicationListScreen());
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
      // The traveler goes back while the permission question is open.
      navigator.pop();
      await tester.pumpAndSettle();
      fake.gate.complete();
      await tester.pumpAndSettle();
      expect(find.byType(MedicationListScreen), findsOneWidget);
      expect(med.plan(p.id)!.isConfirmed, isTrue);
    },
  );

  testWidgets(
    'Y5 a confirm the phone cannot store says so and keeps the plan unconfirmed',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final med = await currentMedication();
      final p = draft(med);
      await med.savePlan(p);
      await show(tester, med, MedicationReviewScreen(planId: p.id));
      final store = SharedPreferencesStorePlatform.instance;
      SharedPreferencesStorePlatform.instance = FailingStore();
      addTearDown(() => SharedPreferencesStorePlatform.instance = store);
      await scrollAndTap(tester, const Key('med-confirm'));
      await tester.pumpAndSettle();
      expect(find.text('Could not save. Please try again.'), findsOneWidget);
      expect(find.byType(MedicationReviewScreen), findsOneWidget);
      expect(med.plan(p.id)!.isConfirmed, isFalse);
      expect(tester.takeException(), isNull);
    },
  );

  test('Y6 a label without letters or digits is never "similar"', () {
    final others = [
      MedicationPlan(
        id: 's',
        label: '★★',
        instructions: '',
        original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
        startDate: const CalendarDate(2027, 3, 1),
      ),
    ];
    expect(similarLabels('B', others), isEmpty);
  });
}
