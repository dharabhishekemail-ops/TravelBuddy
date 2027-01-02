/// Directions from one place to another, shown on screen when Lina explains
/// a route (Abhishek, 31-Dec-2026: "I asked Lina to display a map from
/// Pondicherry Airport to Le Café but she didn't... whatever Lina says
/// should reflect in the UI").
///
/// The live map, traffic and times open in the traveler's maps app through
/// Google's documented Maps URLs (no key, no cost; developers.google.com/
/// maps/documentation/urls): the Google Maps app first, Apple Maps on an
/// iPhone without it.  A map drawn
/// inside the app would need the Maps SDK key and billing (RELEASE_SETUP E).
library;

import 'package:material_ui/material_ui.dart';

import 'package:url_launcher/url_launcher.dart';

import '../core/action_registry.dart';
import '../guide/guide_name.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_fit.dart';
import '../theme/tb_layout.dart';
import 'here.dart' show openHereLink, shareHere;
import 'route_map.dart';

enum TravelMode { driving, walking, transit, bicycling }

/// A route request: where to, from where (null: where the traveler is now),
/// how, and Lina's short spoken advice about it.
class TravelRoute {
  const TravelRoute({
    required this.to,
    this.from,
    required this.mode,
    this.note,
  });

  final String to;
  final String? from;
  final TravelMode mode;
  final String? note;

  static const maxPlace = 200;
  static const maxNote = 600;

  TravelRoute withMode(TravelMode m) =>
      TravelRoute(to: to, from: from, mode: m, note: note);

  /// Google Maps directions (opens the app when installed, the web if not).
  Uri get googleLink => Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'origin': ?from,
    'destination': to,
    'travelmode': mode.name,
  });

  /// The Google Maps app on iPhone (its own link scheme).
  Uri get googleAppLink => Uri(
    scheme: 'comgooglemaps',
    queryParameters: {'saddr': ?from, 'daddr': to, 'directionsmode': mode.name},
  );

  /// Apple Maps directions; an empty start means the current location.
  Uri get appleLink => Uri.https('maps.apple.com', '/', {
    'saddr': ?from,
    'daddr': to,
    'dirflg': switch (mode) {
      TravelMode.driving => 'd',
      TravelMode.walking => 'w',
      TravelMode.transit => 'r',
      TravelMode.bicycling => 'c',
    },
  });
}

/// Whether the Google Maps app is on this iPhone (Info.plist lists the
/// comgooglemaps scheme so iOS may answer); replaceable in tests.
Future<bool> Function() hasGoogleMapsApp = () =>
    canLaunchUrl(Uri(scheme: 'comgooglemaps', path: '//'));

/// Opens the route in the traveler's maps app: Google Maps first; on an
/// iPhone without it, Apple Maps.  On Android the Google link opens the
/// Maps app, or the browser when it is missing.
Future<bool> openRoute(TravelRoute r, TargetPlatform platform) async {
  if (platform != TargetPlatform.iOS) return openHereLink(r.googleLink);
  bool google;
  try {
    google = await hasGoogleMapsApp();
  } on Object {
    google = false; // iOS could not say: Apple Maps is always there.
  }
  return openHereLink(google ? r.googleAppLink : r.appleLink);
}

/// Opens the traveler's maps app searching near where they are for
/// [query] (for example "police station"): Google Maps first; on an iPhone
/// without it, Apple Maps.  The maps app, not TravelBuddy, reads the
/// location and names the places.
Future<bool> openNearby(String query, TargetPlatform platform) async {
  final google = Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': query,
  });
  if (platform != TargetPlatform.iOS) return openHereLink(google);
  bool app;
  try {
    app = await hasGoogleMapsApp();
  } on Object {
    app = false;
  }
  return openHereLink(
    app
        ? Uri(scheme: 'comgooglemaps', queryParameters: {'q': query})
        : Uri.https('maps.apple.com', '/', {'q': query}),
  );
}

/// The route on screen; Lina's action sets it, the screen reads it.
class DirectionsState extends ChangeNotifier {
  TravelRoute? route;

  void show(TravelRoute r) {
    route = r;
    notifyListeners();
  }
}

final directionsState = DirectionsState();

String? _place(Object? v, String name) {
  if (v == null) return null;
  final s = '$v'.trim();
  if (s.isEmpty) return null;
  if (s.length > TravelRoute.maxPlace) {
    throw ArgumentError.value(
      v,
      name,
      'at most ${TravelRoute.maxPlace} characters',
    );
  }
  return s;
}

