/// WP-39 phase 1, AGT-02 planning part: a trip's budget, added up exactly by
/// the app; set through the shared action (HUM-03) with Undo.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/trips/budget_screen.dart';
import 'package:travelbuddy/trips/models.dart';

import '../helpers.dart';

const spring = (CalendarDate(2027, 4, 12), CalendarDate(2027, 4, 18));

const full = TripBudget(
  currency: 'INR',
  flightsPerPerson: 30000,
  stayPerNight: 8000,
  transportPerDay: 800,
  foodPerDay: 2500,
  activities: 10000,
);

Trip trip({CalendarDate? start, CalendarDate? end, TripBudget? budget}) => Trip(
  id: 't',
  title: 'Japan',
  destination: 'JP',
  start: start,
  end: end,
  budget: budget,
);

void main() {
  setUp(useDiskRegistry);

  group('the arithmetic', () {
    test('a week for two: each line, the margin and the total exactly', () {
      final b = full.breakdown(days: 7, travelers: 2);
      expect(
        [for (final l in b.lines) l.total],
        [
          60000, // 30,000 x 2 people
          48000, // 8,000 x 6 nights
          11200, // 800 x 2 people x 7 days
          35000, // 2,500 x 2 people x 7 days
          10000,
        ],
      );
      expect(b.subtotal, 164200);
      expect(b.margin, 16420);
      expect(b.total, 180620);
    });

    test('the margin is rounded up, never down', () {
      const b = TripBudget(currency: 'USD', activities: 101);
      expect(b.breakdown(days: 1, travelers: 1).margin, 11);
      const none = TripBudget(
        currency: 'USD',
        activities: 101,
        marginPercent: 0,
      );
      expect(none.breakdown(days: 1, travelers: 1).total, 101);
    });

    test('without dates: no total; nights and days are not guessed', () {
      final b = full.breakdown(days: null, travelers: 1);
      expect(b.total, isNull);
      expect(b.lines.first.total, 30000, reason: 'flights need no dates');
      expect(b.lines[1].total, isNull);
      expect(b.lines[2].total, isNull);
    });

    test('a one-day trip has no night; nobody listed counts one person', () {
      final b = full.breakdown(days: 1, travelers: 0);
      expect(b.lines[1].total, 0);
      expect(b.lines.first.total, 30000);
    });

    test('days of a trip, first and last included, across a clock change', () {
      expect(tripDays(trip(start: spring.$1, end: spring.$2)), 7);
      expect(
        tripDays(
          trip(
            start: const CalendarDate(2027, 3, 27),
            end: const CalendarDate(2027, 3, 29),
          ),
        ),
        3,
      );
      expect(tripDays(trip()), isNull);
    });
  });

  group('stored with the trip', () {
    test('round trip; a trip without a budget is stored as before', () {
      final t = trip(start: spring.$1, end: spring.$2, budget: full);
      final back = Trip.fromJson(
        (jsonDecode(jsonEncode(t.toJson())) as Map).cast<String, Object?>(),
      );
      expect(back.budget!.toJson(), full.toJson());
      expect(trip().toJson().containsKey('budget'), isFalse);
    });

    test('a bad budget is refused, so the trip is set aside, not wrong', () {
      Map<String, Object?> with_(Map<String, Object?> change) => {
        ...trip().toJson(),
        'budget': {...full.toJson(), ...change},
      };
      for (final bad in [
        with_({'currency': 'rupees'}),
        with_({'stayPerNight': -1}),
        with_({'activities': TripBudget.maxAmount + 1}),
        with_({'marginPercent': 51}),
        {...trip().toJson(), 'budget': 'lots'},
      ]) {
        expect(() => Trip.fromJson(bad), throwsFormatException, reason: '$bad');
      }
    });
  });

  group('the action', () {
    Future<(ActionRegistry, String)> world({bool dates = true}) async {
      await freshSettings();
      final book = await currentBook();
      final t = await book.createTrip(
        title: 'Japan',
        destination: 'JP',
        start: dates ? spring.$1 : null,
        end: dates ? spring.$2 : null,
      );
      return (ActionRegistry()..registerAll(tripActions(book)), t.id);
    }

    test(
      'sets, changes only what is given, clears; the app gives the total',
      () async {
        final (r, id) = await world();
        expect(
          () => r.perform('trip.budget', {'tripId': id, 'foodPerDay': 10.0}),
          throwsArgumentError,
          reason: 'a new budget needs its currency',
        );
        final set = await r.perform('trip.budget', {
          'tripId': id,
          'currency': 'inr',
          'flightsPerPerson': 30000.0,
          'foodPerDay': 2500.0,
        });
        // 30,000 + 2,500 x 7 days = 47,500, plus 10 % = 52,250.
        expect(set.facts['budgetCurrency'], 'INR');
        expect(set.facts['budgetTotal'], 52250);
        final more = await r.perform('trip.budget', {
          'tripId': id,
          'marginPercent': 0.0,
        });
        expect(more.facts['budgetTotal'], 47500, reason: 'the rest is kept');
        expect(
          () => r.perform('trip.budget', {'tripId': id, 'stayPerNight': 99.5}),
          throwsArgumentError,
        );
        expect(
          () => r.perform('trip.budget', {'tripId': id, 'marginPercent': 80.0}),
          throwsArgumentError,
        );
        final cleared = await r.perform('trip.budget', {
          'tripId': id,
          'clear': true,
        });
        expect(cleared.facts.containsKey('budgetTotal'), isFalse);
      },
    );

    test('Undo puts the budget back as it was', () async {
      final (r, id) = await world();
      await r.perform('trip.budget', {
        'tripId': id,
        'currency': 'USD',
        'activities': 100.0,
      });
      final changed = await r.perform('trip.budget', {
        'tripId': id,
        'activities': 500.0,
      });
      expect(await changed.undo!(), isTrue);
      final now = await r.perform('trip.list', const {});
      final t = (now.facts['trips']! as List).single as Map;
      expect(t['budgetTotal'], 110);
    });

    test('without dates the total is not given', () async {
      final (r, id) = await world(dates: false);
      final set = await r.perform('trip.budget', {
        'tripId': id,
        'currency': 'USD',
        'flightsPerPerson': 900.0,
      });
      expect(set.facts['budgetTotal'], isNull);
    });
  });

  group('the screen', () {
    Future<void> show(
      WidgetTester tester, {
      bool dates = true,
      double width = 400,
    }) async {
      phoneSurface(tester, width: width, height: 1400);
      final settings = await freshSettings();
      final book = await currentBook();
      await book.createTrip(
        title: 'Japan',
        destination: 'JP',
        start: dates ? spring.$1 : null,
        end: dates ? spring.$2 : null,
      );
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
          home: const Scaffold(body: TripScreen()),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> open(WidgetTester tester) async {
      final button = find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('trip-budget-'),
      );
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      // The registry (the destination's currency) is read from disk.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
    }

    testWidgets(
      'type the estimates: the total follows; saved, it is on the card',
      (tester) async {
        await show(tester);
        expect(find.text('Budget'), findsOneWidget);
        await open(tester);
        expect(find.byType(BudgetScreen), findsOneWidget);
        await tester.enterText(find.byKey(const Key('budget-flights')), '900');
        await tester.enterText(find.byKey(const Key('budget-stay')), '150');
        await tester.pumpAndSettle();
        // 900 + 150 x 6 nights = 1,800, plus 10 % = 1,980 (US dollars: the
        // test phone's region).
        expect(
          find.descendant(
            of: find.byKey(const Key('budget-total')),
            matching: find.text(r'$1,980'),
          ),
          findsOneWidget,
        );
        expect(find.text(r'$150 × 6 nights'), findsOneWidget);
        await scrollAndTap(tester, const Key('budget-save'));
        await tester.pumpAndSettle();
        expect(find.byType(BudgetScreen), findsNothing);
        expect(find.text(r'Budget: $1,980'), findsOneWidget);
      },
    );

    testWidgets('no dates: says so, and no total', (tester) async {
      await show(tester, dates: false);
      await open(tester);
      await tester.enterText(find.byKey(const Key('budget-food')), '40');
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('budget-need-dates')), findsOneWidget);
      expect(find.byKey(const Key('budget-total')), findsNothing);
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await show(tester, width: 320);
      expect(tester.takeException(), isNull);
      await open(tester);
      await tester.enterText(find.byKey(const Key('budget-flights')), '123456');
      // At 2x text the food field starts below the fold: scroll to it.
      await tester.scrollUntilVisible(
        find.byKey(const Key('budget-food')),
        200,
        // The page's list, not a text field's own scroller.
        scrollable: find
            .descendant(
              of: find.byType(BudgetScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.enterText(find.byKey(const Key('budget-food')), '2500');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // The breakdown at the end, too.
      await tester.scrollUntilVisible(
        find.byKey(const Key('budget-total')),
        200,
        // The page's list, not a text field's own scroller.
        scrollable: find
            .descendant(
              of: find.byType(BudgetScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(tester.takeException(), isNull);
    });
  });

  test('money in the app\'s language', () {
    expect(formatMoney(180620, 'INR', 'en_IN'), '₹1,80,620');
    expect(formatMoney(1980, 'USD', 'en'), r'$1,980');
    expect(formatMoney(5, 'EUR', 'xx_YY'), contains('5'));
    expect(defaultBudgetCurrency(deviceLocale: 'en-GB'), 'GBP');
    expect(
      defaultBudgetCurrency(deviceLocale: 'ja', destination: 'JPY'),
      'JPY',
    );
    expect(defaultBudgetCurrency(), 'USD');
  });
}
