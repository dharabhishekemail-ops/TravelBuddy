/// The route on a live map inside the app, shown only when the phone has a
/// map key and the server has routes on.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travelbuddy/app.dart';
import 'package:travelbuddy/conversation/worker_client.dart';
import 'package:travelbuddy/core/action_registry.dart';
import 'package:travelbuddy/core/actions.dart';
import 'package:travelbuddy/location/directions.dart';
import 'package:travelbuddy/location/here.dart';
import 'package:travelbuddy/location/route_map.dart';
import 'package:travelbuddy/shell/home_shell.dart';

import '../helpers.dart';

// Google's own example (developers.google.com polyline algorithm page).
const _example = '_p~iF~ps|U_ulLnnqC_mqNvxq`@';

void main() {
  setUp(useDiskRegistry);
  tearDown(() {
    directionsState.route = null;
    routeLine = null;
    routesOn = () async => false;
    mapsReady = () async => false;
    mapView = (line, bounds) => const SizedBox();
  });

  test("decodes Google's polyline format", () {
    final p = decodePolyline(_example);
    expect(p, const [
      LatLng(38.5, -120.2),
      LatLng(40.7, -120.95),
      LatLng(43.252, -126.453),
    ]);
    expect(decodePolyline(''), isEmpty);
    expect(() => decodePolyline('_p~iF~ps|U_'), throwsFormatException);
    final b = boundsOf(p);
    expect(b.southwest, const LatLng(38.5, -126.453));
    expect(b.northeast, const LatLng(43.252, -120.2));
  });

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

  const airport = {
    'from': 'Puducherry Airport, Puducherry',
    'to': 'Le Café, Goubert Avenue, Puducherry',
    'mode': 'driving',
  };

  testWidgets('with a key and routes on: the line is drawn on the map with '
      'the time and distance', (tester) async {
    final asked = <(TravelRoute, String)>[];
    List<LatLng>? drawn;
    routesOn = () async => true;
    mapsReady = () async => true;
    routeLine = (r, lang) async {
      asked.add((r, lang));
      return const RouteInfo(polyline: _example, seconds: 1395, meters: 7100);
    };
    mapView = (line, bounds) {
      drawn = line;
      return const ColoredBox(color: Color(0xFF88AA88));
    };
    final actions = await show(tester);
    await actions.invoke('map.directions', airport, origin: ActionOrigin.model);
    await tester.pumpAndSettle();
    expect(asked.single.$1.to, 'Le Café, Goubert Avenue, Puducherry');
    expect(asked.single.$2, 'en');
    expect(find.byKey(const Key('dir-map')), findsOne);
    expect(drawn, hasLength(3));
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-map-summary'))).data,
      '23 min\u00A0· 7.1 km\u00A0· Route: Google',
    );

    // A new mode asks again, for that mode.
    await tester.tap(find.byKey(const Key('dir-mode-walking')));
    await tester.pumpAndSettle();
    expect(asked.last.$1.mode, TravelMode.walking);
  });

  testWidgets('no key on the phone, routes off, no line, Google busy or a '
      'broken line: no map, and the screen works as before', (tester) async {
    final cases =
        <
          (
            Future<bool> Function(),
            Future<bool> Function(),
            Future<RouteInfo?> Function(),
          )
        >[
          (
            () async => true,
            () async => false,
            () async =>
                const RouteInfo(polyline: _example, seconds: 1, meters: 1),
          ),
          (
            () async => false,
            () async => true,
            () async =>
                const RouteInfo(polyline: _example, seconds: 1, meters: 1),
          ),
          (() async => true, () async => true, () async => null),
          (
            () async => true,
            () async => true,
            () async => throw const WorkerRefused(LiveRefusal.dailyLimit),
          ),
          (
            () async => true,
            () async => true,
            () async =>
                const RouteInfo(polyline: '_p~iF', seconds: 1, meters: 1),
          ),
          (
            () async => true,
            () async => true,
            () async =>
                const RouteInfo(polyline: '_p~iF~ps|U_', seconds: 1, meters: 1),
          ),
        ];
    final actions = await show(tester);
    for (final (on, ready, line) in cases) {
      routesOn = on;
      mapsReady = ready;
      routeLine = (r, lang) => line();
      await actions.invoke(
        'map.directions',
        airport,
        origin: ActionOrigin.model,
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('dir-map')), findsNothing);
      expect(find.byKey(const Key('dir-open')), findsOne);
      Navigator.of(tester.element(find.byType(DirectionsScreen))).pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('while the line is on its way a placeholder holds its place; '
      'a long route reads in hours', (tester) async {
    final line = Completer<RouteInfo?>();
    routesOn = () async => true;
    mapsReady = () async => true;
    routeLine = (r, lang) => line.future;
    final actions = await show(tester);
    await actions.invoke('map.directions', airport, origin: ActionOrigin.model);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(CircularProgressIndicator), findsOne);
    line.complete(
      const RouteInfo(
        polyline: _example,
        seconds: 3 * 3600 + 25 * 60,
        meters: 312400,
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester.widget<Text>(find.byKey(const Key('dir-map-summary'))).data,
      '3 h 25 min\u00A0· 312 km\u00A0· Route: Google',
    );
  });

  testWidgets('the phone is asked once whether its map has a key', (
    tester,
  ) async {
    var asked = 0;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('travelbuddy/maps'), (
          call,
        ) async {
          asked++;
          return call.method == 'ready' ? true : null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('travelbuddy/maps'),
            null,
          ),
    );
    expect(await phoneMapsReady(), isTrue);
    expect(await phoneMapsReady(), isTrue);
    expect(asked, 1);
  });

  test('the route from the server: from where the traveler is when no start '
      'is given, else nothing to ask', () async {
    final sent = <Map<String, Object?>>[];
    final server = WorkerClient(
      Uri.parse('https://travelbuddy.test'),
      send: (m, u, h, b) async {
        if (u.path == '/v1/install') return (200, '{"token":"i"}');
        sent.add((jsonDecode(b!) as Map).cast<String, Object?>());
        return (
          200,
          '{"found":true,"seconds":60,"meters":500,"polyline":"$_example"}',
        );
      },
    );
    const route = TravelRoute(
      to: 'Le Café, Puducherry',
      mode: TravelMode.driving,
    );
    hereState.here = null;
    expect(await routeFromServer(server, route, 'en'), isNull);
    expect(sent, isEmpty);
    final r = await routeFromServer(
      server,
      const TravelRoute(
        to: 'Le Café, Puducherry',
        from: 'Puducherry Airport',
        mode: TravelMode.driving,
      ),
      'en',
    );
    expect(r?.meters, 500);
    expect(sent.single, {
      'origin': 'Puducherry Airport',
      'destination': 'Le Café, Puducherry',
      'mode': 'driving',
      'language': 'en',
    });
  });
}
