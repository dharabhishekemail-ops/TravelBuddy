/// Lina books hotels (WP-39, AGT-04): the traveler's search, the hotels and
/// their rooms and rates as the server's provider gives them, the price
/// checked just before booking, and the booking with its reference.
///
/// Like flights: switched off until the server has the provider's Stays
/// access, bookings only with the provider's test token, and never shown as
/// booked without the hotel's reference.  Paid to the provider, never through
/// the stores (Apple 3.1.3(e), Google Play payments policy).  No hotel
/// photos until the provider's terms for showing them are checked.
library;

import '../conversation/worker_client.dart';
import 'flights.dart';

/// What the traveler asks for.
class StaySearch {
  StaySearch({
    required this.place,
    required this.checkIn,
    required this.checkOut,
    this.rooms = 1,
    this.adults = 1,
    this.childAges = const [],
    this.radiusKm = 5,
  });

  /// A place with a point (lat and lng) to search around.
  final FlightPlace place;
  final DateTime checkIn;
  final DateTime checkOut;
  final int rooms;
  final int adults;
  final List<int> childAges;
  final int radiusKm;

  int get nights => DateTime.utc(
    checkOut.year,
    checkOut.month,
    checkOut.day,
  ).difference(DateTime.utc(checkIn.year, checkIn.month, checkIn.day)).inDays;

  int get guests => adults + childAges.length;

  Map<String, Object?> toJson() => {
    'lat': place.lat,
    'lng': place.lng,
    'radius': radiusKm,
    'checkIn': FlightSearch.day(checkIn),
    'checkOut': FlightSearch.day(checkOut),
    'rooms': rooms,
    'adults': adults,
    if (childAges.isNotEmpty) 'childAges': childAges,
  };
}

String? _s(Object? v) => v is String && v.isNotEmpty ? v : null;
int? _i(Object? v) => v is int ? v : null;
double? _d(Object? v) => v is num ? v.toDouble() : null;
DateTime? _day(Object? v) {
  if (v is! String) return null;
  final d = DateTime.tryParse(v);
  return d == null ? null : DateTime(d.year, d.month, d.day);
}

/// A hotel: where it is and what the provider says about it.
class StayHotel {
  const StayHotel({
    required this.name,
    this.address = '',
    this.stars,
    this.reviewScore,
    this.reviewCount,
    this.countryCode,
    this.checkInAfter,
    this.checkOutBefore,
    this.phone,
  });
  final String name;
  final String address;
  final int? stars;
  final double? reviewScore;
  final int? reviewCount;
  final String? countryCode;

  /// The hotel's own clock times, "14:00".
  final String? checkInAfter;
  final String? checkOutBefore;
  final String? phone;

  static StayHotel? fromJson(Object? j) {
    if (j is! Map) return null;
    final name = _s(j['name']);
    if (name == null) return null;
    final stars = _i(j['stars']);
    final score = _d(j['reviewScore']);
    return StayHotel(
      name: name,
      address: _s(j['address']) ?? '',
      stars: stars != null && stars >= 1 && stars <= 5 ? stars : null,
      reviewScore: score != null && score >= 0 && score <= 10 ? score : null,
      reviewCount: _i(j['reviewCount']),
      countryCode: _s(j['countryCode']),
      checkInAfter: _s(j['checkInAfter']),
      checkOutBefore: _s(j['checkOutBefore']),
      phone: _s(j['phone']),
    );
  }
}

/// One hotel in the results, with its cheapest price for the whole stay.
class StayOption {
  const StayOption({
    required this.id,
    required this.hotel,
    required this.cheapest,
    this.dueAtProperty,
  });
  final String id;
  final StayHotel hotel;

  /// The cheapest rate's total for every night and guest, taxes included.
  final Money cheapest;

  /// Paid at the hotel on top (city tax and the like), when the provider
  /// says so.
  final Money? dueAtProperty;

  static StayOption? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = _s(j['id']);
    final hotel = StayHotel.fromJson(j);
    final cheapest = Money.fromJson(j['cheapest']);
    if (id == null || hotel == null || cheapest == null) return null;
    final due = Money.fromJson(j['dueAtProperty']);
    return StayOption(
      id: id,
      hotel: hotel,
      cheapest: cheapest,
      dueAtProperty: due != null && due.value > 0 ? due : null,
    );
  }
}

/// How much comes back if cancelled before a moment (UTC).
class StayRefund {
  const StayRefund(this.amount, this.before);
  final Money amount;
  final DateTime before;
}

/// Meals included with a rate.
enum StayBoard { roomOnly, breakfast, halfBoard, fullBoard, allInclusive }

