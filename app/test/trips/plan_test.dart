/// Lina researches a trip and its plan is in the app (Abhishek, 30-Dec-2026:
/// "Can you plan my trip to Pondicherry" was answered with "I have no data").
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/plan_screen.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);

  Future<(TripBook, ActionRegistry)> show(WidgetTester tester) async {
    phoneSurface(tester);
    // Storage first: a book loaded before it waits forever.
    final settings = await freshSettings();
    final book = await currentBook();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: book,
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    return (book, ActionScope.of(tester.element(find.byType(HomeShell))));
  }

  const days = [
    'Promenade Beach at sunrise, French Quarter walk, dinner on Rue Suffren.',
    'Auroville and the Matrimandir viewing point; Paradise Beach.',
    'Sri Aurobindo Ashram in the morning; return.',
  ];

  testWidgets('Lina saves a plan: it opens, with days, sources and a date', (
    tester,
  ) async {
    final (book, actions) = await show(tester);
    final trip = await book.createTrip(
      title: 'Pondicherry',
      destination: 'IN',
      place: 'Puducherry',
    );
    final o = await actions.invoke('trip.setPlan', {
      'tripId': trip.id,
      'summary':
          'Three easy days of beaches, the French Quarter and Auroville.',
      'gettingThere':
          'Fly Kolkata to Chennai (about 2 h 15), then 3 h by road or bus.',
      'days': days,
      'sources': ['https://www.incredibleindia.gov.in/', 'ftp://bad.example'],
    }, origin: ActionOrigin.model);
    expect(o, isA<ActionDone>());
    await tester.pumpAndSettle();
    expect(find.byType(TripPlanScreen).hitTestable(), findsOne);
    expect(find.byKey(const Key('plan-summary')), findsOne);
    expect(find.byKey(const Key('plan-getting-there')), findsOne);
    for (var i = 1; i <= 3; i++) {
      await tester.scrollUntilVisible(
        find.byKey(Key('plan-day-$i')),
        120,
        scrollable: find.byType(Scrollable).first,
      );
    }
    expect(find.text('Day 3'), findsOne);
    await tester.scrollUntilVisible(
      find.byKey(const Key('plan-note')),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    // Only the https source is kept, shown by its site.
    expect(find.byKey(const Key('plan-source-0')), findsOne);
    expect(find.byKey(const Key('plan-source-1')), findsNothing);
    expect(find.text('incredibleindia.gov.in'), findsOne);
    expect(find.textContaining('check before you book or go'), findsOne);
    final opened = <Uri>[];
    openPlanSource = (u) async {
      opened.add(u);
      return true;
    };
    await tester.tap(find.byKey(const Key('plan-source-0')));
    expect(opened.single.host, 'www.incredibleindia.gov.in');

    // The trip card shows it too; Undo takes it back.
    Navigator.of(tester.element(find.byType(TripPlanScreen))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('trip-plan-${trip.id}')), findsOne);
    expect(find.text('3 days'), findsOne);
    await tester.tap(find.byKey(const Key('lina-undo')));
    await tester.pumpAndSettle();
    expect(book.trip(trip.id)!.plan, isNull);
    expect(find.byKey(Key('trip-plan-${trip.id}')), findsNothing);
  });

  testWidgets('a plan needs content; too many days are refused', (
    tester,
  ) async {
    final (book, actions) = await show(tester);
    final trip = await book.createTrip(title: 'Goa', destination: 'IN');
    expect(
      await actions.invoke('trip.setPlan', {
        'tripId': trip.id,
      }, origin: ActionOrigin.model),
      isA<ActionInvalid>(),
    );
    expect(
      await actions.invoke('trip.setPlan', {
        'tripId': trip.id,
        'days': [for (var i = 0; i < 31; i++) 'day $i'],
      }, origin: ActionOrigin.model),
      isA<ActionInvalid>(),
    );
    expect(book.trip(trip.id)!.plan, isNull);
  });

  testWidgets('Remove plan on its screen; it survives a restart before that', (
    tester,
  ) async {
    final (book, actions) = await show(tester);
    final trip = await book.createTrip(title: 'Kerala', destination: 'IN');
    await actions.perform('trip.setPlan', {
      'tripId': trip.id,
      'summary': 'Backwaters and tea hills.',
    });
    final again = await TripBook.load();
    expect(again.trip(trip.id)!.plan!.summary, 'Backwaters and tea hills.');
    expect(
      TripPlan.fromJson(again.trip(trip.id)!.plan!.toJson()).days,
      isEmpty,
    );
    await tester.tap(find.byKey(const Key('tab-trip')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('trip-plan-${trip.id}')));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('plan-remove')),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('plan-remove')));
    await tester.pumpAndSettle();
    expect(book.trip(trip.id)!.plan, isNull);
    expect(find.byType(TripPlanScreen), findsNothing);
  });

  testWidgets('a plan screen for a trip without one says so and what to do', (
    tester,
  ) async {
    await freshSettings();
    final book = await currentBook();
    await tester.pumpWidget(
      localized(
        TripScope(
          book: book,
          child: const TripPlanScreen(tripId: 'nope'),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Plan'), findsOne);
    expect(find.byKey(const Key('plan-none')), findsOne);
    expect(find.text('This trip has no plan'), findsOne);
    expect(find.textContaining('Ask Lina to plan it'), findsOne);
  });
}
