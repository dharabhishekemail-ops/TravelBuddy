/// Lina's flight abilities (WP-39, HUM-03): she searches and opens a fare's
/// review with the same screens the traveler uses.  Booking itself has no
/// action: only the traveler's tap on "Book" books, after they have seen the
/// full price and filled in the names.
library;

import '../core/action_registry.dart';
import 'flight_screens.dart' show flightState;
import 'flights.dart';

/// The facts Lina may speak about one fare: numbers exactly as the provider
/// gave them, so what she says is what the screen shows.
Map<String, Object?> offerFacts(FlightOffer o) => {
  'offerId': o.id,
  'airline': o.airline,
  'total': o.total.amount,
  'currency': o.total.currency,
  'stops': o.stops,
  'minutes': o.minutes,
  'departs': [for (final s in o.slices) '${s.from.code} ${s.departAt.hhmm}'],
  'arrives': [
    for (final s in o.slices)
      '${s.to.code} ${s.arriveAt.hhmm}${s.dayShift > 0 ? ' +${s.dayShift}' : ''}',
  ],
  'checkedBags': o.checkedBags,
  'refundable': ?o.refundable,
};

DateTime? _date(String? s) {
  if (s == null) return null;
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(s);
  if (m == null) throw ArgumentError.value(s, 'date', 'yyyy-mm-dd');
  return DateTime(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
}

Future<FlightPlace> _place(FlightSupply supply, String code) async {
  final c = code.trim().toUpperCase();
  if (!RegExp(r'^[A-Z]{3}$').hasMatch(c)) {
    throw ArgumentError.value(code, 'code', 'a three-letter IATA code');
  }
  try {
    for (final p in await supply.places(c)) {
      if (p.code == c) return p;
    }
  } on FlightRefused {
    // The code alone still searches.
  }
  return FlightPlace(code: c, name: c);
}

const _off = {
  'available': false,
  'reason': 'flight search in the app is not available',
  'instead': 'trip.bookingLinks opens Google Flights with the trip filled in',
};

List<AppAction> flightActions() => [
  AppAction(
    ActionSpec(
      name: 'flights.search',
      description:
          'Searches real flight fares from the airlines and shows them on '
          'screen, cheapest first.  Use IATA codes (city codes such as LON '
          'or TYO search every airport of the city).  Speak only the prices, '
          'times and airlines in the result; never estimate a fare.  When '
          'available is false, offer trip.bookingLinks instead.',
      risk: ActionRisk.look,
      params: [
        const ParamSpec(
          'from',
          ParamKind.text,
          'Where from: an IATA airport or city code, e.g. DAC.',
          required: true,
        ),
        const ParamSpec(
          'to',
          ParamKind.text,
          'Where to: an IATA airport or city code, e.g. MOW.',
          required: true,
        ),
        const ParamSpec(
          'date',
          ParamKind.date,
          'Departure date.',
          required: true,
        ),
        const ParamSpec('returnDate', ParamKind.date, 'Return date, if any.'),
        const ParamSpec('adults', ParamKind.number, 'Adults, 1-9; default 1.'),
        const ParamSpec(
          'childAges',
          ParamKind.textList,
          'Each child\'s age in years, e.g. ["7", "1"].',
        ),
        ParamSpec(
          'cabin',
          ParamKind.choice,
          'Cabin; economy if not said.',
          choices: [for (final c in Cabin.values) c.name],
        ),
        const ParamSpec('nonstop', ParamKind.flag, 'Only nonstop flights.'),
      ],
    ),
    (a) async {
      final supply = flightSupply;
      if (supply == null) return const ActionResult(facts: _off);
      final date = _date(a.get<String>('date'))!;
      final back = _date(a.get<String>('returnDate'));
      final adults = (a.get<num>('adults') ?? 1).toInt();
      if (adults < 1 || adults > 9) {
        throw ArgumentError.value(adults, 'adults', '1-9');
      }
      final ages = [
        for (final s in a.get<List<Object?>>('childAges') ?? const [])
          int.parse('$s'),
      ];
      if (ages.any((x) => x < 0 || x > 17) || adults + ages.length > 9) {
        throw ArgumentError.value(ages, 'childAges', 'ages 0-17, 9 in all');
      }
      final search = FlightSearch(
        from: await _place(supply, a.get<String>('from')!),
        to: await _place(supply, a.get<String>('to')!),
        date: date,
        returnDate: back,
        adults: adults,
        childAges: ages,
        cabin: Cabin.values.byName(a.get<String>('cabin') ?? 'economy'),
        nonstop: a.get<bool>('nonstop') ?? false,
      );
      final FlightResults found;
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
      flightState.set(search, found);
      final offers = found.offers;
      return ActionResult(
        facts: {
          'available': true,
          'count': offers.length,
          if (found.test) 'testMode': 'sample fares; nothing real is booked',
          'cheapest': [for (final o in offers.take(3)) offerFacts(o)],
        },
        show: const Presentation(AppScreen.flights),
      );
    },
  ),
  AppAction(
    ActionSpec(
      name: 'booking.prepare',
      description:
          'Opens the review of one fare from the last flight search: the '
          'price checked again with the airline, the bags and rules, and the '
          'form for the travelers\' names.  Only the traveler\'s tap on Book '
          'books it; never say it is booked.',
      risk: ActionRisk.look,
      params: [
        const ParamSpec(
          'offerId',
          ParamKind.text,
          'The offerId from flights.search.',
          required: true,
        ),
      ],
    ),
    (a) async {
      final id = a.get<String>('offerId')!;
      final offer = flightState.offer(id);
      if (offer == null || flightState.search == null) {
        return const ActionResult(
          facts: {
            'found': false,
            'reason': 'not in the last search; search again',
          },
        );
      }
      return ActionResult(
        facts: {'found': true, ...offerFacts(offer)},
        show: Presentation(AppScreen.flightOffer, id: id),
      );
    },
  ),
];