StayBoard boardFromWire(String? s) => switch (s) {
  'breakfast' => StayBoard.breakfast,
  'half_board' => StayBoard.halfBoard,
  'full_board' => StayBoard.fullBoard,
  'all_inclusive' => StayBoard.allInclusive,
  _ => StayBoard.roomOnly,
};

class StayRate {
  const StayRate({
    required this.id,
    required this.total,
    this.name,
    this.tax,
    this.dueAtProperty,
    this.board = StayBoard.roomOnly,
    this.bookable = false,
    this.refunds = const [],
    this.conditions = const [],
  });
  final String id;
  final String? name;
  final Money total;
  final Money? tax;
  final Money? dueAtProperty;
  final StayBoard board;

  /// Payable now through the provider, so bookable in the app; other rates
  /// are paid at the hotel and booked with it.
  final bool bookable;
  final List<StayRefund> refunds;
  final List<(String, String)> conditions;

  /// Until when the whole price comes back; null when it never does.
  DateTime? get freeCancellationUntil {
    DateTime? until;
    for (final r in refunds) {
      if (r.amount.value >= total.value &&
          (until == null || r.before.isAfter(until))) {
        until = r.before;
      }
    }
    return until;
  }

  /// Some money back before a moment, but not all.
  bool get partlyRefundable =>
      freeCancellationUntil == null && refunds.isNotEmpty;

  static StayRate? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = _s(j['id']);
    final total = Money.fromJson(j['total']);
    if (id == null || total == null) return null;
    final due = Money.fromJson(j['dueAtProperty']);
    return StayRate(
      id: id,
      name: _s(j['name']),
      total: total,
      tax: Money.fromJson(j['tax']),
      dueAtProperty: due != null && due.value > 0 ? due : null,
      board: boardFromWire(_s(j['board'])),
      bookable: j['bookable'] == true,
      refunds: [
        for (final r in (j['cancellation'] as List?) ?? const [])
          if (r is Map)
            if ((
                  Money.fromJson(r['refund']),
                  DateTime.tryParse('${r['before']}'),
                )
                case (final Money m, final DateTime t))
              StayRefund(m, t.toUtc()),
      ],
      conditions: [
        for (final c in (j['conditions'] as List?) ?? const [])
          if (c is Map && (_s(c['title']) != null || _s(c['text']) != null))
            (_s(c['title']) ?? '', _s(c['text']) ?? ''),
      ],
    );
  }
}

class StayRoom {
  const StayRoom({
    required this.name,
    required this.rates,
    this.beds = const [],
  });
  final String name;
  final List<(String, int)> beds;
  final List<StayRate> rates;

  static StayRoom? fromJson(Object? j) {
    if (j is! Map) return null;
    final rates = [
      for (final r in (j['rates'] as List?) ?? const []) ?StayRate.fromJson(r),
    ];
    if (rates.isEmpty) return null;
    return StayRoom(
      name: _s(j['name']) ?? '',
      beds: [
        for (final b in (j['beds'] as List?) ?? const [])
          if (b is Map && _s(b['type']) != null && _i(b['count']) != null)
            (b['type']! as String, b['count']! as int),
      ],
      rates: rates,
    );
  }
}

/// A hotel's rooms and rates.
class StayRooms {
  const StayRooms(this.stay, this.rooms);
  final StayOption stay;
  final List<StayRoom> rooms;
}

/// A rate priced just before booking.
class StayQuote {
  const StayQuote({
    required this.id,
    required this.total,
    required this.hotel,
    required this.checkIn,
    required this.checkOut,
    this.tax,
    this.dueAtProperty,
    this.rooms = 1,
  });
  final String id;
  final Money total;
  final Money? tax;
  final Money? dueAtProperty;
  final StayHotel hotel;
  final DateTime checkIn;
  final DateTime checkOut;
  final int rooms;

  static StayQuote? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = _s(j['id']);
    final total = Money.fromJson(j['total']);
    final hotel = StayHotel.fromJson(j['hotel']);
    final checkIn = _day(j['checkIn']);
    final checkOut = _day(j['checkOut']);
    if (id == null ||
        total == null ||
        hotel == null ||
        checkIn == null ||
        checkOut == null) {
      return null;
    }
    final due = Money.fromJson(j['dueAtProperty']);
    return StayQuote(
      id: id,
      total: total,
      tax: Money.fromJson(j['tax']),
      dueAtProperty: due != null && due.value > 0 ? due : null,
      hotel: hotel,
      checkIn: checkIn,
      checkOut: checkOut,
      rooms: _i(j['rooms']) ?? 1,
    );
  }
}

class StayGuest {
  const StayGuest(this.givenName, this.familyName);
  final String givenName;
  final String familyName;
  Map<String, Object?> toJson() => {
    'givenName': givenName,
    'familyName': familyName,
  };
}

