/// Lina books flights (WP-39): what a search, an offer and a booking are,
/// and the one door to the server's travel supply (`/v1/travel/*`).
///
/// Every price comes from the provider's answer as a decimal string in the
/// provider's currency and is shown as it came: the app never rounds,
/// converts or invents one (the never-guess rule).  Payment is the
/// provider's, never an in-app purchase (App Store 3.1.3(e), Play Payments
/// policy: physical goods and services used outside the app).
library;

import '../conversation/worker_client.dart';
import '../wallet/wallet_book.dart' show BookingOrder;

/// An airport or a city as the provider knows it.
class FlightPlace {
  const FlightPlace({
    required this.code,
    required this.name,
    this.city,
    this.country,
    this.isCity = false,
    this.lat,
    this.lng,
  });
  final String code;
  final String name;
  final String? city;
  final String? country;
  final bool isCity;

  /// Where hotels are searched around; null when the provider gave no point.
  final double? lat;
  final double? lng;

  /// "Dhaka (DAC)": what a field shows once chosen.
  String get label {
    final c = city;
    return c == null || c == name ? '$name ($code)' : '$c ($code)';
  }

  static FlightPlace? fromJson(Object? j) {
    if (j is! Map) return null;
    final code = j['code'];
    if (code is! String || !RegExp(r'^[A-Z]{3}$').hasMatch(code)) return null;
    final name = j['name'];
    return FlightPlace(
      code: code,
      name: name is String && name.isNotEmpty ? name : code,
      city: j['city'] is String ? j['city']! as String : null,
      country: j['country'] is String ? j['country']! as String : null,
      isCity: j['type'] == 'city',
      lat: switch (j['lat']) {
        final num v when v >= -90 && v <= 90 => v.toDouble(),
        _ => null,
      },
      lng: switch (j['lng']) {
        final num v when v >= -180 && v <= 180 => v.toDouble(),
        _ => null,
      },
    );
  }
}

/// An amount as the provider wrote it ("320.00") with its currency.
class Money {
  const Money(this.amount, this.currency);
  final String amount;
  final String currency;

  static final _decimal = RegExp(r'^\d{1,9}(\.\d{1,4})?$');

  static Money? fromJson(Object? j) {
    if (j is! Map) return null;
    final a = j['amount'];
    final c = j['currency'];
    if (a is! String || !_decimal.hasMatch(a)) return null;
    if (c is! String || !RegExp(r'^[A-Z]{3}$').hasMatch(c)) return null;
    return Money(a, c);
  }

  /// For sorting only; never shown.
  double get value => double.parse(amount);

  Map<String, Object?> toJson() => {'amount': amount, 'currency': currency};

  @override
  bool operator ==(Object other) =>
      other is Money && other.amount == amount && other.currency == currency;

  @override
  int get hashCode => Object.hash(amount, currency);
}

/// A clock time at an airport, as the provider gives it: local to that
/// airport, without an offset, so it is shown exactly as written.
class FlightClock {
  const FlightClock(this.date, this.hour, this.minute);
  final DateTime date; // the day, as a UTC date with no time
  final int hour;
  final int minute;

  static FlightClock? parse(Object? v) {
    if (v is! String) return null;
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})').firstMatch(v);
    if (m == null) return null;
    return FlightClock(
      DateTime.utc(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!)),
      int.parse(m[4]!),
      int.parse(m[5]!),
    );
  }

  /// For durations' sake when the provider gave none: minutes from the
  /// epoch, as if one time zone.
  int get minutes => date.millisecondsSinceEpoch ~/ 60000 + hour * 60 + minute;

  String get hhmm =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}

/// An ISO 8601 duration such as "PT9H30M" or "P1DT2H", in minutes.
int? isoMinutes(Object? v) {
  if (v is! String) return null;
  final m = RegExp(r'^P(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?)?$').firstMatch(v);
  if (m == null || v == 'P' || v == 'PT') return null;
  int n(int i) => int.tryParse(m[i] ?? '') ?? 0;
  return n(1) * 1440 + n(2) * 60 + n(3);
}

