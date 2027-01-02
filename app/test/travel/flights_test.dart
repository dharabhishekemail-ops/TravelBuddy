/// Lina books flights (WP-39): the traveler's whole journey through the real
/// screens, with a stand-in for the server's travel provider: search, pick
/// airports, see fares, review a re-checked price, fill in the names, book,
/// keep the booking in the Wallet; and every way it can go wrong (off, a
/// limit, a fare gone or re-priced, an answer that never came).
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/screens/trip_screen.dart' show openBookingLink;
import 'package:travelbuddy/shell/home_shell.dart';
import 'package:travelbuddy/travel/flight_screens.dart';
import 'package:travelbuddy/travel/flights.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';

import '../helpers.dart';
import '../wallet/wallet_test.dart' show MemoryPhotos;

DateTime _inDays(int n) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day + n);
}

String _wire(DateTime d) => FlightSearch.day(d);

/// One fare in the server's shape (worker/src/travel.js normalizeOffer).
Map<String, Object?> offerJson(
  String id,
  String amount, {
  int stops = 0,
  String dep = '09:00',
  String arr = '15:00',
  String duration = 'PT8H30M',
  bool? refundable = true,
  int passengers = 1,
}) {
  final day = _wire(_inDays(10));
  Map<String, Object?> place(String code, String name, String city) => {
    'code': code,
    'name': name,
    'city': city,
  };
  final dac = place('DAC', 'Hazrat Shahjalal International Airport', 'Dhaka');
  final del = place('DEL', 'Indira Gandhi International Airport', 'Delhi');
  final svo = place('SVO', 'Sheremetyevo International Airport', 'Moscow');
  Map<String, Object?> seg(
    Map<String, Object?> f,
    Map<String, Object?> t,
    String d,
    String a,
    String n,
  ) => {
    'carrier': 'Duffel Airways',
    'carrierCode': 'ZZ',
    'flight': 'ZZ$n',
    'from': f,
    'to': t,
    'departAt': '${day}T$d:00',
    'arriveAt': '${day}T$a:00',
    'duration': 'PT3H',
    'checkedBags': 1,
    'carryOnBags': 1,
  };
  return {
    'id': id,
    'total': {'amount': amount, 'currency': 'USD'},
    'tax': {'amount': '40.00', 'currency': 'USD'},
    'expiresAt': '2099-01-01T00:00:00Z',
    'owner': {
      'name': 'Duffel Airways',
      'code': 'ZZ',
      'conditionsUrl': 'https://duffel.com/conditions',
    },
    'slices': [
      {
        'from': dac,
        'to': svo,
        'duration': duration,
        'segments': stops == 0
            ? [seg(dac, svo, dep, arr, '100')]
            : [
                seg(dac, del, dep, '11:00', '200'),
                seg(del, svo, '13:00', arr, '201'),
              ],
      },
    ],
    'refundable': refundable,
    'refundPenalty': {'amount': '50.00', 'currency': 'USD'},
    'changeable': false,
    'documentsRequired': false,
    'passengers': [
      for (var i = 0; i < passengers; i++)
        {'id': 'pas_000$i', 'type': i == 0 ? 'adult' : 'child'},
    ],
  };
}

class FakeSupply implements FlightSupply {
  FakeSupply({this.bookingOpen = true, this.test = true});
  @override
  bool bookingOpen;
  bool test;
  List<Map<String, Object?>> offers = [
    offerJson(
      'off_cheap',
      '320.00',
      stops: 1,
      dep: '07:30',
      arr: '18:30',
      duration: 'PT13H',
    ),
    offerJson('off_fast', '455.50', dep: '09:00', arr: '15:00'),
  ];
  FlightTrouble? searchFails;
  FlightTrouble? bookFails;
  CancelTrouble? termsFail;
  CancelTrouble? cancelFails;
  Money? refund = const Money('120.00', 'USD');
  final cancelled = <String>[];
  final asked = <String>[];
  String? priceNow;
  final searches = <FlightSearch>[];
  final booked = <(FlightOffer, List<FlightPassenger>)>[];

