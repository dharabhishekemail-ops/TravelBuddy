// The app's side of the travel server: what it sends, and how every answer
// the server can give becomes a fare, a booking or a plain reason.
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/wallet/wallet_book.dart' show BookingOrder;

import '../helpers.dart';
import 'flights_test.dart' show FakeSupply;

/// The server, answering each path from [answers] (status, body).
class TravelServer {
  TravelServer(this.answers);
  final Map<String, (int, Object)> answers;
  final List<(String, Map<String, Object?>)> calls = [];

  Future<(int, String)> send(
    String method,
    Uri uri,
    Map<String, String> headers,
    String? body,
  ) async {
    if (uri.path == '/v1/install') {
      return (200, jsonEncode({'token': 'inst_1'}));
    }
    calls.add((
      uri.path,
      body == null ? const {} : jsonDecode(body) as Map<String, Object?>,
    ));
    final (status, answer) = answers[uri.path] ?? (404, {'error': 'not-found'});
    return (status, jsonEncode(answer));
  }

  ServerFlightSupply supply({bool bookingOpen = true}) => ServerFlightSupply(
    WorkerClient(Uri.parse('https://travelbuddy.test'), send: send),
    bookingOpen: bookingOpen,
  );
}

void main() {
  setUp(() async => freshSettings());

  final fake = FakeSupply();
  final cheap = fake.offers[0];
  final search = FlightSearch(
    from: const FlightPlace(code: 'DAC', name: 'Dhaka', city: 'Dhaka'),
    to: const FlightPlace(code: 'SVO', name: 'Sheremetyevo', city: 'Moscow'),
    date: DateTime(2030, 1, 10),
  );
  final traveler = FlightPassenger(
    id: 'pas_1',
    title: 'ms',
    givenName: 'Nusrat',
    familyName: 'Jahan',
    bornOn: DateTime(1990, 5, 1),
    gender: 'f',
    email: 'n@example.com',
    phone: '+8801711000000',
  );

  test('places, search and the fare come back as the app shows them', () async {
    final server = TravelServer({
      '/v1/travel/places': (
        200,
        {
          'places': [
            {'code': 'DAC', 'name': 'Hazrat Shahjalal', 'city': 'Dhaka'},
            {'name': 'no code'},
          ],
        },
      ),
      '/v1/travel/flights/search': (
        200,
        {
          'offers': [
            cheap,
            {'id': 'broken'},
          ],
          'test': true,
        },
      ),
      '/v1/travel/flights/offer': (200, {'offer': cheap}),
    });
    final s = server.supply();
    final places = await s.places('dha');
    expect(places.single.code, 'DAC');
    final found = await s.search(search);
    expect(found.offers.single.id, 'off_cheap');
    expect(found.test, isTrue);
    expect(server.calls[1].$2['from'], 'DAC');
    expect(server.calls[1].$2['to'], 'SVO');
    final offer = await s.offer('off_cheap');
    expect(offer.total, const Money('320.00', 'USD'));
    expect(s.bookingOpen, isTrue);
  });

  test('a fare the server cannot describe is not shown', () async {
    final s = TravelServer({
      '/v1/travel/flights/offer': (200, {'offer': null}),
    }).supply();
    await expectLater(
      s.offer('off_x'),
      throwsA(
        isA<FlightRefused>().having(
          (e) => e.trouble,
          'trouble',
          FlightTrouble.offline,
        ),
      ),
    );
  });

  test('a booking sends the exact price and the travelers, and keeps the reference', () async {
    final server = TravelServer({
      '/v1/travel/flights/book': (
        200,
        {
          'bookingReference': 'RZPNX8',
          'orderId': 'ord_1',
          'total': {'amount': '320.00', 'currency': 'USD'},
          'offer': cheap,
          'test': true,
          'cancelToken': 'signed-for-this-phone',
        },
      ),
    });
    final offer = FlightOffer.fromJson(cheap)!;
    final b = await server.supply().book(offer, [traveler]);
    expect(b.reference, 'RZPNX8');
    expect(b.orderId, 'ord_1');
    expect(b.cancelToken, 'signed-for-this-phone');
    expect(b.test, isTrue);
    final sent = server.calls.single.$2;
    expect(sent['offerId'], 'off_cheap');
    expect(sent['amount'], '320.00');
    expect(sent['currency'], 'USD');
    final p = (sent['passengers']! as List).single as Map;
    expect(p['givenName'] ?? p['given_name'], 'Nusrat');
  });

  group('cancelling (AGT-05)', () {
    const order = BookingOrder(orderId: 'ord_1', token: 'tok');
    final terms = {
      'cancellationId': 'ore_1',
      'refund': {'amount': '90.80', 'currency': 'GBP'},
      'refundTo': 'balance',
      'credits': 0,
      'expiresAt': '2027-01-03T10:00:00Z',
      'confirmedAt': null,
      'test': true,
    };

    test(
      'terms, then confirm: the order, its token and the terms named',
      () async {
        final server = TravelServer({
          '/v1/travel/flights/cancel': (200, terms),
          '/v1/travel/flights/cancel/confirm': (
            200,
            {...terms, 'confirmedAt': '2027-01-02T12:00:00Z'},
          ),
        });
        final s = server.supply();
        final t = await s.cancelTerms(order);
        expect(t.cancellationId, 'ore_1');
        expect(t.refund, const Money('90.80', 'GBP'));
        expect(t.expiresAt, DateTime.utc(2027, 1, 3, 10));
        expect(t.test, isTrue);
        expect(server.calls.last.$2, {'orderId': 'ord_1', 'token': 'tok'});
        final done = await s.cancel(order, t.cancellationId);
        expect(done.confirmedAt, DateTime.utc(2027, 1, 2, 12));
        expect(server.calls.last.$2, {
          'orderId': 'ord_1',
          'token': 'tok',
          'cancellationId': 'ore_1',
        });
      },
    );

    test(
      'a confirm without confirmedAt, or lost, may have cancelled it',
      () async {
        for (final answer in [
          (200, terms),
          (502, <String, Object?>{'error': 'travel-unavailable'}),
        ]) {
          final s = TravelServer({'/v1/travel/flights/cancel/confirm': answer})
              .supply();
          await expectLater(
            s.cancel(order, 'ore_1'),
            throwsA(
              isA<CancelRefused>().having(
                (e) => e.trouble,
                'trouble',
                CancelTrouble.unconfirmed,
              ),
            ),
          );
        }
      },
    );

    test('every refusal becomes its own reason', () async {
      final expected = {
        'booking-off': CancelTrouble.off,
        'travel-off': CancelTrouble.off,
        'not-your-booking': CancelTrouble.notYours,
        'cancel-refused': CancelTrouble.refused,
        'cancel-expired': CancelTrouble.expired,
        'install-cap': CancelTrouble.limit,
        'travel-unavailable': CancelTrouble.offline,
      };
      for (final MapEntry(key: code, value: trouble) in expected.entries) {
        final s = TravelServer({
          '/v1/travel/flights/cancel': (409, {'error': code}),
        }).supply();
        await expectLater(
          s.cancelTerms(order),
          throwsA(
            isA<CancelRefused>().having((e) => e.trouble, 'trouble', trouble),
          ),
          reason: code,
        );
      }
    });
  });

  test(
    'a booking answer without a reference is never shown as booked',
    () async {
      final offer = FlightOffer.fromJson(cheap)!;
      for (final answer in [
        (200, <String, Object?>{'orderId': 'ord_1'}),
        (200, <String, Object?>{'bookingReference': ''}),
        (502, <String, Object?>{'error': 'travel-unavailable'}),
      ]) {
        final s = TravelServer({'/v1/travel/flights/book': answer}).supply();
        await expectLater(
          s.book(offer, [traveler]),
          throwsA(
            isA<FlightRefused>().having(
              (e) => e.trouble,
              'trouble',
              FlightTrouble.unconfirmed,
            ),
          ),
          reason: '$answer',
        );
      }
    },
  );

  test('every refusal the server gives becomes its own reason', () async {
    final expected = {
      'travel-off': FlightTrouble.off,
      'not-configured': FlightTrouble.off,
      'booking-off': FlightTrouble.bookingOff,
      'offer-gone': FlightTrouble.offerGone,
      'price-changed': FlightTrouble.priceChanged,
      'travel-refused': FlightTrouble.refused,
      'documents-required': FlightTrouble.refused,
      'daily-cap': FlightTrouble.limit,
      'install-cap': FlightTrouble.limit,
      'travel-unavailable': FlightTrouble.offline,
      'booking-pending': FlightTrouble.unconfirmed,
    };
    final offer = FlightOffer.fromJson(cheap)!;
    for (final MapEntry(key: code, value: trouble) in expected.entries) {
      final status = switch (code) {
        'offer-gone' || 'price-changed' || 'booking-pending' => 409,
        'travel-refused' || 'documents-required' => 422,
        'daily-cap' || 'install-cap' => 429,
        _ => 503,
      };
      final s = TravelServer({
        '/v1/travel/flights/search': (status, {'error': code}),
        '/v1/travel/flights/book': (status, {'error': code}),
      }).supply();
      await expectLater(
        s.search(search),
        throwsA(isA<FlightRefused>().having((e) => e.trouble, code, trouble)),
      );
      // A booking lost on the way may still exist: never "try again".
      final bookTrouble = trouble == FlightTrouble.offline
          ? FlightTrouble.unconfirmed
          : trouble;
      await expectLater(
        s.book(offer, [traveler]),
        throwsA(
          isA<FlightRefused>().having((e) => e.trouble, code, bookTrouble),
        ),
      );
    }
  });
}