class FlightSegment {
  const FlightSegment({
    required this.carrier,
    required this.flight,
    required this.from,
    required this.to,
    required this.departAt,
    required this.arriveAt,
    this.operatedBy,
    this.minutes,
    this.checkedBags = 0,
    this.carryOnBags = 0,
  });
  final String carrier;
  final String flight;
  final String? operatedBy;
  final FlightPlace from;
  final FlightPlace to;
  final FlightClock departAt;
  final FlightClock arriveAt;
  final int? minutes;
  final int checkedBags;
  final int carryOnBags;
}

class FlightSlice {
  const FlightSlice({
    required this.from,
    required this.to,
    required this.segments,
    this.minutes,
  });
  final FlightPlace from;
  final FlightPlace to;
  final List<FlightSegment> segments;
  final int? minutes;

  FlightClock get departAt => segments.first.departAt;
  FlightClock get arriveAt => segments.last.arriveAt;
  int get stops => segments.length - 1;

  /// Days later than it left, by the airports' own calendars (+1, +2).
  int get dayShift => arriveAt.date.difference(departAt.date).inHours ~/ 24;
}

class FlightOffer {
  const FlightOffer({
    required this.id,
    required this.total,
    required this.airline,
    required this.slices,
    required this.passengers,
    this.tax,
    this.expiresAt,
    this.conditionsUrl,
    this.refundable,
    this.refundPenalty,
    this.changeable,
    this.changePenalty,
    this.documentsRequired = false,
  });
  final String id;
  final Money total;
  final Money? tax;
  final String airline;
  final List<FlightSlice> slices;

  /// The provider's passenger ids with their type ("adult", "child").
  final List<({String id, String type, int? age})> passengers;
  final DateTime? expiresAt;
  final Uri? conditionsUrl;
  final bool? refundable;
  final Money? refundPenalty;
  final bool? changeable;
  final Money? changePenalty;
  final bool documentsRequired;

  int get stops => slices.fold(0, (n, s) => n + s.stops);
  int get minutes => slices.fold(0, (n, s) => n + (s.minutes ?? 0));
  int get checkedBags => slices.first.segments.first.checkedBags;
  int get carryOnBags => slices.first.segments.first.carryOnBags;

  static FlightPlace _place(Object? j) =>
      FlightPlace.fromJson(j) ??
      FlightPlace(
        code: j is Map && j['code'] is String ? j['code']! as String : '',
        name: j is Map && j['name'] is String ? j['name']! as String : '',
        city: j is Map && j['city'] is String ? j['city']! as String : null,
      );

  /// The offer, or null when any part a traveler must see is missing.
  static FlightOffer? fromJson(Object? j) {
    if (j is! Map) return null;
    final id = j['id'];
    final total = Money.fromJson(j['total']);
    final owner = j['owner'];
    if (id is! String || id.isEmpty || total == null || owner is! Map) {
      return null;
    }
    final slices = <FlightSlice>[];
    for (final s in (j['slices'] as List?) ?? const []) {
      if (s is! Map) return null;
      final segments = <FlightSegment>[];
      for (final g in (s['segments'] as List?) ?? const []) {
        if (g is! Map) return null;
        final dep = FlightClock.parse(g['departAt']);
        final arr = FlightClock.parse(g['arriveAt']);
        if (dep == null || arr == null) return null;
        segments.add(
          FlightSegment(
            carrier: g['carrier'] is String ? g['carrier']! as String : '',
            flight: g['flight'] is String ? g['flight']! as String : '',
            operatedBy: g['operatedBy'] is String
                ? g['operatedBy']! as String
                : null,
            from: _place(g['from']),
            to: _place(g['to']),
            departAt: dep,
            arriveAt: arr,
            minutes: isoMinutes(g['duration']),
            checkedBags: g['checkedBags'] is int ? g['checkedBags']! as int : 0,
            carryOnBags: g['carryOnBags'] is int ? g['carryOnBags']! as int : 0,
          ),
        );
      }
      if (segments.isEmpty) return null;
      slices.add(
        FlightSlice(
          from: _place(s['from']),
          to: _place(s['to']),
          segments: segments,
          minutes:
              isoMinutes(s['duration']) ??
              (segments.last.arriveAt.minutes -
                  segments.first.departAt.minutes),
        ),
      );
    }
    if (slices.isEmpty) return null;
    final passengers = [
      for (final p in (j['passengers'] as List?) ?? const [])
        if (p is Map && p['id'] is String)
          (
            id: p['id']! as String,
            type: p['type'] is String ? p['type']! as String : 'adult',
            age: p['age'] is int ? p['age']! as int : null,
          ),
    ];
    if (passengers.isEmpty) return null;
    final url = owner['conditionsUrl'] is String
        ? Uri.tryParse(owner['conditionsUrl']! as String)
        : null;
    return FlightOffer(
      id: id,
      total: total,
      tax: Money.fromJson(j['tax']),
      airline: owner['name'] is String ? owner['name']! as String : '',
      slices: slices,
      passengers: passengers,
      expiresAt: j['expiresAt'] is String
          ? DateTime.tryParse(j['expiresAt']! as String)
          : null,
      conditionsUrl: url != null && url.scheme == 'https' ? url : null,
      refundable: j['refundable'] is bool ? j['refundable']! as bool : null,
      refundPenalty: Money.fromJson(j['refundPenalty']),
      changeable: j['changeable'] is bool ? j['changeable']! as bool : null,
      changePenalty: Money.fromJson(j['changePenalty']),
      documentsRequired: j['documentsRequired'] == true,
    );
  }
}