  @override
  Future<List<FlightPlace>> places(String query) async {
    final all = [
      const FlightPlace(
        code: 'DAC',
        name: 'Hazrat Shahjalal International Airport',
        city: 'Dhaka',
        country: 'BD',
      ),
      const FlightPlace(
        code: 'MOW',
        name: 'Moscow',
        city: 'Moscow',
        country: 'RU',
        isCity: true,
      ),
      const FlightPlace(
        code: 'SVO',
        name: 'Sheremetyevo International Airport',
        city: 'Moscow',
        country: 'RU',
      ),
    ];
    final q = query.toLowerCase();
    return [
      for (final p in all)
        if (p.code.toLowerCase() == q ||
            p.name.toLowerCase().contains(q) ||
            (p.city ?? '').toLowerCase().contains(q))
          p,
    ];
  }

  @override
  Future<FlightResults> search(FlightSearch s) async {
    searches.add(s);
    if (searchFails case final t?) throw FlightRefused(t);
    return FlightResults([
      for (final o in offers) FlightOffer.fromJson(o)!,
    ], test: test);
  }

  @override
  Future<FlightOffer> offer(String id) async {
    final j = offers.firstWhere(
      (o) => o['id'] == id,
      orElse: () => throw const FlightRefused(FlightTrouble.offerGone),
    );
    final o = FlightOffer.fromJson(j)!;
    final now = priceNow;
    return now == null
        ? o
        : FlightOffer.fromJson({
            ...j,
            'total': {'amount': now, 'currency': 'USD'},
          })!;
  }

  @override
  Future<FlightBooking> book(FlightOffer o, List<FlightPassenger> p) async {
    if (bookFails case final t?) throw FlightRefused(t);
    booked.add((o, p));
    return FlightBooking(
      reference: 'RZPNX8',
      orderId: 'ord_0000TEST',
      total: o.total,
      offer: o,
      test: test,
      cancelToken: 'tok-for-this-phone',
    );
  }

  @override
  Future<CancelTerms> cancelTerms(BookingOrder order) async {
    asked.add(order.orderId);
    if (termsFail case final t?) throw CancelRefused(t);
    if (order.token != 'tok-for-this-phone') {
      throw const CancelRefused(CancelTrouble.notYours);
    }
    return CancelTerms(
      cancellationId: 'ore_1',
      refund: refund,
      refundTo: 'balance',
      expiresAt: DateTime.utc(2027, 1, 3, 10),
      test: test,
    );
  }

  @override
  Future<CancelTerms> cancel(BookingOrder order, String id) async {
    if (cancelFails case final t?) throw CancelRefused(t);
    cancelled.add(order.orderId);
    return CancelTerms(
      cancellationId: id,
      refund: refund,
      refundTo: 'balance',
      confirmedAt: DateTime.utc(2027, 1, 2, 12),
      test: test,
    );
  }
}

