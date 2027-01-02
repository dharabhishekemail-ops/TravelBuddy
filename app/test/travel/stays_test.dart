/// Lina books hotels (WP-39): a family's whole journey through the real
/// pages with a stand-in for the server's hotel provider: choose the city,
/// dates and guests, compare hotels, open one, pick a room and rate, review
/// the price checked again with the hotel and its cancellation terms, enter
/// the guest, book, keep it in the Wallet; and every way it can go wrong
/// (off, a limit, a rate gone or re-priced, a booking not yet confirmed, a
/// rate paid at the hotel).
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/l10n/app_localizations.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/screens/trip_screen.dart' show openBookingLink;
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/travel/flight_screens.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/travel/stays.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';

import '../helpers.dart';
import '../wallet/wallet_test.dart' show MemoryPhotos;
import 'flights_test.dart' show FakeSupply;

DateTime _inDays(int n) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day + n);
}

const moscow = FlightPlace(
  code: 'MOW',
  name: 'Moscow',
  city: 'Moscow',
  country: 'RU',
  isCity: true,
  lat: 55.75,
  lng: 37.62,
);

/// One hotel in the server's shape (worker/src/travel.js normalizeStay).
Map<String, Object?> hotelJson(
  String id,
  String name,
  String amount, {
  int? stars = 4,
  double? score = 8.8,
}) => {
  'id': id,
  'name': name,
  'stars': stars,
  'reviewScore': score,
  'reviewCount': 312,
  'address': '12 Tverskaya St, Moscow, 125009',
  'countryCode': 'RU',
  'checkInAfter': '14:00',
  'checkOutBefore': '12:00',
  'phone': '+74950000000',
  'cheapest': {'amount': amount, 'currency': 'USD'},
  'dueAtProperty': {'amount': '5.00', 'currency': 'USD'},
};

Map<String, Object?> rateJson(
  String id,
  String amount, {
  bool bookable = true,
  String board = 'breakfast',
  List<Map<String, Object?>>? cancellation,
}) => {
  'id': id,
  'total': {'amount': amount, 'currency': 'USD'},
  'tax': {'amount': '20.00', 'currency': 'USD'},
  'dueAtProperty': {'amount': '5.00', 'currency': 'USD'},
  'board': board,
  'bookable': bookable,
  'cancellation':
      cancellation ??
      [
        {
          'refund': {'amount': amount, 'currency': 'USD'},
          'before': DateTime.now()
              .toUtc()
              .add(const Duration(days: 8))
              .toIso8601String(),
        },
      ],
  'conditions': [
    {'title': 'City tax', 'text': 'Paid at the hotel.'},
  ],
};

class FakeStays implements StaySupply {
  FakeStays({this.bookingOpen = true, this.test = true});
  @override
  bool bookingOpen;
  bool test;
  FlightTrouble? searchFails;
  FlightTrouble? quoteFails;
  FlightTrouble? bookFails;
  String? priceNow;
  final searches = <StaySearch>[];
  final booked = <(StayQuote, List<StayGuest>, String, String, String)>[];

  final stays = [
    hotelJson('srr_0000DEAR01', 'Grand Moskva', '520.00', stars: 5, score: 9.4),
    hotelJson('srr_0000CHEAP1', 'Hotel Tverskaya', '300.00'),
  ];

  @override
  Future<List<FlightPlace>> places(String query) async =>
      query.toLowerCase().startsWith('mo') || query == 'MOW'
      ? [moscow]
      : const [];

  @override
  Future<({List<StayOption> stays, bool test})> search(StaySearch s) async {
    searches.add(s);
    if (searchFails case final t?) throw FlightRefused(t);
    final found = [for (final j in stays) StayOption.fromJson(j)!]
      ..sort((a, b) => a.cheapest.value.compareTo(b.cheapest.value));
    return (stays: found, test: test);
  }

