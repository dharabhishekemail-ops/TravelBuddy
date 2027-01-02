/// SOL-02: the arrival briefing works with no connection, shows where every
/// fact comes from, and says so where nothing reviewed exists.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/core/app_actions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/trips/arrival_screen.dart';
import 'package:travelbuddy/trips/models.dart';
import 'package:travelbuddy/trips/trip_book.dart';
import 'package:travelbuddy/wallet/wallet_book.dart';
import 'package:travelbuddy/wallet/wallet_screens.dart';

import '../helpers.dart';
import '../accessibility_test.dart' show NoPhotos;

const _first = CalendarDate(2027, 4, 12);

WalletItem _booking(
  String id,
  String title, {
  CalendarDate? from,
  CalendarDate? until,
  String notes = '',
  CalendarDate? cancelledOn,
}) => WalletItem(
  id: id,
  kind: WalletKind.booking,
  title: title,
  validFrom: from,
  validUntil: until,
  notes: notes,
  cancelledOn: cancelledOn,
);

/// A Japan trip from 12 April, and a Wallet with the first night's hotel,
/// the hotel after it, a cancelled booking and a rail pass.
Future<(TripBook, WalletBook, Trip)> _trip({
  String destination = 'JP',
  bool withBookings = true,
}) async {
  final book = await currentBook();
  final trip = await book.createTrip(
    title: 'Japan in spring',
    destination: destination,
    start: _first,
    end: const CalendarDate(2027, 4, 18),
  );
  final wallet = await WalletBook.load(photos: NoPhotos());
  if (withBookings) {
    await wallet.save(
      _booking(
        'b1',
        'Hotel Gracery Shinjuku',
        from: _first,
        until: const CalendarDate(2027, 4, 14),
        notes: '1-19-1 Kabukicho, Shinjuku',
      ),
    );
    await wallet.save(
      _booking(
        'b2',
        'Ryokan Kyoto',
        from: const CalendarDate(2027, 4, 14),
        until: const CalendarDate(2027, 4, 18),
      ),
    );
    await wallet.save(
      _booking(
        'b3',
        'Cancelled hostel',
        from: _first,
        until: const CalendarDate(2027, 4, 13),
        cancelledOn: const CalendarDate(2027, 3, 1),
      ),
    );
    await wallet.save(
      WalletItem(
        id: 'p1',
        kind: WalletKind.pass,
        title: 'Rail pass',
        validFrom: _first,
        validUntil: const CalendarDate(2027, 4, 18),
      ),
    );
  }
  return (book, wallet, trip);
}

