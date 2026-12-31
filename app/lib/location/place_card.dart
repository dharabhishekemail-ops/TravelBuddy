/// A place Lina recommends, on screen (Abhishek, 31-Dec-2026: "when she
/// recommends a place, show a small picture of it - restaurants, cuisine,
/// shopping - in a live moving canvas").
///
/// Always: the name, Lina's note, Directions, Open in Maps (Google Maps
/// first, Apple Maps on an iPhone without it) and Share - free, no key.
/// With the server's places on (Google Places, RELEASE_SETUP G): Google's
/// own photos as a slow slideshow with each photographer's credit, the
/// address, and Google's credit line, as Google's terms require.  Photos
/// are shown, never stored.  No pictures are taken from websites.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../conversation/worker_client.dart';
import '../core/action_registry.dart';
import '../guide/guide_name.dart';
import '../l10n/app_localizations.dart';
import '../settings/app_settings.dart';
import '../theme/tb_layout.dart';
import 'directions.dart' show DirectionsScreen, hasGoogleMapsApp;
import 'here.dart' show openHereLink, shareHere;

enum PlaceKind {
  restaurant,
  cafe,
  street,
  shop,
  market,
  sight,
  museum,
  nature,
  beach,
  hotel,
  nightlife,
  other,
}

class PlaceAsk {
  const PlaceAsk({
    required this.name,
    this.city,
    required this.kind,
    this.note,
  });
  final String name;
  final String? city;
  final PlaceKind kind;
  final String? note;

  String get query => city == null ? name : '$name, $city';

  static const maxText = 200;
  static const maxNote = 600;
}

/// The place on screen; Lina's action sets it, the screen reads it.
class PlaceState extends ChangeNotifier {
  PlaceAsk? ask;
  PlaceInfo? info;
  bool looking = false;

  Future<void> show(PlaceAsk a, {String? language}) async {
    ask = a;
    info = null;
    final lookup = placeLookup;
    looking = lookup != null;
    notifyListeners();
    if (lookup == null) return;
    PlaceInfo? got;
    try {
      got = await lookup(a.query, language);
    } on Object {
      got = null; // Off, a limit, offline: the card works without photos.
    }
    if (ask != a) return; // another place was asked for meanwhile
    info = got;
    looking = false;
    notifyListeners();
  }
}

final placeState = PlaceState();

/// How a photo address becomes a picture; replaceable in tests (they have no
/// network).
ImageProvider Function(Uri) placePhoto = (u) => NetworkImage(u.toString());

/// Google's details for a place, when the server has places on; set at
/// start (main.dart), replaceable in tests.
Future<PlaceInfo?> Function(String query, String? language)? placeLookup;

IconData kindIcon(PlaceKind k) => switch (k) {
  PlaceKind.restaurant => Icons.restaurant,
  PlaceKind.cafe => Icons.local_cafe_outlined,
  PlaceKind.street => Icons.ramen_dining_outlined,
  PlaceKind.shop => Icons.shopping_bag_outlined,
  PlaceKind.market => Icons.storefront_outlined,
  PlaceKind.sight => Icons.account_balance_outlined,
  PlaceKind.museum => Icons.museum_outlined,
  PlaceKind.nature => Icons.park_outlined,
  PlaceKind.beach => Icons.beach_access_outlined,
  PlaceKind.hotel => Icons.hotel_outlined,
  PlaceKind.nightlife => Icons.nightlife_outlined,
  PlaceKind.other => Icons.place_outlined,
};

String? _text(String? v, String name, int max) {
  final s = v?.trim();
  if (s == null || s.isEmpty) return null;
  if (s.length > max) {
    throw ArgumentError.value(v, name, 'at most $max characters');
  }
  return s;
}