List<AppAction> directionsActions() => [
  AppAction(
    const ActionSpec(
      name: 'map.directions',
      description:
          'Shows a route on screen: where to, from where, and how, with buttons '
          'that open the live map, traffic and times in the traveler\'s maps '
          'app.  Use it whenever the traveler asks for a map, a route, the way '
          'somewhere, or how to get from one place to another, so they see it '
          'as well as hear it.  Give places as full names with the city '
          '("Puducherry Airport, Puducherry", "Le Café, Goubert Avenue, '
          'Puducherry").  Leave "from" out to start where the traveler is now.  '
          'Put your short advice (best way, rough time and fare, what to watch '
          'for) in "note".',
      params: [
        ParamSpec(
          'to',
          ParamKind.text,
          'Where the route ends: a place name with its city.',
          required: true,
        ),
        ParamSpec(
          'from',
          ParamKind.text,
          'Where it starts; leave out for where the traveler is now.',
        ),
        ParamSpec(
          'mode',
          ParamKind.choice,
          'How they travel; driving includes taxis.',
          choices: ['driving', 'walking', 'transit', 'bicycling'],
        ),
        ParamSpec(
          'note',
          ParamKind.text,
          'Your short advice about this route, in the traveler\'s language.',
        ),
      ],
      risk: ActionRisk.look,
    ),
    (args) async {
      final to = _place(args.get<String>('to'), 'to');
      if (to == null) throw ArgumentError.value('', 'to', 'must not be empty');
      final from = _place(args.get<String>('from'), 'from');
      final mode = TravelMode.values.byName(
        args.get<String>('mode') ?? 'driving',
      );
      var note = args.get<String>('note')?.trim();
      if (note != null && note.isEmpty) note = null;
      if (note != null && note.length > TravelRoute.maxNote) {
        note = '${note.substring(0, TravelRoute.maxNote - 1)}…';
      }
      final route = TravelRoute(to: to, from: from, mode: mode, note: note);
      directionsState.show(route);
      return ActionResult(
        facts: {
          'shown': true,
          'to': to,
          'from': from ?? 'where the traveler is now',
          'mode': route.mode.name,
        },
        show: const Presentation(AppScreen.directions),
      );
    },
  ),
];

/// The route: from, to, how (the traveler can change it), Lina's note, and
/// the buttons to the maps app and to share.
class DirectionsScreen extends StatelessWidget {
  const DirectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.dirTitle)),
      body: PageColumn(
        child: ListenableBuilder(
          listenable: directionsState,
          builder: (context, _) {
            final route = directionsState.route;
            if (route == null) return const SizedBox.shrink();
            Widget end(IconData icon, String label, String text, Key key) =>
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(icon, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label, style: muted),
                          Text(
                            text,
                            key: key,
                            style: theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
            String modeLabel(TravelMode m) => switch (m) {
              TravelMode.driving => l.dirModeDriving,
              TravelMode.walking => l.dirModeWalking,
              TravelMode.transit => l.dirModeTransit,
              TravelMode.bicycling => l.dirModeBicycling,
            };
            IconData modeIcon(TravelMode m) => switch (m) {
              TravelMode.driving => Icons.local_taxi_outlined,
              TravelMode.walking => Icons.directions_walk,
              TravelMode.transit => Icons.directions_transit_outlined,
              TravelMode.bicycling => Icons.directions_bike,
            };
            return ListView(
              padding: kPagePadding,
              children: [
                const SizedBox(height: TbSpace.gap),
                RouteMap(route: route),
                end(
                  Icons.trip_origin,
                  l.dirFrom,
                  route.from ?? l.dirFromHere,
                  const Key('dir-from'),
                ),
                const SizedBox(height: TbSpace.card),
                end(Icons.place, l.dirTo, route.to, const Key('dir-to')),
                const SizedBox(height: TbSpace.section),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final m in TravelMode.values)
                      ChoiceChip(
                        key: Key('dir-mode-${m.name}'),
                        avatar: Icon(modeIcon(m), size: 18),
                        label: TbChipLabel(
                          modeLabel(m),
                          maxWidth: tbChipRowWidth(context),
                          avatar: true,
                        ),
                        selected: route.mode == m,
                        onSelected: (_) =>
                            directionsState.show(route.withMode(m)),
                      ),
                  ],
                ),
                if (route.note != null) ...[
                  const SizedBox(height: TbSpace.section),
                  Text(
                    l.dirNote(guideNameOf(context)),
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    route.note!,
                    key: const Key('dir-note'),
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
                const SizedBox(height: TbSpace.section),
                FilledButton.icon(
                  key: const Key('dir-open'),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(l.hereOpenMaps),
                  onPressed: () => openRoute(route, theme.platform),
                ),
                const SizedBox(height: TbSpace.gap),
                OutlinedButton.icon(
                  key: const Key('dir-share'),
                  icon: const Icon(Icons.ios_share),
                  label: Text(l.dirShare),
                  onPressed: () => shareHere(
                    '${route.from ?? ''} → ${route.to}\n${route.googleLink}'
                        .trim(),
                  ),
                ),
                const SizedBox(height: TbSpace.gap),
                Text(l.dirMapsNote, style: muted),
              ],
            );
          },
        ),
      ),
    );
  }
}