enum Cabin { economy, premiumEconomy, business, first }

String _cabinWire(Cabin c) => switch (c) {
  Cabin.economy => 'economy',
  Cabin.premiumEconomy => 'premium_economy',
  Cabin.business => 'business',
  Cabin.first => 'first',
};

Cabin? cabinFromWire(String? s) => switch (s) {
  'economy' => Cabin.economy,
  'premium_economy' || 'premiumEconomy' => Cabin.premiumEconomy,
  'business' => Cabin.business,
  'first' => Cabin.first,
  _ => null,
};

class FlightSearch {
  const FlightSearch({
    required this.from,
    required this.to,
    required this.date,
    this.returnDate,
    this.adults = 1,
    this.childAges = const [],
    this.cabin = Cabin.economy,
    this.nonstop = false,
  });
  final FlightPlace from;
  final FlightPlace to;
  final DateTime date;
  final DateTime? returnDate;
  final int adults;
  final List<int> childAges;
  final Cabin cabin;
  final bool nonstop;

  int get travelers => adults + childAges.length;

  static String day(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Map<String, Object?> toJson() => {
    'from': from.code,
    'to': to.code,
    'date': day(date),
    'returnDate': ?(returnDate == null ? null : day(returnDate!)),
    'adults': adults,
    if (childAges.isNotEmpty) 'children': childAges,
    'cabin': _cabinWire(cabin),
    'nonstop': nonstop,
  };
}

class FlightResults {
  const FlightResults(this.offers, {this.test = false});
  final List<FlightOffer> offers;

  /// The provider's test mode: sample fares, nothing booked for real.
  final bool test;
}

/// One traveler as the airline needs them (names as on the passport).
class FlightPassenger {
  const FlightPassenger({
    required this.id,
    required this.title,
    required this.givenName,
    required this.familyName,
    required this.bornOn,
    required this.gender,
    required this.email,
    required this.phone,
  });
  final String id;
  final String title; // mr, ms, mrs, miss, dr
  final String givenName;
  final String familyName;
  final DateTime bornOn;
  final String gender; // the airline's field: m or f
  final String email;
  final String phone;

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'givenName': givenName,
    'familyName': familyName,
    'bornOn': FlightSearch.day(bornOn),
    'gender': gender,
    'email': email,
    'phone': phone,
  };
}

class FlightBooking {
  const FlightBooking({
    required this.reference,
    required this.orderId,
    required this.total,
    required this.offer,
    this.test = false,
    this.cancelToken = '',
  });
  final String reference;
  final String orderId;

  /// Signed by the server for this phone: only this phone can cancel it.
  final String cancelToken;
  final Money total;
  final FlightOffer offer;
  final bool test;
}

