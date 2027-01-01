/// Regression tests for the fourteenth review of WP-22 (issue #19).
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/medication/medication.dart';
import 'package:travelbuddy/medication/medication_book.dart';
import 'package:travelbuddy/medication/medication_screens.dart';
import 'package:travelbuddy/notifications/reminder_platform.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/trips/trip_editor.dart';

import '../helpers.dart';

Future<TripBook> showTrips(WidgetTester tester) async {
  phoneSurface(tester);
  final settings = await freshSettings();
  final book = await currentBook();
  await book.createTrip(title: 'Kyoto', destination: 'JP');
  await tester.pumpWidget(
    TravelBuddyApp(
      settings: settings,
      book: book,
      medication: await currentMedication(),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('tab-trip')));
  await tester.pumpAndSettle();
  return book;
}

void main() {
  setUp(useDiskRegistry);
  setUpAll(ensureTimeZones);

  testWidgets('E1 tapping Save twice saves once and closes only the editor', (
    tester,
  ) async {
    final book = await showTrips(tester);
    final t = book.trips.single;
    await scrollAndTap(tester, Key('trip-edit-${t.id}'));
    await tester.pumpAndSettle();
    // Scrolled into view first (the editor's list builds lazily).
    await tester.scrollUntilVisible(
      find.byKey(const Key('trip-save')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('trip-save')));
    await tester.tap(find.byKey(const Key('trip-save')), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(TripEditorScreen), findsNothing);
    expect(find.byKey(const Key('tab-trip')), findsOneWidget);
    expect(book.trips, hasLength(1));
  });

  testWidgets(
    'E2 tapping Save twice in the companion dialog adds once and keeps the editor',
    (tester) async {
      final book = await showTrips(tester);
      final t = book.trips.single;
      await scrollAndTap(tester, Key('trip-edit-${t.id}'));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('traveler-add'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('traveler-name')), 'Ana');
      await tester.tap(find.byKey(const Key('traveler-save')));
      await tester.tap(
        find.byKey(const Key('traveler-save')),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      expect(find.byType(AddTravelerDialog), findsNothing);
      expect(find.byType(TripEditorScreen), findsOneWidget);
      expect(book.travelers.where((x) => x.name == 'Ana'), hasLength(1));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'E3 Snooze stays when the phone gives no permission answer (iOS cold start)',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final fake = FakeReminderPlatform(allowed: ReminderDelivery.notAsked);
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
      final p = MedicationPlan(
        id: med.newId(),
        label: 'Metformin',
        instructions: '',
        original: DoseSchedule(zone: 'UTC', times: [LocalTime.parse('08:00')]),
        startDate: const CalendarDate(2027, 3, 1),
      );
      await med.savePlan(p);
      await med.confirm(p.id, DateTime.utc(2027, 3, 1));
      expect(med.delivery, ReminderDelivery.notAsked);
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
      expect(
        find.byKey(
          Key('dose-snooze-${p.id}@UTC@2027-03-01@08:00'),
          skipOffstage: false,
        ),
        findsOneWidget,
      );
    },
  );
}

String _named(String label) => 'Time for $label';
