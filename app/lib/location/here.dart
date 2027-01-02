import 'dart:async';

import 'package:geocoding/geocoding.dart' as geo;
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/action_registry.dart';
import '../guide/guide_name.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_field.dart';
import '../theme/tb_layout.dart';
import '../widgets/run_safely.dart';

/// Where the traveler is (30-Dec-2026, Abhishek: "can you point me to the
/// nearest kiosk, I am standing in Dum Dum metro station" - Lina could not
/// know).  Only when the traveler or Lina asks, while the app is in use;
/// never in the background and never stored.  The phone's own geocoder turns
/// the position into a place name in the app's language (no key, no cost).
class Here {
  const Here({
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.at,
    this.place,
  });

  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final DateTime at;

  /// "Dum Dum, Kolkata, West Bengal, India", when the geocoder knows it.
  final String? place;

  /// Rounded to three decimals (about 100 m): enough for "the nearest
  /// kiosk", and what Lina is told.
  double get lat3 => (latitude * 1000).round() / 1000;
  double get lon3 => (longitude * 1000).round() / 1000;

  /// Opens in Google Maps (the app or the browser) on both platforms.
  Uri get mapsLink => Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': '$lat3,$lon3',
  });
}

/// Why there is no position.
enum HereProblem { off, denied, failed }

class HereUnavailable implements Exception {
  const HereUnavailable(this.problem);
  final HereProblem problem;
  @override
  String toString() => 'location ${problem.name}';
}

/// Finds where the phone is; replaceable in tests.
abstract class Locator {
  Future<Here> locate(Locale locale);
  Future<void> openSettings(HereProblem problem);
}

class PhoneLocator implements Locator {
  @override
  Future<Here> locate(Locale locale) async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const HereUnavailable(HereProblem.off);
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Asked just when it is needed (ACC-03).
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever ||
        permission == LocationPermission.unableToDetermine) {
      throw const HereUnavailable(HereProblem.denied);
    }
    final Position p;
    try {
      p = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
    } on Object {
      throw const HereUnavailable(HereProblem.failed);
    }
    String? place;
    try {
      final marks = await geo.Geocoding(locale: locale)
          .placemarkFromCoordinates(p.latitude, p.longitude);
      place = placeName(marks.firstOrNull);
    } on Object {
      place = null; // The position is still useful without a name.
    }
    return Here(
      latitude: p.latitude,
      longitude: p.longitude,
      accuracyMeters: p.accuracy,
      at: p.timestamp.toUtc(),
      place: place,
    );
  }

  @override
  Future<void> openSettings(HereProblem problem) async {
    await (problem == HereProblem.off
        ? Geolocator.openLocationSettings()
        : Geolocator.openAppSettings());
  }
}

/// A place name from a placemark: the most specific parts first, no repeats.
String? placeName(geo.Placemark? m) {
  if (m == null) return null;
  final parts = <String>[];
  for (final p in [
    m.name,
    m.subLocality,
    m.locality,
    m.administrativeArea,
    m.country,
  ]) {
    final v = (p ?? '').trim();
    if (v.isEmpty || parts.contains(v)) continue;
    // A street number alone ("12") says nothing to a traveler.
    if (RegExp(r'^\d+$').hasMatch(v)) continue;
    parts.add(v);
  }
  return parts.isEmpty ? null : parts.join(', ');
}

/// The app's locator; tests replace it.
Locator locator = PhoneLocator();

/// The last answer, for the screen: a position, a problem, or still finding.
class HereState extends ChangeNotifier {
  Here? here;
  HereProblem? problem;
  bool finding = false;

  /// Where the traveler said they are, typed on the screen when the phone's
  /// location is refused, off or failed (ACC-03): used until a position is
  /// found.  Never sent anywhere by itself.
  String? typed;

  void useTyped(String place) {
    final p = place.trim();
    typed = p.isEmpty ? null : p;
    notifyListeners();
  }