/// Why the provider or the server said no, in terms a screen can act on.
enum FlightTrouble {
  /// Switched off, or the server has no provider yet.
  off,

  /// Searching works but booking in the app is not open (no test token).
  bookingOff,

  /// Today's limit for this phone, this network or everyone.
  limit,

  /// No network, or the provider is not answering.
  offline,

  /// The fare was taken or expired: search again.
  offerGone,

  /// The fare changed: the traveler must see the new price.
  priceChanged,

  /// The airline refused the details (or wants passport details).
  refused,

  /// A booking was sent but no answer came back: it may or may not exist.
  /// The traveler is told to check their email before trying again, never
  /// told it failed.
  unconfirmed,
}

class FlightRefused implements Exception {
  const FlightRefused(this.trouble);
  final FlightTrouble trouble;
  @override
  String toString() => 'FlightRefused($trouble)';
}

/// The airline's terms for cancelling an order (AGT-05), as the provider
/// gave them: the refund (null when the fare has none, or it is not known),
/// where it goes, and until when the terms hold.  Confirmed once
/// [confirmedAt] is set.
class CancelTerms {
  const CancelTerms({
    required this.cancellationId,
    this.refund,
    this.refundTo,
    this.credits = 0,
    this.expiresAt,
    this.confirmedAt,
    this.test = false,
  });

  final String cancellationId;
  final Money? refund;

  /// The provider's word: balance, card, original_form_of_payment,
  /// voucher, arc_bsp_cash, awaiting_payment.
  final String? refundTo;

  /// Airline credits issued instead of, or beside, the refund.
  final int credits;
  final DateTime? expiresAt;
  final DateTime? confirmedAt;
  final bool test;

  static CancelTerms? fromJson(Map<String, Object?> j) {
    final id = j['cancellationId'];
    if (id is! String || id.isEmpty) return null;
    DateTime? at(String k) =>
        j[k] is String ? DateTime.tryParse(j[k]! as String) : null;
    return CancelTerms(
      cancellationId: id,
      refund: Money.fromJson(j['refund']),
      refundTo: j['refundTo'] is String ? j['refundTo']! as String : null,
      credits: j['credits'] is int ? j['credits']! as int : 0,
      expiresAt: at('expiresAt'),
      confirmedAt: at('confirmedAt'),
      test: j['test'] == true,
    );
  }
}

/// Why a cancellation did not go through, in terms the Wallet can say.
enum CancelTrouble {
  /// Cancelling in the app is not open (switched off, or no provider).
  off,

  /// The order was made on another phone.
  notYours,

  /// The airline will not cancel it here.
  refused,

  /// The terms ran out: ask again.
  expired,

  /// Today's limit for this phone.
  limit,

  /// No answer; nothing was cancelled.
  offline,

  /// Confirm was sent but no answer came back: it may be cancelled.
  unconfirmed,
}

class CancelRefused implements Exception {
  const CancelRefused(this.trouble);
  final CancelTrouble trouble;
  @override
  String toString() => 'CancelRefused($trouble)';
}

/// The travel supply as the app sees it; the server's in the app, a fake in
/// tests.
abstract interface class FlightSupply {
  /// Booking in the app is open (the server has a provider test token).
  bool get bookingOpen;
  Future<List<FlightPlace>> places(String query);
  Future<FlightResults> search(FlightSearch search);
  Future<FlightOffer> offer(String offerId);
  Future<FlightBooking> book(
    FlightOffer offer,
    List<FlightPassenger> passengers,
  );

  /// The airline's terms for cancelling [order]; nothing is cancelled.
  Future<CancelTerms> cancelTerms(BookingOrder order);

  /// Cancels [order] on the terms [cancellationId] named.
  Future<CancelTerms> cancel(BookingOrder order, String cancellationId);
}

/// Set at start when the server has flights on (main.dart); null otherwise,
/// and the app keeps its hand-off links.  Replaceable in tests.
FlightSupply? flightSupply;

