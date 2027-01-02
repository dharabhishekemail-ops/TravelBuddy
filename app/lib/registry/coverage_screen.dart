import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'dial.dart';
import 'extra_numbers_view.dart';
import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import 'registry.dart';
import '../theme/tb_theme.dart';

/// Lists every destination with its coverage layer and opens a coverage card.
/// Shows only what the registry records (GLB-01, DAT-02): unknown stays unknown.
class CoverageScreen extends StatefulWidget {
  const CoverageScreen({super.key, this.registryLoader});

  /// Overridable for tests; defaults to the bundled registry.
  final Future<Registry> Function()? registryLoader;

  @override
  State<CoverageScreen> createState() => _CoverageScreenState();
}

class _CoverageScreenState extends State<CoverageScreen> {
  late final Future<Registry> _registry =
      (widget.registryLoader ?? Registry.load)();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.coverageTitle)),
      body: PageColumn(
        child: FutureBuilder<Registry>(
          future: _registry,
          builder: (context, snap) {
            if (snap.hasError) {
              return Center(child: Text(l.coverageLoadError));
            }
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final reg = snap.data!;
            final results = reg.search(_query);
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      key: const Key('coverage-search'),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: l.coverageSearchHint,
                        // Whole at large text, not "Search a cou…".
                        hintMaxLines: 3,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      l.coverageSummary(
                        reg.countries.length,
                        reg.languages.length,
                        reg.generatedOn,
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
                SliverList.builder(
                  itemCount: results.length,
                  itemBuilder: (context, i) {
                    final c = results[i];
                    return ListTile(
                      key: Key('coverage-country-${c.iso2}'),
                      title: Text(c.nameIn(Localizations.localeOf(context))),
                      subtitle: Text(layerLabel(l, c.layer)),
                      leading: _LayerIcon(c.layer),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              CoverageCard(country: c, registry: reg),
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

String layerLabel(AppLocalizations l, CoverageLayer layer) => switch (layer) {
  CoverageLayer.available => l.layerAvailable,
  CoverageLayer.reviewed => l.layerReviewed,
  CoverageLayer.verified => l.layerVerified,
};

String layerExplanation(AppLocalizations l, CoverageLayer layer) =>
    switch (layer) {
      CoverageLayer.available => l.layerAvailableExplain,
      CoverageLayer.reviewed => l.layerReviewedExplain,
      CoverageLayer.verified => l.layerVerifiedExplain,
    };

class _LayerIcon extends StatelessWidget {
  const _LayerIcon(this.layer);
  final CoverageLayer layer;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (icon, color) = switch (layer) {
      CoverageLayer.available => (Icons.radio_button_unchecked, scheme.outline),
      CoverageLayer.reviewed => (Icons.check_circle_outline, scheme.secondary),
      CoverageLayer.verified => (Icons.verified, scheme.primary),
    };
    return Icon(icon, color: color);
  }
}

/// One destination's coverage record.  Every value carries its status or source.
class CoverageCard extends StatelessWidget {
  const CoverageCard({
    super.key,
    required this.country,
    required this.registry,
  });

  final Country country;
  final Registry registry;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = country;
    final em = c.emergency;
    String orUnknown(String? v) => v ?? l.valueUnknown;
    String yesNo(bool? v) =>
        v == null ? l.valueUnknown : (v ? l.valueYes : l.valueNo);
    final transit = switch (c.transitGoogleRoutes) {
      'yes' => l.valueYes,
      'no' => l.valueNo,
      'partial' => l.valuePartial,
      'limited' => l.valueLimited,
      _ => l.valueUnknown,
    };
    final languages = c.languages
        .map((t) => registry.language(t)?.name ?? t)
        .join(', ');
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(c.nameIn(Localizations.localeOf(context))),
      ),
      body: PageColumn(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(c.officialName, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              layerLabel(l, c.layer),
              key: const Key('coverage-layer'),
              style: theme.textTheme.bodyLarge,
            ),
            Text(
              layerExplanation(l, c.layer),
              style: theme.textTheme.bodySmall,
            ),
            const Divider(height: 24),
            Text(l.emergencyTitle, style: theme.textTheme.titleMedium),
            if (!em.isKnown)
              Text(l.emergencyUnknown, key: const Key('emergency-unknown'))
            else ...[
              if (em.general != null)
                _NumberRow(label: l.emergencyAllServices, number: em.general!),
              _NumberRow(label: l.emergencyPolice, number: em.police),
              _NumberRow(label: l.emergencyAmbulance, number: em.ambulance),
              _NumberRow(label: l.emergencyFire, number: em.fire),
              if (em.notes != null) ...[
                const SizedBox(height: 8),
                Text(l.helpMoreDetails, style: theme.textTheme.titleSmall),
                const SizedBox(height: 6),
                ExtraNumbersView(
                  notes: em.notes!,
                  onCall: (dial, shown) =>
                      dialNumber(context, dial, shown, launchUrl),
                ),
              ],
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  em.status == 'reviewed'
                      ? l.emergencyReviewed
                      : l.emergencyUnreviewed(em.retrieved ?? l.valueUnknown),
                  key: const Key('emergency-status'),
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
            const Divider(height: 24),
            _Row(l.fieldRegion, '${c.subregion}, ${c.region}'),
            _Row(
              l.fieldCapital,
              c.capital.isEmpty ? l.valueNone : c.capital.join(', '),
            ),
            _Row(l.fieldCallingCode, orUnknown(c.callingCode)),
            _Row(
              l.fieldCurrency,
              c.currencies.isEmpty
                  ? l.valueNone
                  : c.currencies.map((x) => '${x.name} (${x.code})').join(', '),
            ),
            _Row(
              l.fieldLanguages,
              languages.isEmpty ? l.valueUnknown : languages,
            ),
            _Row(
              l.fieldTimeZones,
              c.timezones.isEmpty ? l.valueNone : c.timezones.join(', '),
            ),
            const Divider(height: 24),
            Text(l.availabilityTitle, style: theme.textTheme.titleMedium),
            _Row(l.storeApple, yesNo(c.appleAppStore)),
            _Row(l.storeGoogle, yesNo(c.googlePlayDeveloperRegistration)),
            _Row(l.transitRouting, transit),
            if (c.notes != null) ...[
              const Divider(height: 24),
              Text(c.notes!, style: theme.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}

/// What to show and what to dial for a registry number cell.  A cell can
/// hold alternatives such as 112/911: the first is offered.  [dial] keeps only
/// what a dialer accepts and is empty when nothing is dialable.
({String first, String dial}) emergencyDial(String number) {
  final first = number.split('/').first.trim();
  return (first: first, dial: first.replaceAll(RegExp(r'[^0-9+#*]'), ''));
}

/// One number to call and the services it reaches, in the order Help shows
/// them.  Services that share a number share it; "general" (all services)
/// stands alone.  The Help card and Lina's answer (help.emergency) are both
/// built from this, so what she says and what the screen shows cannot differ
/// (HUM-03).
typedef EmergencyLine = ({
  String dial,
  String shown,
  List<String> services,
  List<String> also,
});

List<EmergencyLine> emergencyLines(Emergency em) {
  final lines = <String, EmergencyLine>{};
  for (final (service, number) in [
    ('general', em.general),
    ('police', em.police),
    ('ambulance', em.ambulance),
    ('fire', em.fire),
  ]) {
    if (number == null) continue;
    final (:first, :dial) = emergencyDial(number);
    if (dial.isEmpty) continue;
    final also = [
      for (final n in number.split('/').skip(1))
        if (n.trim().isNotEmpty && n.trim() != first) n.trim(),
    ];
    final known = lines[dial];
    if (known == null) {
      lines[dial] = (dial: dial, shown: first, services: [service], also: also);
    } else {
      if (known.services.first != 'general') known.services.add(service);
      for (final a in also) {
        if (!known.also.contains(a)) known.also.add(a);
      }
    }
  }
  return lines.values.toList();
}

/// A country's card on its own page, for a presenter request (UX-01).
class CountryPage extends StatelessWidget {
  const CountryPage({super.key, required this.iso2});
  final String iso2;

  @override
  Widget build(BuildContext context) => FutureBuilder<Registry>(
    future: Registry.load(),
    builder: (context, snap) {
      final reg = snap.data;
      final country = reg?.country(iso2);
      if (reg != null && country != null) {
        return CoverageCard(country: country, registry: reg);
      }
      return Scaffold(
        appBar: AppBar(),
        body: PageColumn(
          child: Center(
            child: snap.hasError || reg != null
                ? Text(AppLocalizations.of(context).coverageLoadError)
                : const CircularProgressIndicator(),
          ),
        ),
      );
    },
  );
}

/// An emergency number with a button that opens the phone's dialer with the
/// number filled in.  The traveler still presses call (SAF-01); nothing is
/// dialled by the app.
class _NumberRow extends StatelessWidget {
  const _NumberRow({required this.label, required this.number});
  final String label;
  final String? number;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final n = number;
    if (n == null) return _Row(label, l.valueUnknown);
    final (:first, :dial) = emergencyDial(n);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(
            label,
            style: weighted(
              Theme.of(context).textTheme.bodyMedium,
              FontWeight.w600,
            ),
          ),
          Text(n),
          if (dial.isNotEmpty)
            OutlinedButton.icon(
              icon: const Icon(Icons.call, size: 18),
              label: Text(l.emergencyCall(first)),
              onPressed: () => launchUrl(Uri(scheme: 'tel', path: dial)),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: weighted(
              Theme.of(context).textTheme.bodyMedium,
              FontWeight.w600,
            ),
          ),
          Text(value),
        ],
      ),
    );
  }
}