  Future<Here?> find(Locale locale) async {
    finding = true;
    problem = null;
    notifyListeners();
    try {
      here = await locator.locate(locale);
      return here;
    } on HereUnavailable catch (e) {
      problem = e.problem;
      return null;
    } finally {
      finding = false;
      notifyListeners();
    }
  }
}

final hereState = HereState();

/// Lina's action: where the traveler is now (look; shows the screen).
List<AppAction> locationActions(Locale Function() locale) => [
  AppAction(
    const ActionSpec(
      name: 'location.here',
      description:
          'Where the traveler is now, from the phone\'s location (asks their '
          'permission the first time).  Use it when an answer depends on '
          'where they are: the nearest kiosk, exit, toilet, pharmacy, how to '
          'get somewhere from here.  Gives a place name and a position '
          'rounded to about 100 m, and opens a screen showing it; when '
          'location is not allowed it may give the place the traveler typed '
          'there instead, with no position.',
      risk: ActionRisk.look,
    ),
    (_) async {
      // A typed place stands until the traveler taps Find me again: Lina
      // asking does not bring the permission question back.
      final typed = hereState.typed;
      final here = typed == null ? await hereState.find(locale()) : null;
      return ActionResult(
        facts: here == null && typed != null
            ? {
                'known': true,
                'place': typed,
                'source':
                    'typed by the traveler; the phone\'s location is not '
                    'available, so there is no position',
              }
            : here == null
            ? {
                'known': false,
                'reason': switch (hereState.problem) {
                  HereProblem.off => 'location is switched off on the phone',
                  HereProblem.denied =>
                    'the traveler did not allow location; ask where they are',
                  _ => 'the position could not be found; ask where they are',
                },
              }
            : {
                'known': true,
                'place': ?here.place,
                'latitude': here.lat3,
                'longitude': here.lon3,
                'accuracyMeters': here.accuracyMeters.round(),
                'at': here.at.toIso8601String(),
              },
        show: const Presentation(AppScreen.here),
      );
    },
  ),
];

/// Where you are: the place, how sure, when; Open in Maps and Share (to show
/// a driver or send to someone).  Finds the position when opened if there
/// is none yet.
class HereScreen extends StatefulWidget {
  const HereScreen({super.key});

  @override
  State<HereScreen> createState() => _HereScreenState();
}

class _HereScreenState extends State<HereScreen> {
  final _typed = TextEditingController();