/// The server's travel supply.
class ServerFlightSupply implements FlightSupply {
  ServerFlightSupply(this.worker, {required this.bookingOpen});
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
        'travel-off' || 'not-configured' => FlightTrouble.off,
        'booking-off' => FlightTrouble.bookingOff,
        'offer-gone' => FlightTrouble.offerGone,
        'price-changed' => FlightTrouble.priceChanged,
        // The server has this offer ordered or being ordered already.
        'booking-pending' => FlightTrouble.unconfirmed,
        'travel-refused' ||
        'documents-required' ||
        'bad-travel' => FlightTrouble.refused,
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
        ?FlightPlace.fromJson(p),
    ];
  }

  @override
  Future<FlightResults> search(FlightSearch search) async {
    final j = await _post('/v1/travel/flights/search', search.toJson());
    return FlightResults([
      for (final o in (j['offers'] as List?) ?? const [])
        ?FlightOffer.fromJson(o),
    ], test: j['test'] == true);
  }

  @override
  Future<FlightOffer> offer(String offerId) async {
    final j = await _post('/v1/travel/flights/offer', {'offerId': offerId});
    final o = FlightOffer.fromJson(j['offer']);
    if (o == null) throw const FlightRefused(FlightTrouble.offline);
    return o;
  }

  @override
  Future<FlightBooking> book(
    FlightOffer offer,
    List<FlightPassenger> passengers,
  ) async {
    Map<String, Object?> j;
    try {
      j = await _post('/v1/travel/flights/book', {
        'offerId': offer.id,
        'amount': offer.total.amount,
        'currency': offer.total.currency,
        'passengers': [for (final p in passengers) p.toJson()],
      });
    } on FlightRefused catch (e) {
      // Lost on the way back: the airline may have the booking.
      if (e.trouble == FlightTrouble.offline) {
        throw const FlightRefused(FlightTrouble.unconfirmed);
      }
      rethrow;
    }
    final reference = j['bookingReference'];
    if (reference is! String || reference.isEmpty) {
      // Booked or not is unknown: never shown as booked without a reference.
      throw const FlightRefused(FlightTrouble.unconfirmed);
    }
    return FlightBooking(
      reference: reference,
      orderId: j['orderId'] is String ? j['orderId']! as String : '',
      total: Money.fromJson(j['total']) ?? offer.total,
      offer: FlightOffer.fromJson(j['offer']) ?? offer,
      test: j['test'] == true,
      cancelToken: j['cancelToken'] is String
          ? j['cancelToken']! as String
          : '',
    );
  }

  Future<CancelTerms> _cancelPost(
    String path,
    Map<String, Object?> body, {
    required bool confirming,
  }) async {
    Map<String, Object?> j;
    try {
      j = await worker.post(path, body);
    } on WorkerRefused catch (e) {
      final trouble = switch (e.detail) {
        'travel-off' || 'not-configured' || 'booking-off' => CancelTrouble.off,
        'not-your-booking' => CancelTrouble.notYours,
        'cancel-refused' || 'bad-travel' => CancelTrouble.refused,
        'cancel-expired' => CancelTrouble.expired,
        'daily-cap' || 'install-cap' || 'address-cap' => CancelTrouble.limit,
        _ => CancelTrouble.offline,
      };
      // Lost on the way back while confirming: it may be cancelled.
      throw CancelRefused(
        confirming && trouble == CancelTrouble.offline
            ? CancelTrouble.unconfirmed
            : trouble,
      );
    }
    final terms = CancelTerms.fromJson(j);
    if (terms == null || (confirming && terms.confirmedAt == null)) {
      throw CancelRefused(
        confirming ? CancelTrouble.unconfirmed : CancelTrouble.offline,
      );
    }
    return terms;
  }

  @override
  Future<CancelTerms> cancelTerms(BookingOrder order) => _cancelPost(
    '/v1/travel/flights/cancel',
    {'orderId': order.orderId, 'token': order.token},
    confirming: false,
  );

  @override
  Future<CancelTerms> cancel(BookingOrder order, String cancellationId) =>
      _cancelPost('/v1/travel/flights/cancel/confirm', {
        'orderId': order.orderId,
        'token': order.token,
        'cancellationId': cancellationId,
      }, confirming: true);
}