void main() {
  testWidgets('a route reads in the page direction', (tester) async {
    late String ltr, rtl;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Builder(
          builder: (c) {
            ltr = routeText(c, 'Dhaka', 'Moscow');
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: Builder(
          builder: (c) {
            rtl = routeText(c, 'Dhaka', 'Moscow');
            return const SizedBox();
          },
        ),
      ),
    );
    expect(ltr, 'Dhaka → Moscow');
    // Right-to-left marks around the arrow: the origin shows on the right.
    expect(rtl, 'Dhaka\u200F ← \u200FMoscow');
  });

  setUp(useDiskRegistry);
  late FakeSupply supply;
  setUp(() {
    supply = FakeSupply();
    flightSupply = supply;
    flightState.search = null;
    flightState.results = null;
  });
  tearDown(() => flightSupply = null);

  Future<(WalletBook, ActionRegistry)> app(
    WidgetTester tester, {
    Widget? home,
    double width = 402,
  }) async {
    phoneSurface(tester, width: width);
    final settings = await freshSettings({'welcome.seen': true});
    final wallet = await WalletBook.load(photos: MemoryPhotos());
    // A fresh tree each time: a screen's state is never carried over.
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

  Future<void> choose(
    WidgetTester tester,
    String field,
    String typed,
    String code,
  ) async {
    await tester.tap(find.byKey(Key(field)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('flights-place-query')), typed);
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('flights-place-$code')));
    await tester.pumpAndSettle();
  }

  /// Types into a field of the page, scrolling to it first (after a refused
  /// tap the page goes to the top to show why).
  Future<void> typeInto(WidgetTester tester, String key, String text) async {
    await tester.scrollUntilVisible(
      find.byKey(Key(key)),
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.enterText(find.byKey(Key(key)), text);
  }

  Future<void> fillTraveler(
    WidgetTester tester,
    int i, {
    bool accept = true,
  }) async {
    await scrollAndTap(tester, Key('flights-p$i-title'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ms').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(Key('flights-p$i-given')), 'Nusrat');
    await tester.enterText(find.byKey(Key('flights-p$i-family')), 'Jahan');
    await scrollAndTap(tester, Key('flights-p$i-born'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await scrollAndTap(tester, Key('flights-p$i-sex-f'));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'a traveler from Dhaka books a flight to Moscow end to end, and it lands in the Wallet',
    (tester) async {
      final (wallet, _) = await app(tester, home: const FlightSearchScreen());
      // Nothing chosen yet: the search says what is missing.
      await tester.tap(find.byKey(const Key('flights-search')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('flights-error')), findsOneWidget);

      await choose(tester, 'flights-from', 'Dhaka', 'DAC');
      await choose(tester, 'flights-to', 'mosc', 'MOW');
      expect(find.text('Dhaka (DAC)'), findsOneWidget);
      expect(find.text('Moscow (MOW)'), findsOneWidget);
      // Swap twice comes back.
      await tester.tap(find.byKey(const Key('flights-swap')));
      await tester.pump();
      final from = tester.getTopLeft(find.text('Moscow (MOW)')).dy;
      expect(from, lessThan(tester.getTopLeft(find.text('Dhaka (DAC)')).dy));
      await tester.tap(find.byKey(const Key('flights-swap')));
      await tester.pump();
      await scrollAndTap(tester, const Key('flights-nonstop'));
      await tester.pump();
      await tester.tap(find.byKey(const Key('flights-search')));
      await tester.pumpAndSettle();
      expect(supply.searches.single.toJson(), {
        'from': 'DAC',
        'to': 'MOW',
        'date': _wire(_inDays(14)),
        'adults': 1,
        'cabin': 'economy',
        'nonstop': true,
      });

      // Results: test mode said plainly; nonstop on (from the search); every
      // price exactly as the provider wrote it.
      expect(find.byKey(const Key('flights-test-mode')), findsOneWidget);
      expect(find.byKey(const Key('flight-offer-off_cheap')), findsNothing);
      await tester.tap(find.byKey(const Key('flights-filter-nonstop')));
      await tester.pumpAndSettle();
      expect(find.text(r'$320.00'), findsOneWidget);
      expect(find.text(r'$455.50'), findsOneWidget);
      final cheap = tester
          .getTopLeft(find.byKey(const Key('flight-offer-off_cheap')))
          .dy;
      final fast = tester
          .getTopLeft(find.byKey(const Key('flight-offer-off_fast')))
          .dy;
      expect(cheap, lessThan(fast));
      await tester.tap(find.byKey(const Key('flights-sort-fastest')));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.byKey(const Key('flight-offer-off_fast'))).dy,
        lessThan(
          tester.getTopLeft(find.byKey(const Key('flight-offer-off_cheap'))).dy,
        ),
      );
      expect(find.textContaining('1 stop\u00A0· DEL'), findsOneWidget);

      // Review: the fare re-checked, rules shown, names asked.
      await tester.tap(find.byKey(const Key('flight-offer-off_fast')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('flights-checked')), findsOneWidget);
      expect(find.byKey(const Key('flights-checkout-total')), findsOneWidget);
      expect(find.text(r'Includes $40.00 in taxes and fees'), findsOneWidget);
      expect(find.text(r'Allowed, fee $50.00'), findsOneWidget);
      expect(find.text('Not allowed'), findsOneWidget);
      expect(find.text(r'Book for $455.50'), findsOneWidget);

      // Book with nothing filled in: told what is missing, nothing booked.
      await tester.tap(find.byKey(const Key('flights-book')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('flights-form-error')), findsOneWidget);
      expect(supply.booked, isEmpty);

      await fillTraveler(tester, 0);
      await typeInto(tester, 'flights-email', 'nusrat@example.com');
      await typeInto(tester, 'flights-phone', '01711000000');
      await tester.tap(find.byKey(const Key('flights-book')));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter the mobile number with + and the country code.'),
        findsOneWidget,
      );
      await typeInto(tester, 'flights-phone', '+880 1711 000000');
      await tester.tap(find.byKey(const Key('flights-book')));
      await tester.pumpAndSettle();
      expect(
        find.text("Tick the box to accept the airline's conditions."),
        findsOneWidget,
      );
      expect(supply.booked, isEmpty);
      await scrollAndTap(tester, const Key('flights-accept'));
      await tester.pump();
      await tester.tap(find.byKey(const Key('flights-book')));
      await tester.pumpAndSettle();

      // Booked at the price on screen, with the names as typed.
      final (offer, people) = supply.booked.single;
      expect(offer.total, const Money('455.50', 'USD'));
      expect(people.single.toJson(), containsPair('phone', '+8801711000000'));
      expect(people.single.toJson(), containsPair('title', 'ms'));
      expect(find.byKey(const Key('flights-booked')), findsOneWidget);
      expect(find.byKey(const Key('flights-reference')), findsOneWidget);
      expect(find.text('Test booking: not a real ticket.'), findsOneWidget);
      final item = wallet.records.single;
      expect(item.kind, WalletKind.booking);
      expect(item.title, 'Flight Dhaka to Moscow');
      expect(item.holder, 'Nusrat Jahan');
      expect(item.notes, contains('Booking reference: RZPNX8'));
      expect(item.notes, contains('ZZ100 DAC'));
      expect(item.notes, contains('Test booking'));
      // The order stays with the item, so this phone can cancel it later.
      expect(item.order?.orderId, 'ord_0000TEST');
      expect(item.order?.token, 'tok-for-this-phone');
      expect(item.order?.test, isTrue);

      // The reference copies; Done goes home.
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      await tester.tap(find.byKey(const Key('flights-copy')));
      await tester.pumpAndSettle();
      expect(copied, 'RZPNX8');
      await tester.tap(find.byKey(const Key('flights-done')));
      await tester.pumpAndSettle();
      expect(find.byType(FlightBookedScreen), findsNothing);
    },
  );

  group('cancel a booking from the Wallet (AGT-05)', () {
    Future<(WalletBook, String)> booked(WidgetTester tester) async {
      // Settings first: they start from empty storage.
      final settings = await freshSettings({'welcome.seen': true});
      final wallet = await WalletBook.load(photos: MemoryPhotos());
      final id = wallet.newId();
      await wallet.save(
        WalletItem(
          id: id,
          kind: WalletKind.booking,
          title: 'Flight Dhaka to Moscow',
          validFrom: CalendarDate.fromDateTime(
            DateTime.now().add(const Duration(days: 14)),
          ),
          notes: 'Booking reference: RZPNX8',
          order: const BookingOrder(
            orderId: 'ord_0000TEST',
            token: 'tok-for-this-phone',
            test: true,
          ),
        ),
      );
      phoneSurface(tester, height: 1400);
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: await currentBook(),
          medication: await currentMedication(),
          wallet: wallet,
          home: WalletItemView(itemId: id),
        ),
      );
      await tester.pumpAndSettle();
      return (wallet, id);
    }

    testWidgets('the airline\'s terms first; Keep changes nothing; Cancel '
        'cancels once and the item says so', (tester) async {
      final (wallet, id) = await booked(tester);
      await scrollAndTap(tester, const Key('wallet-cancel'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('wallet-cancel-terms')), findsOneWidget);
      expect(find.text(r'The airline refunds $120.00.'), findsOneWidget);
      expect(
        find.text('It goes back to the way the booking was paid.'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('wallet-cancel-until')), findsOneWidget);
      expect(
        find.text('Test booking: nobody paid, so no money moves.'),
        findsOneWidget,
      );
      // Keep: nothing cancelled.
      await tester.tap(find.byKey(const Key('wallet-cancel-keep')));
      await tester.pumpAndSettle();
      expect(supply.cancelled, isEmpty);
      expect(wallet.item(id)!.cancelledOn, isNull);

      await scrollAndTap(tester, const Key('wallet-cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('wallet-cancel-confirm')));
      await tester.pumpAndSettle();
      expect(supply.cancelled, ['ord_0000TEST']);
      expect(find.text('Booking cancelled.'), findsOneWidget);
      final item = wallet.item(id)!;
      expect(item.cancelledOn, isNotNull);
      expect(
        item.notes,
        endsWith(r'Cancelled with the airline. Refund: $120.00'),
      );
      expect(
        item.statusOn(CalendarDate.fromDateTime(DateTime.now())),
        WalletStatus.cancelled,
      );
      // The page shows it cancelled; no second cancel and no "mark used".
      expect(find.text('Cancelled'), findsWidgets);
      expect(find.textContaining('Cancelled with the airline on'), findsOne);
      expect(find.byKey(const Key('wallet-cancel')), findsNothing);
      expect(find.byKey(const Key('wallet-mark-used')), findsNothing);
      // Kept across a restart, with its order.
      final again = await WalletBook.load(photos: MemoryPhotos());
      expect(again.item(id)!.cancelledOn, item.cancelledOn);
      expect(again.item(id)!.order?.orderId, 'ord_0000TEST');
    });

    testWidgets('a fare with no refund says so, never a made-up figure', (
      tester,
    ) async {
      supply.refund = const Money('0.00', 'USD');
      await booked(tester);
      await scrollAndTap(tester, const Key('wallet-cancel'));
      await tester.pumpAndSettle();
      expect(find.text('This fare has no refund.'), findsOneWidget);
      expect(find.byKey(const Key('wallet-cancel-to')), findsNothing);
      await tester.tap(find.byKey(const Key('wallet-cancel-keep')));
      await tester.pumpAndSettle();
      supply.refund = null;
      await scrollAndTap(tester, const Key('wallet-cancel'));
      await tester.pumpAndSettle();
      expect(
        find.text('The airline has not said how much it refunds.'),
        findsOneWidget,
      );
    });

    for (final (step, trouble, text) in [
      (
        'asking',
        CancelTrouble.notYours,
        'This booking was made on another phone.',
      ),
      ('asking', CancelTrouble.refused, 'The airline cannot cancel it here.'),
      ('asking', CancelTrouble.offline, 'Nothing was cancelled; try again.'),
      ('asking', CancelTrouble.limit, 'asked too often today'),
      ('confirming', CancelTrouble.expired, 'Those terms ran out.'),
      (
        'confirming',
        CancelTrouble.unconfirmed,
        'Check your email before trying again',
      ),
    ]) {
      testWidgets('$trouble while $step: said plainly, item unchanged', (
        tester,
      ) async {
        if (step == 'asking') {
          supply.termsFail = trouble;
        } else {
          supply.cancelFails = trouble;
        }
        final (wallet, id) = await booked(tester);
        await scrollAndTap(tester, const Key('wallet-cancel'));
        await tester.pumpAndSettle();
        if (step == 'confirming') {
          await tester.tap(find.byKey(const Key('wallet-cancel-confirm')));
          await tester.pumpAndSettle();
        }
        expect(find.byKey(const Key('wallet-cancel-trouble')), findsOneWidget);
        expect(find.textContaining(text), findsOneWidget);
        expect(wallet.item(id)!.cancelledOn, isNull);
        expect(supply.cancelled, isEmpty);
        // The button is there to try again.
        expect(find.byKey(const Key('wallet-cancel')), findsOneWidget);
      });
    }

    testWidgets('without the server\'s travel supply: contact the airline', (
      tester,
    ) async {
      flightSupply = null;
      await booked(tester);
      await scrollAndTap(tester, const Key('wallet-cancel'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Contact the airline with the reference'),
        findsOneWidget,
      );
    });

    for (final loc in ['de', 'ar', 'ru']) {
      testWidgets('the terms fit 320 points at 200 % text ($loc)', (
        tester,
      ) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final settings = await freshSettings({
          'welcome.seen': true,
          'settings.locale': loc,
        });
        final wallet = await WalletBook.load(photos: MemoryPhotos());
        final id = wallet.newId();
        await wallet.save(
          WalletItem(
            id: id,
            kind: WalletKind.booking,
            title: 'Flight',
            order: const BookingOrder(
              orderId: 'ord_0000TEST',
              token: 'tok-for-this-phone',
            ),
          ),
        );
        phoneSurface(tester, width: 320);
        supply.termsFail = null;
        await tester.pumpWidget(
          TravelBuddyApp(
            settings: settings,
            book: await currentBook(),
            medication: await currentMedication(),
            wallet: wallet,
            home: WalletItemView(itemId: id),
          ),
        );
        await tester.pumpAndSettle();
        await scrollAndTap(tester, const Key('wallet-cancel'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byKey(const Key('wallet-cancel-terms')), findsOneWidget);
        expect(find.byKey(const Key('wallet-cancel-confirm')), findsOneWidget);
        await tester.tap(find.byKey(const Key('wallet-cancel-keep')));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });

  testWidgets(
    'a re-priced fare is shown old and new before booking; a gone fare sends back to search',
    (tester) async {
      supply.priceNow = '470.00';
      final s = FlightSearch(
        from: const FlightPlace(code: 'DAC', name: 'Dhaka'),
        to: const FlightPlace(code: 'SVO', name: 'Moscow'),
        date: _inDays(10),
      );
      final first = FlightOffer.fromJson(supply.offers[1])!;
      await app(
        tester,
        home: FlightCheckoutScreen(offer: first, search: s),
      );
      expect(find.byKey(const Key('flights-price-changed')), findsOneWidget);
      expect(
        find.text(
          r'The fare changed from $455.50 to $470.00. Check it before you book.',
        ),
        findsOneWidget,
      );
      expect(find.text(r'Book for $470.00'), findsOneWidget);

      supply.offers.clear();
      await app(
        tester,
        home: FlightCheckoutScreen(offer: first, search: s),
      );
      expect(
        find.text(
          'This fare is no longer available. Search again for current fares.',
        ),
        findsOneWidget,
      );
      final book = tester.widget<ButtonStyleButton>(
        find.byKey(const Key('flights-book')),
      );
      expect(book.onPressed, isNull, reason: 'a gone fare cannot be booked');
    },
  );

  testWidgets(
    'an answer that never came is not called a failure: check your email first',
    (tester) async {
      supply.bookFails = FlightTrouble.unconfirmed;
      final s = FlightSearch(
        from: const FlightPlace(code: 'DAC', name: 'Dhaka'),
        to: const FlightPlace(code: 'SVO', name: 'Moscow'),
        date: _inDays(10),
      );
      final (wallet, _) = await app(
        tester,
        home: FlightCheckoutScreen(
          offer: FlightOffer.fromJson(supply.offers[0])!,
          search: s,
        ),
      );
      await fillTraveler(tester, 0);
      await tester.enterText(find.byKey(const Key('flights-email')), 'a@b.co');
      await typeInto(tester, 'flights-phone', '+8801711000000');
      await scrollAndTap(tester, const Key('flights-accept'));
      await tester.pump();
      await tester.tap(find.byKey(const Key('flights-book')));
      await tester.pumpAndSettle();
      expect(
        find.text(
          "The airline's answer did not arrive. Check your email for a confirmation before you try again.",
        ),
        findsOneWidget,
      );
      expect(find.byType(FlightBookedScreen), findsNothing);
      expect(wallet.records, isEmpty);
    },
  );

  testWidgets(
    'booking not open yet: the review shows the fare and hands off to Google Flights',
    (tester) async {
      supply.bookingOpen = false;
      final opened = <Uri>[];
      openBookingLink = (u) async {
        opened.add(u);
        return true;
      };
      final s = FlightSearch(
        from: const FlightPlace(code: 'DAC', name: 'Dhaka'),
        to: const FlightPlace(code: 'SVO', name: 'Moscow'),
        date: _inDays(10),
        returnDate: _inDays(20),
      );
      await app(
        tester,
        home: FlightCheckoutScreen(
          offer: FlightOffer.fromJson(supply.offers[0])!,
          search: s,
        ),
      );
      expect(find.byKey(const Key('flights-booking-off')), findsOneWidget);
      expect(
        find.byKey(const Key('flights-p0-given')),
        findsNothing,
        reason: 'no names asked for nothing',
      );
      await tester.tap(find.byKey(const Key('flights-open-google')));
      expect(opened.single.host, 'www.google.com');
      expect(
        opened.single.queryParameters['q'],
        'Flights from DAC to SVO on ${_wire(_inDays(10))} through ${_wire(_inDays(20))}',
      );
    },
  );

  testWidgets(
    'limits and outages say what to do; search off hands off to Google Flights',
    (tester) async {
      final s = FlightSearch(
        from: const FlightPlace(code: 'DAC', name: 'Dhaka'),
        to: const FlightPlace(code: 'SVO', name: 'Moscow'),
        date: _inDays(10),
      );
      supply.searchFails = FlightTrouble.limit;
      await app(tester, home: FlightResultsScreen(search: s));
      expect(
        find.text("You have used today's flight searches. Try again tomorrow."),
        findsOneWidget,
      );
      expect(find.byKey(const Key('flights-trouble-action')), findsNothing);

      supply.searchFails = FlightTrouble.offline;
      await app(tester, home: FlightResultsScreen(search: s));
      supply.searchFails = null;
      await tester.tap(find.byKey(const Key('flights-trouble-action')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('flight-offer-off_fast')), findsOneWidget);

      supply.offers.clear();
      await app(tester, home: FlightResultsScreen(search: s));
      expect(find.byKey(const Key('flights-none')), findsOneWidget);

      flightSupply = null;
      final opened = <Uri>[];
      openBookingLink = (u) async {
        opened.add(u);
        return true;
      };
      await app(tester, home: FlightResultsScreen(search: s));
      await tester.tap(find.byKey(const Key('flights-trouble-action')));
      expect(opened.single.path, '/travel/flights');
    },
  );

  testWidgets(
    'Lina searches and opens a fare: the same screens, numbers she may speak exactly as shown',
    (tester) async {
      final (_, actions) = await app(tester);
      final o = await actions.invoke('flights.search', {
        'from': 'dac',
        'to': 'SVO',
        'date': _wire(_inDays(10)),
        'adults': 2,
        'childAges': ['7'],
      }, origin: ActionOrigin.model);
      expect(o, isA<ActionDone>());
      final facts = (o as ActionDone).facts;
      expect(facts['available'], true);
      expect(facts['count'], 2);
      expect(facts['testMode'], isNotNull);
      final cheapest = (facts['cheapest']! as List).first as Map;
      expect(
        [cheapest['total'], cheapest['currency'], cheapest['stops']],
        ['320.00', 'USD', 1],
      );
      expect(supply.searches.single.toJson(), containsPair('children', [7]));
      await tester.pumpAndSettle();
      expect(find.byType(FlightResultsScreen), findsOneWidget);
      expect(
        find.text(r'$320.00'),
        findsOneWidget,
        reason: 'what Lina says is on screen',
      );

      final open = await actions.invoke('booking.prepare', {
        'offerId': 'off_fast',
      }, origin: ActionOrigin.model);
      expect((open as ActionDone).facts['total'], '455.50');
      await tester.pumpAndSettle();
      expect(find.byType(FlightCheckoutScreen), findsOneWidget);
      expect(supply.booked, isEmpty, reason: 'Lina never books');

      final missing = await actions.invoke('booking.prepare', {
        'offerId': 'off_nope',
      }, origin: ActionOrigin.model);
      expect((missing as ActionDone).facts['found'], false);

      flightSupply = null;
      final off = await actions.invoke('flights.search', {
        'from': 'DAC',
        'to': 'SVO',
        'date': _wire(_inDays(10)),
      }, origin: ActionOrigin.model);
      expect((off as ActionDone).facts['available'], false);
      expect(off.facts['instead'], contains('trip.bookingLinks'));
    },
  );

  testWidgets(
    'every flight page holds at 200 % on a 320 pt phone: nothing cut, nothing overflowing',
    (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final s = FlightSearch(
        from: const FlightPlace(
          code: 'DAC',
          name: 'Hazrat Shahjalal International Airport',
          city: 'Dhaka',
        ),
        to: const FlightPlace(
          code: 'SVO',
          name: 'Sheremetyevo International Airport',
          city: 'Moscow',
        ),
        date: _inDays(10),
        returnDate: _inDays(20),
      );
      final offer = FlightOffer.fromJson(supply.offers[0])!;
      for (final home in <Widget>[
        const FlightSearchScreen(),
        FlightResultsScreen(search: s),
        FlightCheckoutScreen(offer: offer, search: s),
        FlightBookedScreen(
          booking: FlightBooking(
            reference: 'RZPNX8',
            orderId: 'o',
            total: offer.total,
            offer: offer,
          ),
        ),
      ]) {
        await app(tester, home: home, width: 320);
        expect(tester.takeException(), isNull, reason: '${home.runtimeType}');
      }
    },
  );

  test('offers the provider sends incomplete are dropped; durations and money read as written', () {
    expect(FlightOffer.fromJson({'id': 'x'}), isNull);
    expect(
      FlightOffer.fromJson({...offerJson('a', '1.00'), 'slices': []}),
      isNull,
    );
    expect(FlightOffer.fromJson({...offerJson('a', 'free')}), isNull);
    expect(
      FlightOffer.fromJson({...offerJson('a', '1.00'), 'passengers': []}),
      isNull,
    );
    expect(isoMinutes('PT9H30M'), 570);
    expect(isoMinutes('P1DT2H'), 1560);
    expect(isoMinutes('PT'), isNull);
    expect(isoMinutes('9 hours'), isNull);
    expect(formatMoney(const Money('455.5', 'USD'), 'en'), r'$455.5');
    expect(formatMoney(const Money('32000', 'BDT'), 'bn'), contains('৩২,০০০'));
    final o = FlightOffer.fromJson(offerJson('a', '1.00', stops: 1))!;
    expect(o.slices.single.stops, 1);
    expect(o.minutes, 510);
  });
}