  @override
  Future<StayRooms> rooms(String resultId) async => StayRooms(
    StayOption.fromJson(stays.firstWhere((j) => j['id'] == resultId))!,
    [
      StayRoom.fromJson({
        'name': 'Double room',
        'beds': [
          {'type': 'double', 'count': 1},
        ],
        'rates': [
          rateJson('rat_0000FLEX01', '360.00'),
          rateJson('rat_0000HOTEL9', '300.00', bookable: false),
        ],
      })!,
      StayRoom.fromJson({
        'name': 'Twin room',
        'rates': [
          rateJson(
            'rat_0000TWIN01',
            '340.00',
            board: 'room_only',
            cancellation: const [],
          ),
        ],
      })!,
    ],
  );

  @override
  Future<StayQuote> quote(String rateId) async {
    if (quoteFails case final t?) throw FlightRefused(t);
    return StayQuote.fromJson({
      'id': 'quo_0000QUOTE1',
      'total': {'amount': priceNow ?? '360.00', 'currency': 'USD'},
      'tax': {'amount': '20.00', 'currency': 'USD'},
      'dueAtProperty': {'amount': '5.00', 'currency': 'USD'},
      'checkIn': FlightSearch.day(_inDays(10)),
      'checkOut': FlightSearch.day(_inDays(13)),
      'hotel': stays[1],
    })!;
  }

  @override
  Future<StayBooking> book(
    StayQuote quote,
    List<StayGuest> guests, {
    required String email,
    required String phone,
    String requests = '',
  }) async {
    if (bookFails case final t?) throw FlightRefused(t);
    booked.add((quote, guests, email, phone, requests));
    return StayBooking(
      reference: 'AFE33SE2',
      total: quote.total,
      quote: quote,
      test: test,
    );
  }
}

