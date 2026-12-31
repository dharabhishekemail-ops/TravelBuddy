/// Lina shows a route on screen (Abhishek, 31-Dec-2026: "I asked Lina to
/// display a map from Pondicherry Airport to Le Café but she didn't").
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/location/directions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/shell/home_shell.dart';

import '../helpers.dart';

void main() {
  setUp(useDiskRegistry);
  tearDown(() => directionsState.route = null);

  Future<ActionRegistry> show(WidgetTester tester) async {
    phoneSurface(tester);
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

  testWidgets('Pondicherry airport to Le Café: the route is on screen and '
      'opens in Google Maps', (tester) async {
    final actions = await show(tester);
    final o = await actions.invoke('map.directions', const {
      'from': 'Puducherry Airport, Puducherry',
      'to': 'Le Café, Goubert Avenue, Puducherry',
      'mode': 'driving',
      'note': 'About 7 km, 20–25 minutes by taxi along the East Coast Road.',
    }, origin: ActionOrigin.model);
    await tester.pumpAndSettle();
    final facts = (o as ActionDone).facts;
    expect(facts['shown'], isTrue);
    expect(facts['mode'], 'driving');
    expect(find.byType(DirectionsScreen).hitTestable(), findsOne);
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-from'))).data,
      'Puducherry Airport, Puducherry',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-to'))).data,
      'Le Café, Goubert Avenue, Puducherry',
    );
    expect(find.textContaining('20–25 minutes'), findsOne);
    expect(find.text("Lina's note"), findsOne);

    final opened = <Uri>[];
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
    await tester.tap(find.byKey(const Key('dir-open')));
    final g = opened.single;
    expect(g.host, 'www.google.com');
    expect(g.path, '/maps/dir/');
    expect(g.queryParameters, {
      'api': '1',
      'origin': 'Puducherry Airport, Puducherry',
      'destination': 'Le Café, Goubert Avenue, Puducherry',
      'travelmode': 'driving',
    });

    // The traveler changes to public transport; the link follows.
    await tester.tap(find.byKey(const Key('dir-mode-transit')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('dir-open')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('dir-open')));
    expect(opened.last.queryParameters['travelmode'], 'transit');

    final shared = <String>[];
    shareHere = (t) async => shared.add(t);
    await tester.ensureVisible(find.byKey(const Key('dir-share')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('dir-share')));
    expect(
      shared.single,
      startsWith('Puducherry Airport, Puducherry → Le Café'),
    );
    expect(shared.single, contains('google.com/maps/dir'));
  });

  testWidgets('iPhone: Google Maps when installed, Apple Maps when not; '
      'from where the traveler is now', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
      hasGoogleMapsApp = () async => false;
    });
    final actions = await show(tester);
    await actions.invoke('map.directions', const {
      'to': 'Paradise Beach, Puducherry',
      'mode': 'walking',
    }, origin: ActionOrigin.model);
    await tester.pumpAndSettle();
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-from'))).data,
      'Where you are now',
    );
    expect(find.byKey(const Key('dir-note')), findsNothing);
    final opened = <Uri>[];
    openHereLink = (u) async {
      opened.add(u);
      return true;
    };
    hasGoogleMapsApp = () async => true;
    await tester.ensureVisible(find.byKey(const Key('dir-open')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('dir-open')));
    await tester.pump();
    expect(opened.single.scheme, 'comgooglemaps');
    expect(opened.single.queryParameters, {
      'daddr': 'Paradise Beach, Puducherry',
      'directionsmode': 'walking',
    });
    hasGoogleMapsApp = () async => false;
    await tester.tap(find.byKey(const Key('dir-open')));
    await tester.pump();
    expect(opened.last.host, 'maps.apple.com');
    expect(opened.last.queryParameters, {
      'daddr': 'Paradise Beach, Puducherry',
      'dirflg': 'w',
    });
    // Asking iOS fails: Apple Maps, never nothing.
    hasGoogleMapsApp = () async => throw StateError('no answer');
    await tester.tap(find.byKey(const Key('dir-open')));
    await tester.pump();
    expect(opened.last.host, 'maps.apple.com');
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets(
    'no destination, an unknown mode or a place too long is refused',
    (tester) async {
      final actions = await show(tester);
      for (final bad in [
        const {'to': '   '},
        const {'to': 'Le Café', 'mode': 'teleport'},
        {'to': 'x' * 201},
        {'to': 'Le Café', 'from': 'y' * 201},
      ]) {
        final o = await actions.invoke(
          'map.directions',
          bad,
          origin: ActionOrigin.model,
        );
        expect(o, isA<ActionInvalid>(), reason: '$bad');
      }
      expect(directionsState.route, isNull);
      // A long note is shortened, not refused.
      final o = await actions.invoke('map.directions', {
        'to': 'Le Café',
        'note': 'n' * 900,
      }, origin: ActionOrigin.model);
      expect(o, isA<ActionDone>());
      expect(directionsState.route!.note!.length, TravelRoute.maxNote);
      expect(directionsState.route!.mode, TravelMode.driving);
      await tester.pumpAndSettle();
    },
  );

  test('links for every travel mode', () {
    for (final (m, g, a) in [
      (TravelMode.driving, 'driving', 'd'),
      (TravelMode.walking, 'walking', 'w'),
      (TravelMode.transit, 'transit', 'r'),
      (TravelMode.bicycling, 'bicycling', 'c'),
    ]) {
      final r = TravelRoute(to: 'B', from: 'A', mode: m);
      expect(r.googleLink.queryParameters['travelmode'], g);
      expect(r.appleLink.queryParameters['dirflg'], a);
      expect(r.appleLink.queryParameters['saddr'], 'A');
      expect(r.googleAppLink.queryParameters['directionsmode'], g);
      expect(r.googleAppLink.queryParameters['saddr'], 'A');
    }
  });
}
