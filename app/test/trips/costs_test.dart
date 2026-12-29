/// GRP-02: shared costs reconcile exactly, with mixed currencies.
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/trips/costs.dart';
import 'package:travelbuddy/trips/models.dart';

const day = CalendarDate(2027, 4, 15);

TripExpense expense(
  String id,
  int base, {
  required String paidBy,
  required List<String> split,
  int? amount,
  String currency = 'INR',
  String? rate,
}) => TripExpense(
  id: id,
  title: id,
  kind: ExpenseKind.food,
  amount: amount ?? base,
  currency: currency,
  baseAmount: base,
  rate: rate,
  rateOn: rate == null ? null : day,
  paidBy: paidBy,
  splitAmong: split,
  date: day,
);

void main() {
  group('amounts as text', () {
    test('minor units by the currency, never a float', () {
      expect(parseMinor('1234.5', 2), 123450);
      expect(parseMinor('1234,50', 2), 123450);
      expect(parseMinor('0.10', 2), 10);
      expect(parseMinor('2400', 0), 2400);
      expect(parseMinor('2400.5', 0), isNull, reason: 'yen has no decimals');
      expect(parseMinor('1.2345', 3), isNull);
      for (final bad in ['', '-5', '1e3', 'abc', '1.2.3', ' . ']) {
        expect(parseMinor(bad, 2), isNull, reason: bad);
      }
      expect(minorDigits('JPY'), 0);
      expect(minorDigits('KWD'), 3);
      expect(minorDigits('INR'), 2);
    });

    test('rates and conversion, rounded half up', () {
      expect(parseRate('0'), isNull);
      expect(parseRate('91.50'), (num: 9150, scale: 2));
      // 12.34 EUR at 91.50 INR = 1129.11 INR (1129.110).
      expect(convertMinor(1234, 2, parseRate('91.50')!, 2), 112911);
      // 2,400 JPY at 0.5612 INR = 1346.88 INR.
      expect(convertMinor(2400, 0, parseRate('0.5612')!, 2), 134688);
      // 1 cent at 0.5 rounds half up to 1 paisa... 0.005 -> 0.01.
      expect(convertMinor(1, 2, parseRate('0.5')!, 2), 1);
      // 100 INR to JPY at 1.78: 178 yen.
      expect(convertMinor(10000, 2, parseRate('1.78')!, 0), 178);
    });
  });

  group('splits', () {
    test('equal shares add up exactly; the remainder goes to the first', () {
      expect(equalShares(100000, 3), [33334, 33333, 33333]);
      expect(equalShares(1, 3), [1, 0, 0]);
      for (final (amount, n) in [(999, 7), (123457, 4), (5, 5)]) {
        expect(equalShares(amount, n).reduce((a, b) => a + b), amount);
      }
    });
  });

  group('who owes whom', () {
    test('mixed currencies: totals and payments reconcile exactly', () {
      // Four friends; one pays dinner in yen, one a taxi in euros, one the
      // hotel in rupees.
      final costs = TripCosts(
        currency: 'INR',
        expenses: [
          expense(
            'dinner',
            convertMinor(12000, 0, parseRate('0.5612')!, 2),
            amount: 12000,
            currency: 'JPY',
            rate: '0.5612',
            paidBy: 'a',
            split: ['a', 'b', 'c', 'd'],
          ),
          expense(
            'taxi',
            convertMinor(4350, 2, parseRate('91.50')!, 2),
            amount: 4350,
            currency: 'EUR',
            rate: '91.50',
            paidBy: 'b',
            split: ['b', 'c'],
          ),
          expense('hotel', 2400001, paidBy: 'c', split: ['a', 'b', 'c', 'd']),
        ],
      );
      final s = summarize(costs, ['a', 'b', 'c', 'd']);
      expect(s.total, 673440 + 398025 + 2400001);
      expect(
        s.paid.values.reduce((x, y) => x + y),
        s.total,
        reason: 'everything paid is counted once',
      );
      expect(
        s.share.values.reduce((x, y) => x + y),
        s.total,
        reason: 'every share adds up to the total',
      );
      // Settling: every balance reaches exactly zero.
      final after = {
        for (final p in ['a', 'b', 'c', 'd']) p: s.balance(p),
      };
      for (final t in s.transfers) {
        expect(t.amount, greaterThan(0));
        after[t.from] = after[t.from]! + t.amount;
        after[t.to] = after[t.to]! - t.amount;
      }
      expect(after.values, everyElement(0));
      expect(s.transfers.length, lessThanOrEqualTo(3), reason: 'n - 1 at most');
    });

    test('a simple case reads as expected', () {
      final s = summarize(
        TripCosts(
          currency: 'INR',
          expenses: [
            expense('lunch', 120000, paidBy: 'me', split: ['me', 'mum']),
          ],
        ),
        ['me', 'mum'],
      );
      expect(s.balance('me'), 60000);
      expect(s.balance('mum'), -60000);
      expect(s.transfers, [const Transfer('mum', 'me', 60000)]);
    });

    test('nothing spent: nothing owed', () {
      final s = summarize(const TripCosts(currency: 'INR'), ['me']);
      expect(s.total, 0);
      expect(s.transfers, isEmpty);
    });
  });

  group('stored with the trip', () {
    test('round trip; bad expenses are refused', () {
      final e = expense(
        'taxi',
        398025,
        amount: 4350,
        currency: 'EUR',
        rate: '91.50',
        paidBy: 'b',
        split: ['b', 'c'],
      );
      final t = Trip(
        id: 't',
        title: 'T',
        destination: 'JP',
        costs: TripCosts(currency: 'INR', expenses: [e]),
      );
      final back = Trip.fromJson(
        (jsonDecode(jsonEncode(t.toJson())) as Map).cast<String, Object?>(),
      );
      expect(back.costs!.toJson(), t.costs!.toJson());
      const plain = Trip(id: 't', title: 'T', destination: 'JP');
      expect(plain.toJson().containsKey('costs'), isFalse);
      Map<String, Object?> bad(Map<String, Object?> change) => {
        ...t.toJson(),
        'costs': {
          'currency': 'INR',
          'expenses': [
            {...e.toJson(), ...change},
          ],
        },
      };
      for (final b in [
        bad({'title': ' '}),
        bad({'amount': 0}),
        bad({'splitAmong': <String>[]}),
        bad({
          'splitAmong': ['b', 'b'],
        }),
        bad({'currency': 'euro'}),
        bad({'kind': 'spaceship'}),
      ]) {
        expect(() => Trip.fromJson(b), throwsA(anything), reason: '$b');
      }
    });
  });
}
