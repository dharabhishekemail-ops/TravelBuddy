/// Lina's hotel abilities (WP-39, HUM-03): she searches hotels and opens one
/// hotel's rooms with the same pages the traveler uses.  Booking has no
/// action: only the traveler's tap on "Book" books, after they have seen the
/// full price and the cancellation terms and entered the guest's name.
library;

import '../core/action_registry.dart';
import 'flight_screens.dart' show stayState;
import 'flights.dart';
import 'stays.dart';

/// The facts Lina may speak about one hotel: exactly what the screen shows.
Map<String, Object?> stayFacts(StayOption o) => {
  'stayId': o.id,
  'name': o.hotel.name,
  'stars': ?o.hotel.stars,
  'reviewScore': ?o.hotel.reviewScore,
  'address': o.hotel.address,
  'total': o.cheapest.amount,
  'currency': o.cheapest.currency,
  'forWholeStay': true,
  if (o.dueAtProperty case final d?) 'plusAtHotel': d.amount,
};

DateTime _date(String? s, String name) {
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(s ?? '');
  if (m == null) throw ArgumentError.value(s, name, 'yyyy-mm-dd');
  return DateTime(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
}

const _off = {
  'available': false,
  'reason': 'hotel search in the app is not available',
  'instead': 'trip.bookingLinks opens Booking.com with the trip filled in',
};

List<AppAction> stayActions() => [
  AppAction(
    const ActionSpec(
      name: 'stays.search',
      description:
          'Searches real hotel prices around a city or airport and shows '
          'them on screen, cheapest first.  Prices are for the whole stay, '
          'taxes included.  Speak only the names and prices in the result; '
          'never estimate a price.  When available is false, offer '
          'trip.bookingLinks instead.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'place',
          ParamKind.text,
          'A city or airport name or IATA code, e.g. "Moscow" or MOW.',
          required: true,
        ),
        ParamSpec('checkIn', ParamKind.date, 'Check-in date.', required: true),
        ParamSpec(
          'checkOut',
          ParamKind.date,
          'Check-out date.',
          required: true,
        ),
        ParamSpec('adults', ParamKind.number, 'Adults, 1-8; default 1.'),
        ParamSpec(
          'childAges',
          ParamKind.textList,
          'Each child\'s age in years, e.g. ["7", "4"].',
        ),
        ParamSpec('rooms', ParamKind.number, 'Rooms, 1-4; default 1.'),
      ],
    ),
    (a) async {
      final supply = staySupply;
      if (supply == null) return const ActionResult(facts: _off);
      final checkIn = _date(a.get<String>('checkIn'), 'checkIn');
      final checkOut = _date(a.get<String>('checkOut'), 'checkOut');
      if (!checkOut.isAfter(checkIn) ||
          checkOut.difference(checkIn).inDays > 30) {
        throw ArgumentError.value(checkOut, 'checkOut', '1-30 nights');
      }
      final adults = (a.get<num>('adults') ?? 1).toInt();
      final rooms = (a.get<num>('rooms') ?? 1).toInt();
      if (adults < 1 ||
          adults > 8 ||
          rooms < 1 ||
          rooms > 4 ||
          rooms > adults) {
        throw ArgumentError.value(adults, 'adults', '1-8, at least one a room');
      }
      final ages = [
        for (final s in a.get<List<Object?>>('childAges') ?? const [])
          int.parse('$s'),
      ];
      if (ages.length > 6 || ages.any((x) => x < 0 || x > 17)) {
        throw ArgumentError.value(ages, 'childAges', 'up to 6, ages 0-17');
      }
      final query = a.get<String>('place')!.trim();
      final List<FlightPlace> places;
      try {
        places = await supply.places(query);
      } on FlightRefused catch (e) {
        return ActionResult(
          facts: {'available': false, 'reason': e.trouble.name},
        );
      }
      if (places.isEmpty) {
        return ActionResult(
          facts: {
            'available': true,
            'found': false,
            'reason': 'no city or airport called "$query"',
          },
        );
      }
      final exact = places.where((p) => p.code == query.toUpperCase());
      final search = StaySearch(
        place: exact.isNotEmpty ? exact.first : places.first,
        checkIn: checkIn,
        checkOut: checkOut,
        rooms: rooms,
        adults: adults,
        childAges: ages,
      );
      final ({List<StayOption> stays, bool test}) found;
      try {
        found = await supply.search(search);
      } on FlightRefused catch (e) {
        return ActionResult(
          facts: {
            'available': false,
            'reason': e.trouble.name,
            if (e.trouble == FlightTrouble.off) 'instead': _off['instead'],
          },
        );
      }
      stayState.set(search, found.stays, found.test);
      return ActionResult(
        facts: {
          'available': true,
          'place': search.place.label,
          'nights': search.nights,
          'count': found.stays.length,
          if (found.test) 'testMode': 'sample hotels; nothing real is booked',
          'cheapest': [for (final o in found.stays.take(3)) stayFacts(o)],
        },
        show: const Presentation(AppScreen.stays),
      );
    },
  ),
  AppAction(
    const ActionSpec(
      name: 'stays.rooms',
      description:
          'Opens one hotel from the last hotel search with its rooms, meals '
          'and cancellation terms.  Only the traveler\'s tap on Book books; '
          'never say it is booked.',
      risk: ActionRisk.look,
      params: [
        ParamSpec(
          'stayId',
          ParamKind.text,
          'The stayId from stays.search.',
          required: true,
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('stayId')!;
      final o = stayState.option(id);
      if (o == null || stayState.search == null) {
        return const ActionResult(
          facts: {
            'found': false,
            'reason': 'not in the last search; search again',
          },
        );
      }
      return ActionResult(
        facts: {'found': true, ...stayFacts(o)},
        show: Presentation(AppScreen.stayRooms, id: id),
      );
    },
  ),
];
