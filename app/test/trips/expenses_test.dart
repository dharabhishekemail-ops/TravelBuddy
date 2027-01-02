/// GRP-02 shared costs through the shared actions (with Undo) and the
/// screens.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';

import '../helpers.dart';

Future<(TripBook, ActionRegistry, String, String, String)> world({
  String? budgetCurrency,
}) async {
  await freshSettings();
  final book = await currentBook();
  final me = await book.ensureSelf();
  final mum = await book.addTraveler(name: 'Mum');
  final trip = await book.createTrip(
    title: 'Kyoto',
    destination: 'JP',
    travelerIds: [me.id, mum.id],
  );
  if (budgetCurrency != null) {
    await book.updateTrip(
      book
          .trip(trip.id)!
          .copyWith(budget: () => TripBudget(currency: budgetCurrency)),
    );
  }
  return (
    book,
    ActionRegistry()..registerAll(tripActions(book)),
    trip.id,
    me.id,
    mum.id,
  );
}

void main() {
  group('actions', () {
    test('the first expense sets the settle currency; a foreign one needs a '
        'rate, converted exactly', () async {
      final (book, r, trip, me, mum) = await world();
      final first = await r.perform('expense.save', {
        'tripId': trip,
        'title': 'Lunch',
        'kind': 'food',
        'amount': '1200',
        'currency': 'inr',
      });
      expect(first.facts['currency'], 'INR');
      expect(first.facts['totalMinor'], 120000);
      expect(first.show, Presentation(AppScreen.expenses, id: trip));
      expect(
        () => r.perform('expense.save', {
          'tripId': trip,
          'title': 'Taxi',
          'amount': '43.50',
          'currency': 'EUR',
        }),
        throwsArgumentError,
        reason: 'no rate is ever invented',
      );
      final taxi = await r.perform('expense.save', {
        'tripId': trip,
        'title': 'Taxi',
        'kind': 'transport',
        'amount': '43.50',
        'currency': 'EUR',
        'rate': '91.50',
        'paidBy': mum,
      });
      // 43.50 EUR x 91.50 = 3980.25 INR.
      expect(taxi.facts['totalMinor'], 120000 + 398025);
      final e = book.trip(trip)!.costs!.expenses.last;
      expect((e.amount, e.baseAmount, e.rate), (4350, 398025, '91.50'));
      expect(e.rateOn, isNotNull, reason: 'the rate keeps its date');
      // The taxi's 3980.25 splits 1990.13 (you, first: the odd paisa) and
      // 1990.12 (Mum).  You paid 1,200.00 and share 600.00 + 1990.13, so you
      // pay Mum 1390.13; Mum's 3980.25 less her 2590.12 is the same.
      final settle = (taxi.facts['settle']! as List).single as Map;
      expect(settle['amountMinor'], 199013 - 60000);
    });

    test(
      'bad input is refused; the budget currency is the settle one',
      () async {
        final (book, r, trip, _, _) = await world(budgetCurrency: 'USD');
        for (final bad in [
          {'title': 'X', 'amount': '12.505', 'currency': 'USD'},
          {'title': 'X', 'amount': '0', 'currency': 'USD'},
          {'title': 'X', 'amount': '5', 'currency': 'USD', 'paidBy': 'nobody'},
          {'title': ' ', 'amount': '5', 'currency': 'USD'},
          {'title': 'X', 'amount': '5', 'currency': 'dollars'},
        ]) {
          expect(
            () => r.perform('expense.save', {'tripId': trip, ...bad}),
            throwsArgumentError,
            reason: '$bad',
          );
        }
        await r.perform('expense.save', {
          'tripId': trip,
          'title': 'Ramen',
          'amount': '2400',
          'currency': 'JPY',
          'rate': '0.0064',
        });
        final c = book.trip(trip)!.costs!;
        expect(c.currency, 'USD');
        expect(c.expenses.single.baseAmount, 1536, reason: '15.36 USD');
      },
    );

    test('Lina can add one by voice, and Undo takes it back', () async {
      final (book, r, trip, _, _) = await world();
      final o = await r.invoke('expense.save', {
        'tripId': trip,
        'title': 'Tea',
        'amount': '300',
        'currency': 'INR',
      }, origin: ActionOrigin.model);
      expect(o, isA<ActionDone>());
      expect(book.trip(trip)!.costs!.expenses, hasLength(1));
      expect(await (o as ActionDone).record.result.undo!(), isTrue);
      expect(book.trip(trip)!.costs, isNull);
    });

    test('change, delete, and the summary', () async {
      final (book, r, trip, me, mum) = await world();
      await r.perform('expense.save', {
        'tripId': trip,
        'title': 'Lunch',
        'amount': '1000',
        'currency': 'INR',
        'splitAmong': [me, mum],
      });
      final id = book.trip(trip)!.costs!.expenses.single.id;
      await r.perform('expense.save', {
        'tripId': trip,
        'expenseId': id,
        'amount': '1001',
      });
      final s = await r.perform('expense.summary', {'tripId': trip});
      expect(s.facts['totalMinor'], 100100);
      final people = (s.facts['people']! as List).cast<Map>();
      expect(people.map((p) => p['shareMinor']), [50050, 50050]);
      await r.perform('expense.delete', {'tripId': trip, 'expenseId': id});
      expect(book.trip(trip)!.costs!.expenses, isEmpty);
    });
  });

  group('screens', () {
    Future<String> show(WidgetTester tester, {double width = 400}) async {
      phoneSurface(tester, width: width, height: 1600);
      final settings = await freshSettings();
      final book = await currentBook();
      final me = await book.ensureSelf();
      final mum = await book.addTraveler(name: 'Mum');
      final trip = await book.createTrip(
        title: 'Kyoto',
        destination: 'JP',
        travelerIds: [me.id, mum.id],
      );
      await book.updateTrip(
        book
            .trip(trip.id)!
            .copyWith(budget: () => const TripBudget(currency: 'INR')),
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
      return trip.id;
    }

    testWidgets('add a lunch and a taxi in euros: totals and who pays whom', (
      tester,
    ) async {
      final id = await show(tester);
      await scrollAndTap(tester, Key('trip-costs-$id'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('cost-empty')), findsOneWidget);

      await tester.tap(find.byKey(const Key('cost-add')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('cost-save'));
      await tester.pumpAndSettle();
      expect(find.text('Say what it was.'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('cost-title')), 'Lunch');
      await tester.enterText(find.byKey(const Key('cost-amount')), '1200');
      await scrollAndTap(tester, const Key('cost-save'));
      await tester.pumpAndSettle();
      expect(find.text('₹1,200.00'), findsWidgets);
      expect(find.text('You pays Mum ₹600.00'), findsNothing);
      expect(find.text('Mum pays you ₹600.00'), findsOneWidget);

      await tester.tap(find.byKey(const Key('cost-add')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('cost-title')), 'Taxi');
      await tester.enterText(find.byKey(const Key('cost-amount')), '10');
      await tester.tap(find.byKey(const ValueKey('cost-currency-INR')));
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('currency-search')), 'eur');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('currency-EUR')));
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('cost-save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter the rate for EUR.'), findsOneWidget);
      await tester.enterText(find.byKey(const Key('cost-rate')), '91.50');
      await tester.tap(find.byKey(const Key('cost-paid-by')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mum').last);
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('cost-save'));
      await tester.pumpAndSettle();
      // 1,200 + 915 = 2,115; You paid 1,200, share 1,057.50: gets back 142.50.
      expect(
        tester.widget<Text>(find.byKey(const Key('cost-total'))).data,
        '₹2,115.00',
      );
      expect(find.text('Mum pays you ₹142.50'), findsOneWidget);
      expect(find.textContaining('Rate entered by you'), findsOneWidget);

      // Mum pays a dinner of 1,000: now the phone's owner owes her.
      // 2,115 + 1,000 = 3,115, share 1,557.50; paid 1,200: pays 357.50.
      await tester.tap(find.byKey(const Key('cost-add')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('cost-title')), 'Dinner');
      await tester.enterText(find.byKey(const Key('cost-amount')), '1000');
      await tester.tap(find.byKey(const Key('cost-paid-by')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mum').last);
      await tester.pumpAndSettle();
      await scrollAndTap(tester, const Key('cost-save'));
      await tester.pumpAndSettle();
      expect(find.text('You pay Mum ₹357.50'), findsOneWidget);
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final id = await show(tester, width: 320);
      expect(tester.takeException(), isNull);
      // Real numbers on the page: long balances must wrap, not overflow.
      final book = TripScope.of(tester.element(find.byType(TripScreen)));
      final t = book.trip(id)!;
      await tester.runAsync(
        () => book.updateTrip(
          t.copyWith(
            costs: () => TripCosts(
              currency: 'INR',
              expenses: [
                TripExpense(
                  id: 'e1',
                  title: 'Ryokan for the whole family, two nights',
                  kind: ExpenseKind.stay,
                  amount: 123456789,
                  currency: 'INR',
                  baseAmount: 123456789,
                  paidBy: t.travelerIds.first,
                  splitAmong: t.travelerIds,
                  date: const CalendarDate(2027, 4, 12),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await scrollAndTap(tester, Key('trip-costs-$id'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const Key('cost-add')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
