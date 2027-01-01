// The app's side of the server's hotel routes: what it sends, and how every
// answer the server can give becomes a hotel, a booking or a plain reason.

import 'package:flutter_test/flutter_test.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/travel/stays.dart';

import '../helpers.dart';
import 'server_flights_test.dart' show TravelServer;
import 'stays_test.dart' show FakeStays, hotelJson, moscow, rateJson;

ServerStaySupply staysFrom(TravelServer server, {bool bookingOpen = true}) =>
    ServerStaySupply(
      WorkerClient(Uri.parse('https://travelbuddy.test'), send: server.send),
      bookingOpen: bookingOpen,
    );

void main() {
  setUp(() async => freshSettings());

  final hotel = hotelJson('srr_0000CHEAP1', 'Hotel Tverskaya', '300.00');
  final quoteJson = {
    'id': 'quo_0000QUOTE1',
    'total': {'amount': '360.00', 'currency': 'USD'},
    'checkIn': '2030-01-10',
    'checkOut': '2030-01-13',
    'hotel': hotel,
  };
  final search = StaySearch(
    place: moscow,
    checkIn: DateTime(2030, 1, 10),
    checkOut: DateTime(2030, 1, 13),
    adults: 2,
    childAges: const [7],
  );
  const guest = StayGuest('Nusrat', 'Jahan');

  test(
    'places, hotels, rooms and the price check come back as shown',
    () async {
      final server = TravelServer({
        '/v1/travel/places': (
          200,
          {
            'places': [
              {'code': 'MOW', 'name': 'Moscow', 'lat': 55.75, 'lng': 37.62},
              {'code': 'XXX', 'name': 'No point'},
            ],
          },
        ),
        '/v1/travel/stays/search': (
          200,
          {
            'stays': [
              hotel,
              {'id': 'broken'},
            ],
            'test': true,
          },
        ),
        '/v1/travel/stays/rates': (
          200,
          {
            'stay': hotel,
            'rooms': [
              {
                'name': 'Double room',
                'rates': [rateJson('rat_0000FLEX01', '360.00')],
              },
              {'name': 'no rates', 'rates': []},
            ],
          },
        ),
        '/v1/travel/stays/quote': (200, {'quote': quoteJson}),
      });
      final s = staysFrom(server);
      expect((await s.places('mos')).single.code, 'MOW');
      final found = await s.search(search);
      expect(found.stays.single.hotel.name, 'Hotel Tverskaya');
      expect(found.test, isTrue);
      final sent = server.calls.firstWhere(
        (c) => c.$1 == '/v1/travel/stays/search',
      );
      expect(sent.$2['lat'], 55.75);
      expect(sent.$2['adults'], 2);
      expect(sent.$2['childAges'], [7]);
      final rooms = await s.rooms('srr_0000CHEAP1');
      expect(rooms.rooms.single.rates.single.id, 'rat_0000FLEX01');
      final q = await s.quote('rat_0000FLEX01');
      expect(q.total, const Money('360.00', 'USD'));
    },
  );

  test('a booking at the checked price gives the reference', () async {
    final server = TravelServer({
      // The server answers 200; Duffel's own 201 stays on the server.
      '/v1/travel/stays/book': (
        200,
        {
          'bookingReference': 'AFE33SE2',
          'total': {'amount': '360.00', 'currency': 'USD'},
          'quote': quoteJson,
          'test': true,
        },
      ),
    });
    final q = StayQuote.fromJson(quoteJson)!;
    final done = await staysFrom(server).book(
      q,
      [guest],
      email: 'n@example.com',
      phone: '+8801711000000',
      requests: 'A quiet room',
    );
    expect(done.reference, 'AFE33SE2');
    expect(done.test, isTrue);
    final sent = server.calls.single.$2;
    expect(sent['quoteId'], 'quo_0000QUOTE1');
    expect(sent['amount'], '360.00');
    expect(sent['guests'], [
      {'givenName': 'Nusrat', 'familyName': 'Jahan'},
    ]);
    expect(sent['requests'], 'A quiet room');
    expect(sent.containsKey('payment'), isFalse);

    // No requests: none sent.
    await staysFrom(server)
        .book(q, [guest], email: 'n@example.com', phone: '+8801711000000');
    expect(server.calls.last.$2.containsKey('requests'), isFalse);
  });

  test('an answer without a reference is never shown as booked', () async {
    final q = StayQuote.fromJson(quoteJson)!;
    for (final answer in <(int, Object)>[
      (202, {'status': 'pending'}),
      (200, {'bookingReference': ''}),
      (502, {'error': 'travel-unavailable'}),
    ]) {
      final server = TravelServer({'/v1/travel/stays/book': answer});
      await expectLater(
        staysFrom(server)
            .book(q, [guest], email: 'n@example.com', phone: '+8801711000000'),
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
  });

  test('every refusal becomes a plain reason', () async {
    final q = StayQuote.fromJson(quoteJson)!;
    for (final (code, want) in [
      ('stays-off', FlightTrouble.off),
      ('travel-off', FlightTrouble.off),
      ('booking-off', FlightTrouble.bookingOff),
      ('offer-gone', FlightTrouble.offerGone),
      ('price-changed', FlightTrouble.priceChanged),
      ('booking-pending', FlightTrouble.unconfirmed),
      ('bad-travel', FlightTrouble.refused),
      ('daily-cap', FlightTrouble.limit),
    ]) {
      final status = switch (code) {
        'offer-gone' || 'price-changed' || 'booking-pending' => 409,
        'bad-travel' => 400,
        'daily-cap' => 429,
        _ => 503,
      };
      final server = TravelServer({
        '/v1/travel/stays/search': (status, {'error': code}),
        '/v1/travel/stays/book': (status, {'error': code}),
      });
      final s = staysFrom(server);
      Matcher refused(FlightTrouble t) =>
          throwsA(isA<FlightRefused>().having((e) => e.trouble, 'trouble', t));
      await expectLater(s.search(search), refused(want), reason: code);
      await expectLater(
        s.book(q, [guest], email: 'n@example.com', phone: '+8801711000000'),
        refused(want),
        reason: code,
      );
    }
    // A broken answer for rooms or the price check is an outage.
    final broken = staysFrom(
      TravelServer({
        '/v1/travel/stays/rates': (200, {'stay': 'nope'}),
        '/v1/travel/stays/quote': (200, {'quote': 'nope'}),
      }),
    );
    await expectLater(broken.rooms('srr_1'), throwsA(isA<FlightRefused>()));
    await expectLater(broken.quote('rat_1'), throwsA(isA<FlightRefused>()));
  });

  test('the stand-in and the server agree on a hotel\'s shape', () {
    for (final j in FakeStays().stays) {
      expect(StayOption.fromJson(j), isNotNull);
    }
  });
}