void main() {
  late FakeStays supply;
  final opened = <Uri>[];
  final original = openBookingLink;
  setUp(() {
    supply = FakeStays();
    staySupply = supply;
    stayState.set(
      StaySearch(place: moscow, checkIn: _inDays(1), checkOut: _inDays(2)),
      const [],
      false,
    );
    stayState.search = null;
    opened.clear();
    openBookingLink = (uri) async {
      opened.add(uri);
      return true;
    };
  });
  tearDown(() {
    staySupply = null;
    openBookingLink = original;
  });

  Future<(WalletBook, ActionRegistry)> app(
    WidgetTester tester, {
    Widget? home,
    double width = 402,
    Future<void> Function()? before,
  }) async {
    phoneSurface(tester, width: width);
    final settings = await freshSettings({'welcome.seen': true});
    await before?.call();
    final wallet = await WalletBook.load(photos: MemoryPhotos());
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
        wallet: wallet,
        home: home,
      ),
    );
    await tester.pumpAndSettle();
    final ctx = tester.element(
      find.byType(home == null ? HomeShell : home.runtimeType),
    );
    return (wallet, ActionScope.of(ctx));
  }

  /// Scrolls the page until [key] is built and on screen (the lists build
  /// lazily, so far rows do not exist until scrolled to).
  Future<void> show(WidgetTester tester, Key key) async {
    final page = find.byType(Scrollable).first;
    if (find.byKey(key).evaluate().isEmpty) {
      // Down first, then back up: a row above was let go once passed.
      final pos = tester.state<ScrollableState>(page).position;
      final start = pos.pixels;
      while (find.byKey(key).evaluate().isEmpty &&
          pos.pixels < pos.maxScrollExtent) {
        await tester.drag(page, const Offset(0, -300));
        await tester.pumpAndSettle();
      }
      if (find.byKey(key).evaluate().isEmpty) pos.jumpTo(start);
      while (find.byKey(key).evaluate().isEmpty && pos.pixels > 0) {
        await tester.drag(page, const Offset(0, 300));
        await tester.pumpAndSettle();
      }
    }
    await tester.ensureVisible(find.byKey(key));
    await tester.pumpAndSettle();
  }

  StaySearch family() => StaySearch(
    place: moscow,
    checkIn: _inDays(10),
    checkOut: _inDays(13),
    adults: 2,
    childAges: const [7],
  );

  testWidgets(
    'a family from Dhaka books a hotel in Moscow end to end, and it lands in '
    'the Wallet',
    (tester) async {
      final (wallet, _) = await app(
        tester,
        home: StaySearchScreen(
          placeQuery: 'Moscow',
          checkIn: _inDays(10),
          checkOut: _inDays(13),
          adults: 2,
          childAges: const [7],
        ),
      );
      // The trip's city, dates and party are filled in.
      expect(find.text('Moscow'), findsOneWidget);
      expect(find.text('3 nights'), findsOneWidget);
      expect(find.byKey(const Key('stays-child-0')), findsOneWidget);
      expect(find.byKey(const Key('stays-adults-count')), findsOneWidget);
      await tester.tap(find.byKey(const Key('stays-search')));
      await tester.pumpAndSettle();

      // Cheapest first, the whole stay's price, the test notice.
      final s = supply.searches.single;
      expect(s.adults, 2);
      expect(s.childAges, [7]);
      expect(s.toJson()['lat'], 55.75);
      expect(find.byKey(const Key('stays-test-mode')), findsOneWidget);
      final cheap = tester.getTopLeft(
        find.byKey(const Key('stay-srr_0000CHEAP1')),
      );
      final dear = tester.getTopLeft(
        find.byKey(const Key('stay-srr_0000DEAR01')),
      );
      expect(cheap.dy, lessThan(dear.dy));
      expect(find.text(r'$300.00'), findsOneWidget);
      expect(
        find.textContaining('Total for 3 nights, taxes included'),
        findsNWidgets(2),
      );
      // Best rated puts the 9.4 first.
      await tester.tap(find.byKey(const Key('stays-sort-rating')));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.byKey(const Key('stay-srr_0000DEAR01'))).dy,
        lessThan(
          tester.getTopLeft(find.byKey(const Key('stay-srr_0000CHEAP1'))).dy,
        ),
      );
      await show(tester, const Key('stay-srr_0000CHEAP1'));
      await tester.tap(find.byKey(const Key('stay-srr_0000CHEAP1')));
      await tester.pumpAndSettle();

      // Rooms and rates: meals, cancellation, pay-at-hotel rates marked.
      expect(find.byKey(const Key('stays-hotel-name')), findsOneWidget);
      expect(
        find.text('Check-in from 14:00\u00A0· Check-out by 12:00'),
        findsOneWidget,
      );
      expect(find.text('Breakfast included'), findsWidgets);
      await show(tester, const Key('stay-refund-rat_0000TWIN01'));
      expect(find.text('Non-refundable'), findsOneWidget);
      expect(find.text('Pay at the hotel'), findsOneWidget);
      await show(tester, const Key('stay-choose-rat_0000FLEX01'));
      await tester.tap(find.byKey(const Key('stay-choose-rat_0000FLEX01')));
      await tester.pumpAndSettle();

      // The price checked again, what is paid at the hotel, the terms.
      expect(find.byKey(const Key('stays-checked')), findsOneWidget);
      expect(find.text(r'$360.00'), findsOneWidget);
      expect(find.byKey(const Key('stays-due-at-hotel')), findsOneWidget);
      await show(tester, const Key('stays-refund'));
      expect(find.textContaining('Free cancellation until'), findsOneWidget);
      expect(find.text('City tax'), findsOneWidget);

      // Book with nothing filled in: told what is missing, nothing booked.
      await tester.tap(find.byKey(const Key('stays-book')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('stays-form-error')), findsOneWidget);
      expect(supply.booked, isEmpty);

      await show(tester, const Key('stays-given'));
      await tester.enterText(find.byKey(const Key('stays-given')), 'Nusrat');
      await tester.enterText(find.byKey(const Key('stays-family')), 'Jahan');
      await show(tester, const Key('stays-email'));
      await tester.enterText(
        find.byKey(const Key('stays-email')),
        'n@example.com',
      );
      await show(tester, const Key('stays-phone'));
      await tester.enterText(find.byKey(const Key('stays-phone')), '01711');
      await show(tester, const Key('stays-requests'));
      await tester.enterText(
        find.byKey(const Key('stays-requests')),
        'A quiet room, please',
      );
      await tester.tap(find.byKey(const Key('stays-book')));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter the mobile number with + and the country code.'),
        findsOneWidget,
      );
      await show(tester, const Key('stays-phone'));
      await tester.enterText(
        find.byKey(const Key('stays-phone')),
        '+880 1711 000000',
      );
      await tester.tap(find.byKey(const Key('stays-book')));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Tick the box to confirm the name, dates and cancellation terms.',
        ),
        findsOneWidget,
      );
      expect(supply.booked, isEmpty);
      await show(tester, const Key('stays-accept'));
      await tester.tap(find.byKey(const Key('stays-accept')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('stays-book')));
      await tester.pumpAndSettle();

      final (quote, guests, email, phone, requests) = supply.booked.single;
      expect(quote.total, const Money('360.00', 'USD'));
      expect(guests.single.givenName, 'Nusrat');
      expect(email, 'n@example.com');
      expect(phone, '+8801711000000');
      expect(requests, 'A quiet room, please');

      // Booked: the reference, copied; kept in the Wallet.
      expect(find.byKey(const Key('stays-booked')), findsOneWidget);
      expect(
        tester
            .widget<SelectableText>(find.byKey(const Key('stays-reference')))
            .data,
        'AFE33SE2',
      );
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      await tester.tap(find.byKey(const Key('stays-copy')));
      await tester.pumpAndSettle();
      expect(copied, 'AFE33SE2');
      final item = wallet.records.single;
      expect(item.title, 'Hotel Tverskaya');
      expect(item.notes, contains('Booking reference: AFE33SE2'));
      expect(item.notes, contains('Double room'));
      expect(item.notes, contains('Test booking'));
      await show(tester, const Key('stays-saved-wallet'));
      expect(find.byKey(const Key('stays-saved-wallet')), findsOneWidget);
    },
  );

  testWidgets('hotel pages speak of guests, not flight passengers', (
    tester,
  ) async {
    await app(tester, home: StayResultsScreen(search: family()));
    // Kept whole with a no-break space.
    expect(find.textContaining('3\u00A0guests'), findsOneWidget);
    expect(find.textContaining('travelers'), findsNothing);
    await app(tester, home: const StaySearchScreen());
    expect(find.text('Guests'), findsOneWidget);
    expect(find.text('Travelers'), findsNothing);
    // In Russian a flight traveller is a passenger; a hotel guest is not.
    final ru = lookupAppLocalizations(const Locale('ru'));
    expect(ru.staysWho, 'Гости');
    expect(ru.staysGuestCount(3), '3 гостя');
    expect(ru.staysMissing, isNot(contains('пассажир')));
  });

  testWidgets('a rate gone, a price changed, a booking not confirmed', (
    tester,
  ) async {
    final s = family();
    final option = StayOption.fromJson(supply.stays[1])!;
    final rooms = await supply.rooms(option.id);
    Widget checkout() => StayCheckoutScreen(
      search: s,
      option: option,
      room: rooms.rooms.first,
      rate: rooms.rooms.first.rates.first,
    );

    supply.quoteFails = FlightTrouble.offerGone;
    await app(tester, home: checkout());
    expect(find.byKey(const Key('stays-checkout-trouble')), findsOneWidget);
    expect(find.text('Other rooms'), findsOneWidget);
    expect(
      tester
          .widget<ButtonStyleButton>(find.byKey(const Key('stays-book')))
          .onPressed,
      isNull,
      reason: 'a gone rate cannot be booked',
    );

    Future<void> fillAndBook() async {
      await show(tester, const Key('stays-given'));
      await tester.enterText(find.byKey(const Key('stays-given')), 'Nusrat');
      await tester.enterText(find.byKey(const Key('stays-family')), 'Jahan');
      await show(tester, const Key('stays-email'));
      await tester.enterText(
        find.byKey(const Key('stays-email')),
        'n@example.com',
      );
      await show(tester, const Key('stays-phone'));
      await tester.enterText(
        find.byKey(const Key('stays-phone')),
        '+8801711000000',
      );
      await show(tester, const Key('stays-accept'));
      await tester.tap(find.byKey(const Key('stays-accept')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('stays-book')));
      await tester.pumpAndSettle();
    }

    // The price moved: refused, checked again, the new price shown.
    supply
      ..quoteFails = null
      ..bookFails = FlightTrouble.priceChanged;
    final (wallet, _) = await app(tester, home: checkout());
    supply.priceNow = '390.00';
    await fillAndBook();
    expect(supply.booked, isEmpty);
    expect(find.text(r'$390.00'), findsWidgets);

    // Accepted but not confirmed: never shown as booked, nothing in Wallet.
    supply
      ..priceNow = null
      ..bookFails = FlightTrouble.unconfirmed;
    await app(tester, home: checkout());
    await fillAndBook();
    expect(find.byKey(const Key('stays-checkout-trouble')), findsOneWidget);
    expect(find.byKey(const Key('stays-booked')), findsNothing);
    expect(wallet.records, isEmpty);
  });

  testWidgets('a rate paid at the hotel, or booking not open: Booking.com', (
    tester,
  ) async {
    final s = family();
    final option = StayOption.fromJson(supply.stays[1])!;
    final rooms = await supply.rooms(option.id);
    await app(
      tester,
      home: StayCheckoutScreen(
        search: s,
        option: option,
        room: rooms.rooms.first,
        rate: rooms.rooms.first.rates[1],
      ),
    );
    expect(find.byKey(const Key('stays-booking-off')), findsOneWidget);
    expect(find.byKey(const Key('stays-given')), findsNothing);
    await tester.tap(find.byKey(const Key('stays-open-booking')));
    await tester.pumpAndSettle();
    final q = opened.single.queryParametersAll;
    expect(opened.single.host, 'www.booking.com');
    // The chosen hotel by name, with its dates and party: not searched
    // for again.
    expect(q['ss'], ['${option.hotel.name}, Moscow']);
    expect(q['checkin'], [FlightSearch.day(s.checkIn)]);
    expect(q['checkout'], [FlightSearch.day(s.checkOut)]);
    expect(q['group_adults'], ['2']);
    expect(q['group_children'], ['1']);
    expect(q['age'], ['7']);

    supply.bookingOpen = false;
    await app(
      tester,
      home: StayCheckoutScreen(
        search: s,
        option: option,
        room: rooms.rooms.first,
        rate: rooms.rooms.first.rates.first,
      ),
    );
    expect(
      find.textContaining('Booking inside TravelBuddy opens soon'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('stays-book')), findsNothing);
  });

  testWidgets('off, limits and outages say so plainly', (tester) async {
    final s = family();
    supply.searchFails = FlightTrouble.limit;
    await app(tester, home: StayResultsScreen(search: s));
    expect(find.byKey(const Key('stays-trouble')), findsOneWidget);
    expect(find.byKey(const Key('stays-trouble-action')), findsNothing);

    supply.searchFails = FlightTrouble.offline;
    await app(tester, home: StayResultsScreen(search: s));
    supply.searchFails = null;
    await tester.tap(find.byKey(const Key('stays-trouble-action')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stay-srr_0000CHEAP1')), findsOneWidget);

    supply.searchFails = FlightTrouble.off;
    await app(tester, home: StayResultsScreen(search: s));
    await tester.tap(find.byKey(const Key('stays-trouble-action')));
    await tester.pumpAndSettle();
    expect(opened.single.host, 'www.booking.com');

    // Nothing found.
    supply
      ..searchFails = null
      ..stays.clear();
    await app(tester, home: StayResultsScreen(search: s));
    expect(find.byKey(const Key('stays-none')), findsOneWidget);

    // A search without a place is refused on the page.
    await app(tester, home: const StaySearchScreen());
    await tester.tap(find.byKey(const Key('stays-search')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('stays-error')), findsOneWidget);
    // Choosing the place through the picker.
    await tester.tap(find.byKey(const Key('stays-place')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('flights-place-query')), 'Mos');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('flights-place-MOW')));
    await tester.pumpAndSettle();
    expect(find.text('Moscow'), findsOneWidget);
    expect(find.byKey(const Key('stays-error')), findsNothing);
  });

  testWidgets('Lina searches hotels and opens one; the screen says the same', (
    tester,
  ) async {
    final (_, actions) = await app(tester);
    final done = await actions.invoke('stays.search', {
      'place': 'MOW',
      'checkIn': FlightSearch.day(_inDays(10)),
      'checkOut': FlightSearch.day(_inDays(13)),
      'adults': 2,
      'childAges': ['7'],
    }, origin: ActionOrigin.model);
    await tester.pumpAndSettle();
    final facts = (done as ActionDone).facts;
    expect(facts['nights'], 3);
    final first = (facts['cheapest']! as List).first as Map;
    expect(first['name'], 'Hotel Tverskaya');
    expect(first['total'], '300.00');
    expect(find.byType(StayResultsScreen), findsOneWidget);
    expect(find.text(r'$300.00'), findsOneWidget);

    final rooms = await actions.invoke('stays.rooms', {
      'stayId': 'srr_0000CHEAP1',
    }, origin: ActionOrigin.model);
    await tester.pumpAndSettle();
    expect((rooms as ActionDone).facts['found'], true);
    expect(find.byType(StayRoomsScreen), findsOneWidget);

    final missing = await actions.invoke('stays.rooms', {
      'stayId': 'srr_0000NOPE01',
    }, origin: ActionOrigin.model);
    expect((missing as ActionDone).facts['found'], false);

    final nowhere = await actions.invoke('stays.search', {
      'place': 'Atlantis',
      'checkIn': FlightSearch.day(_inDays(10)),
      'checkOut': FlightSearch.day(_inDays(13)),
    }, origin: ActionOrigin.model);
    expect((nowhere as ActionDone).facts['found'], false);

    staySupply = null;
    final off = await actions.invoke('stays.search', {
      'place': 'MOW',
      'checkIn': FlightSearch.day(_inDays(10)),
      'checkOut': FlightSearch.day(_inDays(13)),
    }, origin: ActionOrigin.model);
    expect((off as ActionDone).facts['available'], false);
  });

  testWidgets('every hotel page at 200 % text on a 320 pt phone', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final s = family();
    final option = StayOption.fromJson(supply.stays[1])!;
    final rooms = await supply.rooms(option.id);
    final quote = await supply.quote('rat_0000FLEX01');
    for (final page in <Widget>[
      StaySearchScreen(
        place: moscow,
        checkIn: _inDays(10),
        checkOut: _inDays(13),
      ),
      StayResultsScreen(search: s),
      StayRoomsScreen(search: s, option: option),
      StayCheckoutScreen(
        search: s,
        option: option,
        room: rooms.rooms.first,
        rate: rooms.rooms.first.rates.first,
      ),
      StayBookedScreen(
        booking: StayBooking(
          reference: 'AFE33SE2',
          total: quote.total,
          quote: quote,
          test: true,
        ),
      ),
    ]) {
      await app(tester, home: page, width: 320);
      expect(tester.takeException(), isNull, reason: '${page.runtimeType}');
    }
  });

  testWidgets(
    'the trip card says where each row goes, and the hand-off note only '
    'while both rows hand off',
    (tester) async {
      addTearDown(() => flightSupply = null);
      const note = 'TravelBuddy is not part of the booking';
      Future<void> trips() => app(
        tester,
        home: const HomeShell(initialTab: HomeTab.trip),
        // After the storage is reset for the new tree.
        before: () async => (await currentBook()).createTrip(
          title: 'Winter',
          destination: 'RU',
          place: 'Moscow',
          start: CalendarDate.fromDateTime(_inDays(10)),
          end: CalendarDate.fromDateTime(_inDays(13)),
        ),
      );

      // Hotels in the app, flights not yet: flights say Google Flights.
      await trips();
      expect(find.text('Open Google Flights'), findsOneWidget);
      expect(find.text('Open Booking.com'), findsNothing);
      expect(find.textContaining(note), findsNothing);
      // And the hotel row opens the app's own search, the city filled in.
      final trip = (await currentBook()).trips.single;
      await tester.tap(find.byKey(Key('trip-stays-${trip.id}')));
      await tester.pumpAndSettle();
      expect(find.byType(StaySearchScreen), findsOneWidget);
      expect(find.text('Moscow'), findsOneWidget);

      // Flights in the app, hotels not yet: hotels say Booking.com.
      staySupply = null;
      flightSupply = FakeSupply();
      await trips();
      expect(find.text('Open Booking.com'), findsOneWidget);
      expect(find.text('Open Google Flights'), findsNothing);
      expect(find.textContaining(note), findsNothing);

      // Both hand off: the note, no per-row label.
      flightSupply = null;
      await trips();
      expect(find.textContaining(note), findsOneWidget);
      expect(find.text('Open Booking.com'), findsNothing);
    },
  );

  test('the server\'s answers are read carefully', () {
    expect(StayOption.fromJson({'id': 'x'}), isNull);
    expect(StayOption.fromJson('nope'), isNull);
    final odd = StayOption.fromJson({
      ...hotelJson('srr_1', 'Odd', '10.00', stars: 9, score: 14),
      'dueAtProperty': {'amount': '0.00', 'currency': 'USD'},
    })!;
    expect(odd.hotel.stars, isNull);
    expect(odd.hotel.reviewScore, isNull);
    expect(odd.dueAtProperty, isNull);
    expect(StayRate.fromJson({'id': 'r'}), isNull);
    final part = StayRate.fromJson(
      rateJson(
        'r',
        '100.00',
        board: 'half_board',
        cancellation: [
          {
            'refund': {'amount': '50.00', 'currency': 'USD'},
            'before': '2030-01-01T00:00:00Z',
          },
          {'refund': 'bad', 'before': 'never'},
        ],
      ),
    )!;
    expect(part.board, StayBoard.halfBoard);
    expect(part.freeCancellationUntil, isNull);
    expect(part.partlyRefundable, isTrue);
    expect(part.refunds, hasLength(1));
    expect(boardFromWire('all_inclusive'), StayBoard.allInclusive);
    expect(boardFromWire('full_board'), StayBoard.fullBoard);
    expect(boardFromWire(null), StayBoard.roomOnly);
    expect(StayRoom.fromJson({'name': 'x', 'rates': []}), isNull);
    expect(StayQuote.fromJson({'id': 'q'}), isNull);
    expect(const StayGuest('A', 'B').toJson(), {
      'givenName': 'A',
      'familyName': 'B',
    });
    expect(family().guests, 3);
    expect(family().toJson()['childAges'], [7]);
    expect(
      StaySearch(
        place: moscow,
        checkIn: _inDays(1),
        checkOut: _inDays(2),
      ).toJson().containsKey('childAges'),
      isFalse,
    );
    final placed = FlightPlace.fromJson({
      'code': 'MOW',
      'name': 'Moscow',
      'lat': 55.75,
      'lng': 200,
    })!;
    expect(placed.lat, 55.75);
    expect(placed.lng, isNull);
  });
}