List<AppAction> placeActions(Locale Function() locale) => [
  AppAction(
    ActionSpec(
      name: 'place.show',
      description:
          'Shows a place you recommend on screen - a restaurant, café, street '
          'food stall, shop, market, sight, museum, beach, hotel - with its '
          'photos where available and buttons for directions and the maps '
          'app.  Call it for each place you suggest by name, so the traveler '
          'sees it as well as hears it.  Give the exact name and the city.  '
          'Put why you recommend it (what to try, when to go, rough price) in '
          '"note".',
      risk: ActionRisk.look,
      params: [
        const ParamSpec(
          'name',
          ParamKind.text,
          'The place\'s name as locals and maps know it.',
          required: true,
        ),
        const ParamSpec('city', ParamKind.text, 'Its city or area.'),
        ParamSpec(
          'kind',
          ParamKind.choice,
          'What it is.',
          choices: [for (final k in PlaceKind.values) k.name],
        ),
        const ParamSpec(
          'note',
          ParamKind.text,
          'Why you recommend it, in the traveler\'s language.',
        ),
      ],
    ),
    (a) async {
      final name = _text(a.get<String>('name'), 'name', PlaceAsk.maxText);
      if (name == null) {
        throw ArgumentError.value('', 'name', 'must not be empty');
      }
      final city = _text(a.get<String>('city'), 'city', PlaceAsk.maxText);
      var note = a.get<String>('note')?.trim();
      if (note != null && note.isEmpty) note = null;
      if (note != null && note.length > PlaceAsk.maxNote) {
        note = '${note.substring(0, PlaceAsk.maxNote - 1)}…';
      }
      final ask = PlaceAsk(
        name: name,
        city: city,
        kind: PlaceKind.values.byName(a.get<String>('kind') ?? 'other'),
        note: note,
      );
      unawaited(placeState.show(ask, language: locale().toLanguageTag()));
      return ActionResult(
        facts: {'shown': true, 'name': name, 'city': ?city},
        show: const Presentation(AppScreen.place),
      );
    },
  ),
];

/// Google Maps for the place (its own page when Google gave one, else a
/// search); Apple Maps on an iPhone without Google Maps.
Future<bool> openPlace(
  PlaceAsk ask,
  PlaceInfo? info,
  TargetPlatform platform,
) async {
  final google =
      info?.mapsLink ??
      Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': ask.query,
      });
  if (platform != TargetPlatform.iOS) return openHereLink(google);
  bool app;
  try {
    app = await hasGoogleMapsApp();
  } on Object {
    app = false;
  }
  if (app) {
    return openHereLink(
      Uri(scheme: 'comgooglemaps', queryParameters: {'q': ask.query}),
    );
  }
  return openHereLink(Uri.https('maps.apple.com', '/', {'q': ask.query}));
}

class PlaceScreen extends StatelessWidget {
  const PlaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return ListenableBuilder(
      listenable: placeState,
      builder: (context, _) {
        final ask = placeState.ask;
        final info = placeState.info;
        return Scaffold(
          appBar: AppBar(title: PageTitle(ask?.name ?? '')),
          body: PageColumn(
            child: ask == null
                ? const SizedBox.shrink()
                : ListView(
                    padding: kPagePadding,
                    children: [
                      const SizedBox(height: TbSpace.gap),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: MediaBox(
                          child: info != null && info.photos.isNotEmpty
                              ? PhotoCanvas(photos: info.photos)
                              : _Tile(
                                  kind: ask.kind,
                                  looking: placeState.looking,
                                ),
                        ),
                      ),
                      const SizedBox(height: TbSpace.section),
                      Text(
                        info?.name ?? ask.name,
                        key: const Key('place-name'),
                        style: theme.textTheme.headlineMedium,
                      ),
                      if ((info?.address ?? ask.city) case final where?) ...[
                        const SizedBox(height: 4),
                        Text(
                          where,
                          key: const Key('place-address'),
                          style: muted,
                        ),
                      ],
                      if (ask.note case final note?) ...[
                        const SizedBox(height: TbSpace.section),
                        Text(
                          l.dirNote(guideNameOf(context)),
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          note,
                          key: const Key('place-note'),
                          style: theme.textTheme.bodyLarge,
                        ),
                      ],
                      const SizedBox(height: TbSpace.section),
                      FilledButton.icon(
                        key: const Key('place-directions'),
                        icon: const Icon(Icons.directions_outlined),
                        label: Text(l.placeDirections),
                        onPressed: () async {
                          final navigator = Navigator.of(context);
                          await ActionScope.of(context)
                              .perform('map.directions', {
                                'to': info?.address == null
                                    ? ask.query
                                    : '${info!.name}, ${info.address}',
                              });
                          await navigator.push(
                            MaterialPageRoute<void>(
                              builder: (_) => const DirectionsScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: TbSpace.gap),
                      OutlinedButton.icon(
                        key: const Key('place-maps'),
                        icon: const Icon(Icons.map_outlined),
                        label: Text(l.hereOpenMaps),
                        onPressed: () => openPlace(ask, info, theme.platform),
                      ),
                      const SizedBox(height: TbSpace.gap),
                      OutlinedButton.icon(
                        key: const Key('place-share'),
                        icon: const Icon(Icons.ios_share),
                        label: Text(l.hereShare),
                        onPressed: () => shareHere(
                          '${ask.query}\n${info?.mapsLink ?? Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': ask.query})}',
                        ),
                      ),
                      if (info != null && info.photos.isNotEmpty) ...[
                        const SizedBox(height: TbSpace.section),
                        Text(
                          l.placePhotosGoogle,
                          key: const Key('place-google-credit'),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        );
      },
    );
  }
}

/// Without photos: the kind of place, drawn large on a soft gradient.
class _Tile extends StatelessWidget {
  const _Tile({required this.kind, required this.looking});
  final PlaceKind kind;
  final bool looking;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return DecoratedBox(
      key: const Key('place-tile'),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.primaryContainer, c.tertiaryContainer],
        ),
      ),
      child: Center(
        child: looking
            ? const CircularProgressIndicator()
            : Icon(kindIcon(kind), size: 96, color: c.onPrimaryContainer),
      ),
    );
  }
}

