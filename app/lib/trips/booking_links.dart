/// Hand-off links (WP-39 phase 1, AGT-04 hand-off form): plain links that open
/// the provider's own site with the trip filled in.  TravelBuddy shows none of
/// their listings or prices, so no partnership is needed (Apple 5.2.2, Google
/// Play intellectual property policy); the traveler searches, books and pays
/// there (Apple 3.1.3(e): travel is never an in-app purchase).
///
/// Link formats: Google Flights' natural-language `q` search and Booking.com's
/// search-results parameters (`ss`, `checkin`, `checkout`, `group_adults`,
/// `no_rooms`), both public, unsigned URLs.  To be tried on real phones before
/// a store release, as the plan says.
library;

import 'models.dart';

/// Where a hand-off goes.
enum BookingKind { flights, stays }

/// The two links for [trip].  [where] is the place to search for (the trip's
/// place, else its country's name); [travelers] how many people go;
/// [language] the app's language (BCP 47) for the provider's pages;
/// [currency] the traveler's own currency (ISO 4217) for the prices, so a
/// traveler from Dhaka sees taka, not the site's guess (journey simulation,
/// 29-Dec-2026; `curr`, `selected_currency` and `lang` are the sites' public
/// URL parameters, to be checked on the phones with the rest).
({Uri flights, Uri stays}) bookingLinks(
  Trip trip, {
  required String where,
  required int travelers,
  String? language,
  String? currency,
}) {
  final start = trip.start;
  final end = trip.end;
  final hl = language?.split(RegExp('[-_]')).first;
  // Google Flights reads a sentence; it starts from the phone's own location.
  final q = StringBuffer('Flights to $where');
  if (start != null && end != null) {
    q.write(' on $start through $end');
  }
  final flights = Uri.https('www.google.com', '/travel/flights', {
    'q': q.toString(),
    'hl': ?hl,
    'curr': ?currency,
  });
  // A stay needs at least one night: a one-day trip checks out the next day.
  final checkout = start != null && end != null && end == start
      ? CalendarDate.fromDateTime(
          DateTime.utc(end.year, end.month, end.day + 1),
        )
      : end;
  final stays = Uri.https('www.booking.com', '/searchresults.html', {
    'ss': where,
    if (start != null && checkout != null) ...{
      'checkin': '$start',
      'checkout': '$checkout',
    },
    'group_adults': '${travelers < 1 ? 1 : travelers}',
    'no_rooms': '1',
    'lang': ?hl,
    'selected_currency': ?currency,
  });
  return (flights: flights, stays: stays);
}

/// The place a trip's hand-off searches for: its place, else its country's
/// English name from [countryName], else the country code.
String bookingPlace(Trip trip, String? countryName) {
  final place = trip.place?.trim() ?? '';
  if (place.isNotEmpty) return place;
  return countryName ?? trip.destination;
}
