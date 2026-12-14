import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/screens/welcome_screen.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import 'helpers.dart';

void main() {
  setUp(useDiskRegistry);

  testWidgets(
    'UC-01: first run, no location, Japan and Asakusa typed, trip saved and restored',
    (tester) async {
      phoneSurface(tester);
      final settings = await freshSettings({TripBook.welcomeKey: false});
      final book = await currentBook();
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(WelcomeScreen), findsOneWidget);

      await tester.tap(find.byKey(const Key('welcome-start')));
      await tester.pumpAndSettle();
      // Saving without a destination is refused with a message.
      await scrollAndTap(tester, const Key('trip-save'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('trip-destination-error')), findsOneWidget);

      await scrollAndTap(tester, const Key('trip-destination'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('country-search')), 'Japan');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('country-JP')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('trip-place')), 'Asakusa');
      await scrollAndTap(tester, const Key('trip-save'));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeScreen), findsNothing);
      expect(book.trips, hasLength(1));
      final trip = book.trips.single;
      expect(trip.title, 'Asakusa, Japan');
      expect(trip.localLanguage, 'ja');
      expect(trip.hasDates, isFalse);
      // Today, the home, leads with the new trip (direction B).
      expect(
        tester.widget<Text>(find.byKey(const Key('companion-trip'))).data,
        'Asakusa, Japan',
      );
      expect(find.text('Dates not set yet'), findsOneWidget);
      await tester.tap(find.byKey(const Key('tab-trip')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('trip-active-label')), findsOneWidget);

      // ACC-04: a restart restores the trip and it is active.
      final restored = await TripBook.load();
      expect(restored.active?.title, 'Asakusa, Japan');
    },
  );

  testWidgets('companion shows the active trip (CON-05 context)', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final book = await currentBook();
    await book.createTrip(title: 'Kyoto, Japan', destination: 'JP');
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: book,
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-companion')));
    await tester.pumpAndSettle();
    // Today leads with the active trip and one next step (direction B).
    expect(
      tester.widget<Text>(find.byKey(const Key('companion-trip'))).data,
      'Kyoto, Japan',
    );
    await scrollAndTap(tester, const Key('today-primary'));
    await tester.pumpAndSettle();
    expect(find.text('Kyoto, Japan'), findsWidgets);
    expect(find.byKey(const Key('trip-new')), findsOneWidget);
  });

  testWidgets(
    'ACC-05: a second Maya needs a label; the active trip is chosen explicitly',
    (tester) async {
      phoneSurface(tester);
      final settings = await freshSettings();
      final book = await currentBook();
      await book.addTraveler(name: 'Maya');
      final a = await book.createTrip(
        title: 'Japan',
        destination: 'JP',
        start: CalendarDate.parse('2027-04-01'),
        end: CalendarDate.parse('2027-04-10'),
      );
      final b = await book.createTrip(
        title: 'Japan',
        destination: 'JP',
        start: CalendarDate.parse('2027-04-08'),
        end: CalendarDate.parse('2027-04-12'),
      );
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

      // Overlapping trips are flagged; the newest is active.
      expect(book.active?.id, b.id);
      expect(find.byKey(Key('trip-overlap-${b.id}')), findsOneWidget);

      // Switching needs an explicit tap.
      await scrollAndTap(tester, Key('trip-activate-${a.id}'));
      await tester.pumpAndSettle();
      expect(book.active?.id, a.id);

      // A second traveler called Maya is refused without a label.
      await scrollAndTap(tester, Key('trip-edit-${a.id}'));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('traveler-add'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('traveler-name')), 'maya');
      await tester.tap(find.byKey(const Key('traveler-save')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('traveler-error')), findsOneWidget);
      await tester.enterText(find.byKey(const Key('traveler-label')), 'cousin');
      await tester.tap(find.byKey(const Key('traveler-save')));
      await tester.pumpAndSettle();
      expect(find.text('maya (cousin)'), findsOneWidget);
      expect(book.travelers.where((t) => t.label == 'cousin'), hasLength(1));
    },
  );

  testWidgets('deleting a trip asks first and leaves no active trip', (
    tester,
  ) async {
    phoneSurface(tester);
    final settings = await freshSettings();
    final book = await currentBook();
    final t = await book.createTrip(title: 'Iceland', destination: 'IS');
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
    await scrollAndTap(tester, Key('trip-edit-${t.id}'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('trip-delete')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-delete')));
    await tester.pumpAndSettle();
    expect(book.trips, isEmpty);
    expect(book.active, isNull);
    expect(find.byKey(const Key('trip-empty')), findsOneWidget);
  });
}
