/// Lina shows the place she recommends (Abhishek, 31-Dec-2026: "when she
/// recommends a place, show a small picture of it ... in a live moving
/// canvas").
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/location/directions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/location/place_card.dart';
import 'package:travelbuddy/shell/home_shell.dart';

import '../helpers.dart';

const _cafe = {
  'name': 'Le Café',
  'city': 'Puducherry',
  'kind': 'cafe',
  'note':
      'Open all day on the seafront; try the filter coffee and a croissant.',
};

PlaceInfo _info(int photos) => PlaceInfo(
  name: 'Le Café',
  address: 'Goubert Ave, White Town, Puducherry 605001',
  lat: 11.9314,
  lng: 79.8378,
  mapsLink: Uri.parse('https://maps.google.com/?cid=1'),
  photos: [
    for (var i = 0; i < photos; i++)
      (
        image: Uri.parse('https://lh3.googleusercontent.com/p$i'),
        credits: [
          (
            name: 'Author $i',
            link: Uri.parse('https://maps.google.com/contrib/$i'),
          ),
        ],
      ),
  ],
);

/// Lets a pushed page arrive (its first frame is offstage) without waiting
/// for the slideshow, which never settles.
Future<void> arrive(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 150));
  }
}

void main() {
  setUp(useDiskRegistry);
  tearDown(() {
    placeLookup = null;
    placeState.ask = null;
    placeState.info = null;
    placeState.looking = false;
    directionsState.route = null;
  });

  Future<ActionRegistry> show(WidgetTester tester, {Size? size}) async {
    phoneSurface(
      tester,
      width: size?.width ?? 360,
      height: size?.height ?? 760,
    );
    final settings = await freshSettings();
    await tester.pumpWidget(
      TravelBuddyApp(
        settings: settings,
        book: await currentBook(),
        medication: await currentMedication(),
      ),
    );
    await tester.pumpAndSettle();
    return ActionScope.of(tester.element(find.byType(HomeShell)));
  }

  testWidgets('without photos: the card shows the place, her note, and opens '
      'directions, Google Maps and sharing', (tester) async {
    final actions = await show(tester);
    final o = await actions.invoke(
      'place.show',
      _cafe,
      origin: ActionOrigin.model,
    );
    await tester.pumpAndSettle();
    expect((o as ActionDone).facts, {
      'shown': true,
      'name': 'Le Café',
      'city': 'Puducherry',
    });
    expect(find.byType(PlaceScreen).hitTestable(), findsOne);
    expect(find.byKey(const Key('place-tile')), findsOne);
    expect(find.byIcon(Icons.local_cafe_outlined), findsOne);
    expect(
      tester.widget<Text>(find.byKey(const Key('place-address'))).data,
      'Puducherry',
    );
    expect(find.textContaining('filter coffee'), findsOne);
    expect(find.byKey(const Key('place-google-credit')), findsNothing);

    final opened = <Uri>[];
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
    await tester.ensureVisible(find.byKey(const Key('place-maps')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('place-maps')));
    expect(
      opened.single.toString(),
      'https://www.google.com/maps/search/?api=1&query=Le+Caf%C3%A9%2C+Puducherry',
    );

    final shared = <String>[];
    shareHere = (t) async => shared.add(t);
    await tester.ensureVisible(find.byKey(const Key('place-share')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('place-share')));
    expect(
      shared.single,
      startsWith('Le Café, Puducherry\nhttps://www.google.com/maps/search/'),
    );

    await tester.ensureVisible(find.byKey(const Key('place-directions')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('place-directions')));
    await tester.pumpAndSettle();
    expect(find.byType(DirectionsScreen).hitTestable(), findsOne);
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-to'))).data,
      'Le Café, Puducherry',
    );
  });

  testWidgets('with Google photos: they move one after another with each '
      "photographer's credit, Google's credit, and the address", (
    tester,
  ) async {
    final asked = <(String, String?)>[];
    placeLookup = (q, lang) async {
      asked.add((q, lang));
      return _info(3);
    };
    final actions = await show(tester);
    await actions.invoke('place.show', _cafe, origin: ActionOrigin.model);
    await arrive(tester);
    expect(asked.single, ('Le Café, Puducherry', 'en-US'));
    expect(find.byKey(const Key('place-photos')), findsOne);
    expect(find.text('Photo: Author 0'), findsOne);
    expect(find.text('Goubert Ave, White Town, Puducherry 605001'), findsOne);
    await tester.scrollUntilVisible(
      find.byKey(const Key('place-google-credit')),
      200,
      scrollable: find
          .ancestor(
            of: find.byKey(const Key('place-name')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Photos and place details from Google Maps'), findsOne);

    await tester.pump(PhotoCanvas.every);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Photo: Author 1'), findsOne);

    final opened = <Uri>[];
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
    await tester.ensureVisible(find.byKey(const Key('place-photo-credit')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('place-photo-credit')));
    expect(opened.single.toString(), 'https://maps.google.com/contrib/1');
    await tester.ensureVisible(find.byKey(const Key('place-maps')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('place-maps')));
    expect(
      opened.last.toString(),
      'https://maps.google.com/?cid=1',
      reason: "Google's own page",
    );

    await tester.ensureVisible(find.byKey(const Key('place-directions')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('place-directions')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-to'))).data,
      'Le Café, Goubert Ave, White Town, Puducherry 605001',
    );
    // Leaving stops the slideshow's timer (no pending timers at the end).
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('photos off, a limit or offline: the card still works, and a '
      'late answer for an earlier place is ignored', (tester) async {
    final first = Completer<PlaceInfo?>();
    var calls = 0;
    placeLookup = (q, lang) {
      calls++;
      if (calls == 1) return first.future;
      throw const WorkerRefused(LiveRefusal.dailyLimit);
    };
    final actions = await show(tester);
    await actions.invoke('place.show', _cafe, origin: ActionOrigin.model);
    await arrive(tester);
    expect(find.byType(CircularProgressIndicator), findsOne);
    await actions.invoke('place.show', const {
      'name': 'Grand Bazaar',
      'city': 'Puducherry',
      'kind': 'market',
    }, origin: ActionOrigin.model);
    await arrive(tester);
    first.complete(_info(2));
    await tester.pump();
    expect(placeState.ask?.name, 'Grand Bazaar');
    expect(placeState.info, isNull);
    expect(find.byIcon(Icons.storefront_outlined), findsWidgets);
    expect(find.byKey(const Key('place-photos')), findsNothing);
  });

  testWidgets('Lina is told plainly when she gives no name or too long a '
      'name; a long note is shortened', (tester) async {
    final actions = await show(tester);
    expect(
      await actions.invoke('place.show', const {
        'name': ' ',
      }, origin: ActionOrigin.model),
      isA<ActionInvalid>(),
    );
    expect(
      await actions.invoke('place.show', {
        'name': 'x' * 201,
      }, origin: ActionOrigin.model),
      isA<ActionInvalid>(),
    );
    await actions.invoke('place.show', {
      'name': 'Spice Market',
      'note': 'n' * 700,
    }, origin: ActionOrigin.model);
    expect(placeState.ask!.note!.length, PlaceAsk.maxNote);
    expect(placeState.ask!.note, endsWith('…'));
    expect(placeState.ask!.kind, PlaceKind.other);
    expect(placeState.ask!.query, 'Spice Market');
  });

  testWidgets('every kind has its own picture', (tester) async {
    expect(
      {for (final k in PlaceKind.values) kindIcon(k)}.length,
      PlaceKind.values.length,
    );
  });

  testWidgets('on an iPhone: Google Maps when installed, else Apple Maps', (
    tester,
  ) async {
    final opened = <Uri>[];
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
    const ask = PlaceAsk(
      name: 'Le Café',
      city: 'Puducherry',
      kind: PlaceKind.cafe,
    );
    hasGoogleMapsApp = () async => true;
    await openPlace(ask, null, TargetPlatform.iOS);
    expect(opened.last.scheme, 'comgooglemaps');
    expect(opened.last.queryParameters['q'], 'Le Café, Puducherry');
    hasGoogleMapsApp = () async => false;
    await openPlace(ask, null, TargetPlatform.iOS);
    expect(opened.last.host, 'maps.apple.com');
    hasGoogleMapsApp = () async => throw const SocketException('x');
    await openPlace(ask, null, TargetPlatform.iOS);
    expect(opened.last.host, 'maps.apple.com');
    await openPlace(ask, null, TargetPlatform.android);
    expect(opened.last.host, 'www.google.com');
  });

  for (final (name, size) in [
    ('small phone', const Size(320, 568)),
    ('tablet', const Size(820, 1180)),
  ]) {
    testWidgets('the card fits a $name', (tester) async {
      placeLookup = (q, lang) async => _info(2);
      final actions = await show(tester, size: size);
      await actions.invoke('place.show', _cafe, origin: ActionOrigin.model);
      await arrive(tester);
      expect(tester.takeException(), isNull);
      final photo = tester.getRect(find.byKey(const Key('place-photos')));
      expect(photo.width, lessThanOrEqualTo(size.width));
      expect(photo.width / photo.height, closeTo(4 / 3, 0.01));
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a phone held sideways: the photo becomes a wide banner that '
      'leaves room for the name and buttons', (tester) async {
    placeLookup = (q, lang) async => _info(2);
    final actions = await show(tester, size: const Size(874, 402));
    await actions.invoke('place.show', _cafe, origin: ActionOrigin.model);
    await arrive(tester);
    expect(tester.takeException(), isNull);
    final photo = tester.getRect(find.byKey(const Key('place-photos')));
    expect(photo.height, lessThanOrEqualTo(402 * 0.45 + 0.5));
    expect(photo.width, greaterThan(photo.height * 4 / 3));
    await tester.pumpWidget(const SizedBox());
  });
}