Future<List<Uri>> _show(
  WidgetTester tester,
  TripBook book,
  WalletBook wallet,
  String tripId, {
  double width = 360,
}) async {
  phoneSurface(tester, width: width);
  final dialled = <Uri>[];
  await tester.pumpWidget(
    TripScope(
      book: book,
      child: WalletScope(
        book: wallet,
        child: localized(
          ArrivalScreen(
            tripId: tripId,
            openDialer: (u) async {
              dialled.add(u);
              return true;
            },
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return dialled;
}

Future<void> _reach(WidgetTester tester, Key key) => tester.scrollUntilVisible(
  find.byKey(key),
  200,
  scrollable: find.descendant(
    of: find.byKey(const Key('arrival-list')),
    matching: find.byType(Scrollable),
  ),
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'welcome.seen': true});
    useDiskRegistry();
  });

  final opened = <Uri>[];
  final original = openHereLink;
  setUp(() {
    opened.clear();
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
  });
  tearDown(() => openHereLink = original);

  test('the first night: a booking that covers the first day, not a later '
      'one, a cancelled one or a pass; with no trip dates, every booking to '
      'come', () async {
    final (_, wallet, trip) = await _trip();
    expect(
      arrivalBookings(
        trip,
        wallet.items,
        const CalendarDate(2027, 1, 2),
      ).map((b) => b.id),
      ['b1'],
    );
    final undated = Trip(
      id: 't',
      title: 'Somewhere',
      destination: 'JP',
      travelerIds: const [],
    );
    expect(
      arrivalBookings(
        undated,
        wallet.items,
        const CalendarDate(2027, 4, 15),
      ).map((b) => b.id),
      ['b2'],
      reason: 'b1 has ended by the 15th; b3 is cancelled',
    );
  });

  testWidgets('landing in Japan: the hotel with directions, the emergency '
      'numbers that dial, money and calling code with their dates, and the '
      'gaps named instead of guessed', (tester) async {
    final (book, wallet, trip) = await _trip();
    final dialled = await _show(tester, book, wallet, trip.id);

    expect(find.text('Arriving in Japan'), findsOneWidget);
    expect(find.byKey(const Key('arrival-saved')), findsOneWidget);
    expect(find.byKey(const Key('arrival-stay-b1')), findsOneWidget);
    expect(find.byKey(const Key('arrival-stay-b2')), findsNothing);
    expect(find.byKey(const Key('arrival-stay-b3')), findsNothing);
    expect(find.textContaining('1-19-1 Kabukicho'), findsOneWidget);
    expect(find.textContaining('Directions in your maps app'), findsOneWidget);

    await tester.tap(find.byKey(const Key('arrival-stay-b1')));
    await tester.pumpAndSettle();
    expect(
      opened.single.queryParameters['query'],
      'Hotel Gracery Shinjuku, 1-19-1 Kabukicho, Shinjuku',
    );

    expect(
      find.textContaining('fares in Japan have not been checked'),
      findsOneWidget,
    );
    await _reach(tester, const Key('arrival-call-110'));
    await tester.tap(find.byKey(const Key('arrival-call-110')));
    await tester.pumpAndSettle();
    expect(dialled.single.toString(), 'tel:110');
    expect(find.byKey(const Key('arrival-call-119')), findsOneWidget);
    await _reach(tester, const Key('arrival-emergency-source'));
    expect(find.textContaining('public source on 20'), findsOneWidget);

    await _reach(tester, const Key('arrival-currency'));
    expect(find.textContaining('JPY'), findsOneWidget);
    expect(find.text('+81'), findsOneWidget);
    await _reach(tester, const Key('arrival-facts-date'));
    expect(find.textContaining('public sources, as of 20'), findsOneWidget);
    await _reach(tester, const Key('arrival-scams-none'));
    expect(find.byKey(const Key('arrival-cash-none')), findsOneWidget);
    expect(
      find.textContaining('scams and local customs in Japan have not been'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('no booking for the first night: it says so and adds one to '
      'the Wallet', (tester) async {
    final (book, wallet, trip) = await _trip(withBookings: false);
    await _show(tester, book, wallet, trip.id, width: 320);
    expect(find.byKey(const Key('arrival-stay-none')), findsOneWidget);
    await tester.tap(find.byKey(const Key('arrival-stay-add')));
    await tester.pumpAndSettle();
    expect(find.byType(WalletEditorScreen), findsOneWidget);
  });

  testWidgets('a country TravelBuddy does not know: no briefing, no guess', (
    tester,
  ) async {
    final (book, wallet, trip) = await _trip(destination: 'XX');
    await _show(tester, book, wallet, trip.id);
    expect(find.byKey(const Key('arrival-no-country')), findsOneWidget);
    expect(find.byKey(const Key('arrival-title')), findsNothing);
  });

  test('Lina: the same facts as the page, the gaps named, and the page '
      'opens', () async {
    final (book, wallet, trip) = await _trip();
    await book.setActive(trip.id);
    final actions = buildAppActions(
      trips: book,
      medication: await currentMedication(),
      settings: await freshSettings(),
      wallet: wallet,
      clock: () => DateTime(2027, 1, 2),
    );
    final done = await actions.invoke(
      'trip.arrival',
      const {},
      origin: ActionOrigin.model,
    ) as ActionDone;
    final f = done.facts;
    expect(f['country'], 'Japan');
    expect(f['savedOnPhone'], isTrue);
    expect((f['firstNight']! as List).single, {
      'title': 'Hotel Gracery Shinjuku',
      'notes': '1-19-1 Kabukicho, Shinjuku',
      'from': '2027-04-12',
      'until': '2027-04-14',
    });
    expect(
      (f['emergency']! as List).map((e) => (e as Map)['number']),
      containsAll(['110', '119']),
    );
    expect(f['currencies'], ['JPY']);
    expect(f['callingCode'], '+81');
    expect(f['notReviewed'], ['fares', 'cashAndSim', 'scamsAndCustoms']);
    expect(
      done.record.result.show,
      Presentation(AppScreen.arrival, id: trip.id),
    );
    final spec = actions.specs.firstWhere((s) => s.name == 'trip.arrival');
    expect(spec.risk, ActionRisk.look);
    expect(spec.description, contains('never quote fares or scams'));

    await expectLater(
      actions.invoke('trip.arrival', const {
        'tripId': 'nope',
      }, origin: ActionOrigin.model),
      completion(isA<ActionInvalid>()),
    );
  });
}