/// A booking the hotel confirmed, with its reference.
class StayBooking {
  const StayBooking({
    required this.reference,
    required this.total,
    required this.quote,
    this.test = false,
  });
  final String reference;
  final Money total;
  final StayQuote quote;
  final bool test;
}

/// The hotel supply as the app sees it; the server's in the app, a fake in
/// tests.
abstract interface class StaySupply {
  bool get bookingOpen;
  Future<List<FlightPlace>> places(String query);
  Future<({List<StayOption> stays, bool test})> search(StaySearch search);
  Future<StayRooms> rooms(String resultId);
  Future<StayQuote> quote(String rateId);
  Future<StayBooking> book(
    StayQuote quote,
    List<StayGuest> guests, {
    required String email,
    required String phone,
    String requests = '',
  });
}

/// Set at start when the server has hotels on (main.dart); null otherwise,
/// and Find stays keeps its Booking.com hand-off.  Replaceable in tests.
StaySupply? staySupply;

/// The server's hotel supply.
class ServerStaySupply implements StaySupply {
  ServerStaySupply(this.worker, {required this.bookingOpen});
  final WorkerClient worker;
  @override
  final bool bookingOpen;

  Future<Map<String, Object?>> _post(
    String path,
    Map<String, Object?> body,
  ) async {
    try {
      return await worker.post(path, body);
    } on WorkerRefused catch (e) {
      throw FlightRefused(switch (e.detail) {
        'travel-off' || 'stays-off' || 'not-configured' => FlightTrouble.off,
        'booking-off' => FlightTrouble.bookingOff,
        'offer-gone' => FlightTrouble.offerGone,
        'price-changed' => FlightTrouble.priceChanged,
        'booking-pending' => FlightTrouble.unconfirmed,
        'travel-refused' || 'bad-travel' => FlightTrouble.refused,
        'daily-cap' || 'install-cap' || 'address-cap' => FlightTrouble.limit,
        _ => FlightTrouble.offline,
      });
    }
  }

  @override
  Future<List<FlightPlace>> places(String query) async {
    final j = await _post('/v1/travel/places', {'query': query});
    return [
      for (final p in (j['places'] as List?) ?? const [])
        if (FlightPlace.fromJson(p) case final FlightPlace f?
            when f.lat != null && f.lng != null)
          f,
    ];
  }

  @override
  Future<({List<StayOption> stays, bool test})> search(StaySearch s) async {
    final j = await _post('/v1/travel/stays/search', s.toJson());
    return (
      stays: [
        for (final o in (j['stays'] as List?) ?? const [])
          ?StayOption.fromJson(o),
      ],
      test: j['test'] == true,
    );
  }

  @override
  Future<StayRooms> rooms(String resultId) async {
    final j = await _post('/v1/travel/stays/rates', {'resultId': resultId});
    final stay = StayOption.fromJson(j['stay']);
    if (stay == null) throw const FlightRefused(FlightTrouble.offline);
    return StayRooms(stay, [
      for (final r in (j['rooms'] as List?) ?? const []) ?StayRoom.fromJson(r),
    ]);
  }

  @override
  Future<StayQuote> quote(String rateId) async {
    final j = await _post('/v1/travel/stays/quote', {'rateId': rateId});
    final q = StayQuote.fromJson(j['quote']);
    if (q == null) throw const FlightRefused(FlightTrouble.offline);
    return q;
  }

  @override
  Future<StayBooking> book(
    StayQuote quote,
    List<StayGuest> guests, {
    required String email,
    required String phone,
    String requests = '',
  }) async {
    Map<String, Object?> j;
    try {
      j = await _post('/v1/travel/stays/book', {
        'quoteId': quote.id,
        'amount': quote.total.amount,
        'currency': quote.total.currency,
        'guests': [for (final g in guests) g.toJson()],
        'email': email,
        'phone': phone,
        if (requests.isNotEmpty) 'requests': requests,
      });
    } on FlightRefused catch (e) {
      // Lost on the way back: the hotel may have the booking.
      if (e.trouble == FlightTrouble.offline) {
        throw const FlightRefused(FlightTrouble.unconfirmed);
      }
      rethrow;
    }
    final reference = j['bookingReference'];
    if (reference is! String || reference.isEmpty) {
      // Accepted but not confirmed yet, or unknown: never shown as booked.
      throw const FlightRefused(FlightTrouble.unconfirmed);
    }
    return StayBooking(
      reference: reference,
      total: Money.fromJson(j['total']) ?? quote.total,
      quote: StayQuote.fromJson(j['quote']) ?? quote,
      test: j['test'] == true,
    );
  }
}
