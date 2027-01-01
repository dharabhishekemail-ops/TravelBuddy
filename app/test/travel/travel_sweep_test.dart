/// GLB-02, UXQ-01 for Lina's booking pages (WP-39): every flight and hotel
/// page renders in every shipped interface language on a 320 pt phone at
/// 1.5x text without overflow or exceptions, right to left in Arabic.
///
/// The test font draws every letter as a full square, about twice as wide as
/// the app's own font, so 1.5x here is harsher than 2x on a phone.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/l10n/ui_locales.g.dart';
import 'package:travelbuddy/travel/flight_screens.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/travel/stays.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';

import '../helpers.dart';
import '../wallet/wallet_test.dart' show MemoryPhotos;
import 'flights_test.dart' show FakeSupply;
import 'stays_test.dart' show FakeStays, moscow;

void main() {
  tearDown(() {
    flightSupply = null;
    staySupply = null;
  });

  for (final ui in kUiLocales) {
    testWidgets('every booking page renders in ${ui.tag} at 320 pt and 1.5x', (
      tester,
    ) async {
      phoneSurface(tester, width: 320, height: 640);
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      final now = DateTime.now();
      final flights = FakeSupply();
      final stays = FakeStays();
      flightSupply = flights;
      staySupply = stays;
      final search = FlightSearch(
        from: const FlightPlace(
          code: 'DAC',
          name: 'Hazrat Shahjalal International Airport',
          city: 'Dhaka',
        ),
        to: const FlightPlace(
          code: 'MOW',
          name: 'Moscow',
          city: 'Moscow',
          isCity: true,
        ),
        date: DateTime(now.year, now.month, now.day + 10),
        returnDate: DateTime(now.year, now.month, now.day + 20),
        adults: 2,
        childAges: const [7],
      );
      final offer = FlightOffer.fromJson(flights.offers[0])!;
      final hotelSearch = StaySearch(
        place: moscow,
        checkIn: search.date,
        checkOut: search.returnDate!,
        adults: 2,
        childAges: const [7],
      );
      final option = StayOption.fromJson(stays.stays[1])!;
      final rooms = await stays.rooms(option.id);
      final room = rooms.rooms.first;
      final quote = await stays.quote('rat_0000FLEX01');

      final pages = <String, Widget>{
        'flight search': FlightSearchScreen(
          date: search.date,
          returnDate: search.returnDate,
          adults: 2,
          childAges: const [7],
        ),
        'flight results': FlightResultsScreen(search: search),
        'flight review': FlightCheckoutScreen(offer: offer, search: search),
        'flight booked': FlightBookedScreen(
          booking: FlightBooking(
            reference: 'RZPNX8',
            orderId: 'ord_1',
            total: offer.total,
            offer: offer,
            test: true,
          ),
        ),
        'hotel search': StaySearchScreen(
          place: moscow,
          checkIn: search.date,
          checkOut: search.returnDate,
          adults: 2,
          childAges: const [7],
        ),
        'hotel results': StayResultsScreen(search: hotelSearch),
        'hotel rooms': StayRoomsScreen(search: hotelSearch, option: option),
        'hotel review': StayCheckoutScreen(
          search: hotelSearch,
          option: option,
          room: room,
          rate: room.rates.first,
        ),
        'hotel paid at the hotel': StayCheckoutScreen(
          search: hotelSearch,
          option: option,
          room: room,
          rate: room.rates[1],
        ),
        'hotel booked': StayBookedScreen(
          booking: StayBooking(
            reference: 'AFE33SE2',
            total: quote.total,
            quote: quote,
            test: true,
          ),
        ),
      };
      for (final MapEntry(key: what, value: page) in pages.entries) {
        // A fresh tree per page: no state carried over.
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(
          TravelBuddyApp(
            settings: await freshSettings({
              'settings.locale': ui.tag,
              'welcome.seen': true,
            }),
            book: await currentBook(),
            medication: await currentMedication(),
            wallet: await WalletBook.load(photos: MemoryPhotos()),
            home: page,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$what in ${ui.tag}');
        final dir = Directionality.of(tester.element(find.byType(Scaffold)));
        expect(
          dir,
          ui.tag == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          reason: '$what direction in ${ui.tag}',
        );
      }
    });
  }
}
