/// WP-39 phase 1 (AGT-04, hand-off form): the trip opens the provider's own
/// site with the trip filled in; TravelBuddy shows no listing or price.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/screens/trip_screen.dart';
import 'package:travelbuddy/trips/booking_links.dart';
import 'package:travelbuddy/trips/models.dart';

import '../helpers.dart';

Trip trip({
  String? place = 'Kyoto',
  CalendarDate? start = const CalendarDate(2027, 4, 12),
  CalendarDate? end = const CalendarDate(2027, 4, 18),
}) => Trip(
  id: 't',
  title: 'Spring',
  destination: 'JP',
  place: place,
  start: start,
  end: end,
);

void main() {
  setUp(useDiskRegistry);

  group('links', () {
    test('flights and stays with the place, dates, travelers and language', () {
      final l = bookingLinks(
        trip(),
        where: 'Kyoto',
        travelers: 2,
        language: 'ja-JP',
      );
      expect(
        l.flights.toString(),
        'https://www.google.com/travel/flights?'
        'q=Flights+to+Kyoto+on+2027-04-12+through+2027-04-18&hl=ja',
      );
      expect(l.stays.host, 'www.booking.com');
      expect(l.stays.path, '/searchresults.html');
      expect(l.stays.queryParameters, {
        'ss': 'Kyoto',
        'checkin': '2027-04-12',
        'checkout': '2027-04-18',
        'group_adults': '2',
        'no_rooms': '1',
        'lang': 'ja',
      });
    });

    test('prices in the traveller\'s own currency on both sites', () {
      final l = bookingLinks(
        trip(),
        where: 'Moscow',
        travelers: 2,
        language: 'bn-BD',
        currency: 'BDT',
      );
      expect(l.flights.queryParameters['curr'], 'BDT');
      expect(l.flights.queryParameters['hl'], 'bn');
      expect(l.stays.queryParameters['selected_currency'], 'BDT');
      expect(l.stays.queryParameters['lang'], 'bn');
    });

    test('no dates: no dates sent; nobody listed still counts one', () {
      final l = bookingLinks(
        trip(start: null, end: null),
        where: 'Japan',
        travelers: 0,
      );
      expect(l.flights.queryParameters, {'q': 'Flights to Japan'});
      expect(l.stays.queryParameters, {
        'ss': 'Japan',
        'group_adults': '1',
        'no_rooms': '1',
      });
    });

    test('a one-day trip stays one night, across the month end', () {
      final day = const CalendarDate(2027, 1, 31);
      final l = bookingLinks(
        trip(start: day, end: day),
        where: 'Kyoto',
        travelers: 1,
      );
      expect(l.stays.queryParameters['checkin'], '2027-01-31');
      expect(l.stays.queryParameters['checkout'], '2027-02-01');
    });

    test('the place, else the country, else the code', () {
      expect(bookingPlace(trip(), 'Japan'), 'Kyoto');
      expect(bookingPlace(trip(place: '  '), 'Japan'), 'Japan');
      expect(bookingPlace(trip(place: null), null), 'JP');
    });
  });

  group('the trip card', () {
    late List<Uri> opened;
    var answer = true;
    final original = openBookingLink;
    setUp(() {
      opened = [];
      answer = true;
      openBookingLink = (uri) async {
        opened.add(uri);
        return answer;
      };
    });
    tearDown(() => openBookingLink = original);

    Future<String> showTrip(WidgetTester tester, {double width = 400}) async {
      phoneSurface(tester, width: width, height: 900);
      // Stand-in storage first: the books read it.
      final settings = await freshSettings();
      final book = await currentBook();
      final t = await book.createTrip(
        title: 'Japan in spring',
        destination: 'JP',
        start: const CalendarDate(2027, 4, 12),
        end: const CalendarDate(2027, 4, 18),
      );
      await tester.pumpWidget(
        TravelBuddyApp(
          settings: settings,
          book: book,
          medication: await currentMedication(),
          home: const Scaffold(body: TripScreen()),
        ),
      );
      await tester.pumpAndSettle();
      return t.id;
    }

    testWidgets('Find stays opens Booking.com for the country, on a tap', (
      tester,
    ) async {
      final id = await showTrip(tester);
      expect(
        find.text(
          "Opens the provider's own site. Prices, booking and payment are "
          'theirs; TravelBuddy is not part of the booking.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.byKey(Key('trip-stays-$id')));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
      expect(opened.single.host, 'www.booking.com');
      expect(opened.single.queryParameters['ss'], 'Japan');
      expect(opened.single.queryParameters['group_adults'], '1');
      await tester.tap(find.byKey(Key('trip-flights-$id')));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
      expect(opened.last.host, 'www.google.com');
      expect(opened.last.queryParameters['hl'], 'en');
    });

    testWidgets('a site that does not open says so', (tester) async {
      answer = false;
      final id = await showTrip(tester);
      await tester.tap(find.byKey(Key('trip-flights-$id')));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Could not open the site. Please try again.'),
        findsOneWidget,
      );
    });

    testWidgets('a narrow phone at 2x text: nothing overflows', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await showTrip(tester, width: 320);
      expect(tester.takeException(), isNull);
    });
  });

  group('Lina (HUM-03)', () {
    test(
      'shows the trip and names the sites; never a link or a price',
      () async {
        await freshSettings();
        final book = await currentBook();
        final t = await book.createTrip(
          title: 'Kyoto',
          destination: 'JP',
          place: 'Kyoto',
        );
        final r = ActionRegistry()..registerAll(tripActions(book));
        final res = await r.perform('trip.bookingLinks', const {});
        expect(res.show, Presentation(AppScreen.trip, id: t.id));
        expect(res.facts['searchesFor'], 'Kyoto');
        expect(res.facts['staysSite'], 'Booking.com');
        final all = res.facts.values.join(' ');
        expect(all, isNot(contains('http')));
        expect(
          r.specs.firstWhere((s) => s.name == 'trip.bookingLinks').risk,
          ActionRisk.look,
        );
      },
    );

    test('no trip: says so and shows the trips', () async {
      await freshSettings();
      final book = await currentBook();
      final r = ActionRegistry()..registerAll(tripActions(book));
      final res = await r.perform('trip.bookingLinks', const {});
      expect(res.facts['found'], isFalse);
      expect(res.show, const Presentation(AppScreen.trips));
    });
  });
}