/// Google's photos of the place, one after another with a slow drift (still
/// with reduced motion), each with its photographer's credit.
class PhotoCanvas extends StatefulWidget {
  const PhotoCanvas({super.key, required this.photos});
  final List<({Uri image, List<PhotoCredit> credits})> photos;

  static const every = Duration(seconds: 5);

  @override
  State<PhotoCanvas> createState() => _PhotoCanvasState();
}

class _PhotoCanvasState extends State<PhotoCanvas> {
  final _pages = PageController();
  Timer? _timer;
  int _at = 0;

  @override
  void initState() {
    super.initState();
    if (widget.photos.length > 1) {
      _timer = Timer.periodic(PhotoCanvas.every, (_) {
        if (!mounted || !_pages.hasClients) return;
        final next = (_at + 1) % widget.photos.length;
        unawaited(
          _pages.animateToPage(
            next,
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOutCubic,
          ),
        );
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still =
        (SettingsScope.maybeOf(context)?.reduceMotion ?? false) ||
        MediaQuery.disableAnimationsOf(context);
    final l = AppLocalizations.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          key: const Key('place-photos'),
          controller: _pages,
          itemCount: widget.photos.length,
          onPageChanged: (i) => setState(() => _at = i),
          itemBuilder: (context, i) => _Drift(
            still: still || i != _at,
            child: Image(
              image: placePhoto(widget.photos[i].image),
              key: Key('place-photo-$i'),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => const SizedBox.shrink(),
            ),
          ),
        ),
        if (widget.photos[_at].credits.isNotEmpty)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0x99000000)],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 20, 14, 10),
                child: GestureDetector(
                  key: const Key('place-photo-credit'),
                  onTap: () {
                    final link = widget.photos[_at].credits.first.link;
                    if (link != null) unawaited(openHereLink(link));
                  },
                  child: Text(
                    l.placePhotoBy(
                      widget.photos[_at].credits.map((c) => c.name).join(', '),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (widget.photos.length > 1)
          Positioned(
            top: 10,
            right: 12,
            child: Row(
              children: [
                for (var i = 0; i < widget.photos.length; i++)
                  Container(
                    margin: const EdgeInsets.only(left: 4),
                    width: i == _at ? 14 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Color(i == _at ? 0xFFFFFFFF : 0x88FFFFFF),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A slow zoom across the photo while it is shown.
class _Drift extends StatelessWidget {
  const _Drift({required this.still, required this.child});
  final bool still;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 1, end: still ? 1 : 1.08),
    duration: still ? Duration.zero : PhotoCanvas.every,
    curve: Curves.easeOut,
    builder: (context, scale, child) =>
        Transform.scale(scale: scale, child: child),
    child: child,
  );
}