  @override
  void dispose() {
    _typed.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Finds the position when opened with none yet, but never asks again
    // on its own after a refusal or a typed place: the traveler just
    // answered (Android would show its dialog a second time).
    if (hereState.here == null &&
        !hereState.finding &&
        hereState.problem == null &&
        hereState.typed == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_find());
      });
    }
  }

  Future<void> _find() =>
      ActionScope.of(context)
          .perform('location.here', const {})
          .then((_) {}, onError: (Object _) {});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.hereTitle)),
      body: PageColumn(
        child: ListenableBuilder(
          listenable: hereState,
          builder: (context, _) {
            final here = hereState.here;
            final problem = hereState.problem;
            final children = <Widget>[];
            if (hereState.finding) {
              children.addAll([
                const SizedBox(height: TbSpace.section),
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: TbSpace.gap),
                Center(
                  child: Text(
                    l.hereFinding,
                    key: const Key('here-finding'),
                    style: muted,
                  ),
                ),
              ]);
            } else if (problem != null && hereState.typed == null) {
              children.addAll([
                const SizedBox(height: TbSpace.gap),
                Text(
                  switch (problem) {
                    HereProblem.off => l.hereOff,
                    HereProblem.denied => l.hereDenied,
                    HereProblem.failed => l.hereFailed,
                  },
                  key: const Key('here-problem'),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: TbSpace.card),
                if (problem != HereProblem.failed)
                  OutlinedButton.icon(
                    key: const Key('here-settings'),
                    icon: const Icon(Icons.settings_outlined),
                    label: Text(l.hereOpenSettings),
                    onPressed: () => locator.openSettings(problem),
                  ),
                // A way that needs no permission (ACC-03): say where you are.
                const SizedBox(height: TbSpace.section),
                TbLabelled(
                  label: l.hereTypeLabel,
                  base: InputDecoration(
                    border: const OutlineInputBorder(),
                    helperText: l.hereTypeHint,
                  ),
                  field: (d) => TextField(
                    key: const Key('here-type'),
                    controller: _typed,
                    decoration: d,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (v) => hereState.useTyped(v),
                  ),
                ),
                const SizedBox(height: TbSpace.gap),
                FilledButton.icon(
                  key: const Key('here-type-use'),
                  icon: const Icon(Icons.check),
                  label: Text(l.hereTypeUse),
                  onPressed: () => hereState.useTyped(_typed.text),
                ),
              ]);
            } else if (here == null && hereState.typed != null) {
              final typed = hereState.typed!;
              final link = Uri.https('www.google.com', '/maps/search/', {
                'api': '1',
                'query': typed,
              });
              children.addAll([
                const SizedBox(height: TbSpace.gap),
                FitWordsText(
                  typed,
                  key: const Key('here-place'),
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l.hereTypedNote(guideNameOf(context)),
                  key: const Key('here-typed-note'),
                  style: muted,
                ),
                const SizedBox(height: TbSpace.section),
                FilledButton.icon(
                  key: const Key('here-maps'),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(l.hereOpenMaps),
                  onPressed: () => openHereLink(link),
                ),
                const SizedBox(height: TbSpace.gap),
                OutlinedButton.icon(
                  key: const Key('here-share'),
                  icon: const Icon(Icons.ios_share),
                  label: Text(l.hereShare),
                  onPressed: () => shareHere('$typed\n$link'),
                ),
                const SizedBox(height: TbSpace.gap),
                TextButton.icon(
                  key: const Key('here-type-again'),
                  icon: const Icon(Icons.edit_location_alt_outlined),
                  label: Text(l.hereTypeAgain),
                  onPressed: () {
                    _typed.text = typed;
                    hereState.useTyped('');
                  },
                ),
              ]);
            } else if (here != null) {
              final time = MaterialLocalizations.of(context).formatTimeOfDay(
                TimeOfDay.fromDateTime(here.at.toLocal()),
                alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(
                  context,
                ),
              );
              children.addAll([
                const SizedBox(height: TbSpace.gap),
                FitWordsText(
                  here.place ?? '${here.lat3}, ${here.lon3}',
                  key: const Key('here-place'),
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '${here.lat3}, ${here.lon3}\u00A0· '
                  '${l.hereWithin(here.accuracyMeters.round())}\u00A0· '
                  '${l.hereAt(time)}',
                  key: const Key('here-detail'),
                  style: muted,
                ),
                const SizedBox(height: TbSpace.section),
                FilledButton.icon(
                  key: const Key('here-maps'),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(l.hereOpenMaps),
                  onPressed: () => openHereLink(here.mapsLink),
                ),
                const SizedBox(height: TbSpace.gap),
                OutlinedButton.icon(
                  key: const Key('here-share'),
                  icon: const Icon(Icons.ios_share),
                  label: Text(l.hereShare),
                  onPressed: () =>
                      shareHere('${here.place ?? ''}\n${here.mapsLink}'.trim()),
                ),
              ]);
            }
            children.addAll([
              const SizedBox(height: TbSpace.gap),
              TextButton.icon(
                key: const Key('here-update'),
                icon: const Icon(Icons.my_location),
                label: Text(l.hereUpdate),
                onPressed: hereState.finding
                    ? null
                    : () => runSafely(context, () async {
                        hereState.useTyped('');
                        await _find();
                        return null;
                      }),
              ),
              const SizedBox(height: TbSpace.gap),
              Text(
                l.privacyLocation(guideNameOf(context)),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ]);
            return ListView(
              padding: kPagePadding,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Opens a map link outside the app; replaceable in tests.
Future<bool> Function(Uri uri) openHereLink = (uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// Shares text with the phone's share sheet; replaceable in tests.
Future<void> Function(String text) shareHere = (text) async {
  await SharePlus.instance.share(ShareParams(text: text));
};
