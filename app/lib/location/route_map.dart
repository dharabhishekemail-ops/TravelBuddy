/// The route drawn on a live Google map inside the app (Abhishek,
/// 31-Dec-2026: "embedding Google Map as a fragment inside the app, so that
/// in a canvas it shows what needs to be shown").
///
/// Shown only when both are true: the phone's map is set up with a key (the
/// phone itself says so - MainActivity.kt / AppDelegate.swift - because
/// Google's map stops the app without one), and the server has routes on
/// (Routes API, billed after its free allowance).  Otherwise nothing is
/// drawn and the Directions screen works as before, with Open in Maps.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../conversation/worker_client.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import 'directions.dart';
import 'here.dart' show hereState;

/// Whether this phone's map has a key; asked once.  Replaceable in tests.
Future<bool> Function() mapsReady = phoneMapsReady;

const _maps = MethodChannel('travelbuddy/maps');
Future<bool>? _asked;

/// The phone's answer, asked once.
Future<bool> phoneMapsReady() => _asked ??= _maps
    .invokeMethod<bool>('ready')
    .then((v) => v ?? false, onError: (Object _) => false);

/// The route's line from the server; replaceable in tests.  Null: no line.
Future<RouteInfo?> Function(TravelRoute route, String language)? routeLine;

/// Whether the server has routes on; the app asks it once.  Replaceable in
/// tests.
Future<bool> Function() routesOn = () async => false;

/// Draws the map; replaceable in tests (a platform view cannot run there).
Widget Function(List<LatLng> line, LatLngBounds bounds) mapView = (
  line,
  bounds,
) => _GoogleRouteMap(line: line, bounds: bounds);

/// Google's encoded polyline format (developers.google.com/maps/
/// documentation/utilities/polylinealgorithm).
List<LatLng> decodePolyline(String encoded) {
  final points = <LatLng>[];
  var index = 0, lat = 0, lng = 0;
  int next() {
    var result = 0, shift = 0, b = 0;
    do {
      if (index >= encoded.length) throw const FormatException('cut short');
      b = encoded.codeUnitAt(index++) - 63;
      result |= (b & 0x1f) << shift;
      shift += 5;
    } while (b >= 0x20);
    return (result & 1) != 0 ? ~(result >> 1) : result >> 1;
  }

  while (index < encoded.length) {
    lat += next();
    lng += next();
    points.add(LatLng(lat / 1e5, lng / 1e5));
  }
  return points;
}

LatLngBounds boundsOf(List<LatLng> points) {
  var s = 90.0, w = 180.0, n = -90.0, e = -180.0;
  for (final p in points) {
    s = math.min(s, p.latitude);
    n = math.max(n, p.latitude);
    w = math.min(w, p.longitude);
    e = math.max(e, p.longitude);
  }
  return LatLngBounds(southwest: LatLng(s, w), northeast: LatLng(n, e));
}

String _duration(int seconds, AppLocalizations l) {
  final minutes = math.max(1, (seconds / 60).round());
  if (minutes < 60) return l.dirMinutes(minutes);
  return l.dirHoursMinutes(minutes ~/ 60, minutes % 60);
}

String _distance(int meters) => meters < 1000
    ? '$meters m'
    : '${(meters / 1000).toStringAsFixed(meters < 10000 ? 1 : 0)} km';

/// The map card on the Directions screen, or nothing.
class RouteMap extends StatefulWidget {
  const RouteMap({super.key, required this.route});
  final TravelRoute route;

  @override
  State<RouteMap> createState() => _RouteMapState();
}

class _RouteMapState extends State<RouteMap> {
  RouteInfo? _line;
  bool _loading = false;
  TravelRoute? _for;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  @override
  void didUpdateWidget(RouteMap old) {
    super.didUpdateWidget(old);
    _load();
  }

  Future<void> _load() async {
    final route = widget.route;
    if (_for == route) return;
    _for = route;
    final fetch = routeLine;
    if (fetch == null) return;
    final language = Localizations.localeOf(context).toLanguageTag();
    setState(() => _line = null);
    RouteInfo? got;
    try {
      if (await routesOn() && await mapsReady()) {
        if (mounted && _for == route) setState(() => _loading = true);
        got = await fetch(route, language);
      }
    } on Object {
      got = null; // Busy, a limit, offline: the screen works without it.
    }
    if (!mounted || _for != route) return;
    setState(() {
      _line = got;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final line = _line;
    final theme = Theme.of(context);
    if (line == null && !_loading) return const SizedBox.shrink();
    List<LatLng> points;
    try {
      points = line == null ? const [] : decodePolyline(line.polyline);
    } on FormatException {
      points = const [];
    }
    if (line != null && points.length < 2) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.section),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: ColoredBox(
                color: theme.colorScheme.surfaceContainer,
                child: line == null
                    ? const Center(child: CircularProgressIndicator())
                    : KeyedSubtree(
                        key: const Key('dir-map'),
                        child: mapView(points, boundsOf(points)),
                      ),
              ),
            ),
          ),
          if (line != null) ...[
            const SizedBox(height: 8),
            Text(
              '${_duration(line.seconds, l)}'
              ' · ${_distance(line.meters)} · ${l.dirMapByGoogle}',
              key: const Key('dir-map-summary'),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The server's route for [route]: from where the traveler is now when no
/// start is given and their position is known, else by place names.
Future<RouteInfo?> routeFromServer(
  WorkerClient server,
  TravelRoute route,
  String language,
) {
  final here = hereState.here;
  final Object? origin =
      route.from ?? (here == null ? null : (here.latitude, here.longitude));
  if (origin == null) return Future.value(null);
  return server.route(
    origin: origin,
    destination: route.to,
    mode: route.mode.name,
    language: language,
  );
}

class _GoogleRouteMap extends StatelessWidget {
  const _GoogleRouteMap({required this.line, required this.bounds});
  final List<LatLng> line;
  final LatLngBounds bounds;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return GoogleMap(
      initialCameraPosition: CameraPosition(target: line.first, zoom: 13),
      onMapCreated: (c) => unawaited(
        Future<void>.delayed(const Duration(milliseconds: 300)).then(
          (_) => c.animateCamera(CameraUpdate.newLatLngBounds(bounds, 48)),
        ),
      ),
      polylines: {
        Polyline(
          polylineId: const PolylineId('route'),
          points: line,
          color: color,
          width: 6,
        ),
      },
      markers: {
        Marker(markerId: const MarkerId('from'), position: line.first),
        Marker(
          markerId: const MarkerId('to'),
          position: line.last,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      },
      myLocationButtonEnabled: false,
      mapToolbarEnabled: false,
      zoomControlsEnabled: false,
    );
  }
}
