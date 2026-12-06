import 'package:material_ui/material_ui.dart';

import 'registry.dart';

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
    return Scaffold(
      appBar: AppBar(title: const Text('Where TravelBuddy can help')),
      body: FutureBuilder<Registry>(
        future: _registry,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Text('Coverage data could not be read: ${snap.error}'),
            );
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final reg = snap.data!;
          final results = reg.search(_query);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  key: const Key('coverage-search'),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search a country or territory',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '${reg.countries.length} countries and territories, '
                  '${reg.languages.length} languages. Registry of ${reg.generatedOn}.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, i) {
                    final c = results[i];
                    return ListTile(
                      title: Text(c.name),
                      subtitle: Text(c.layer.label),
                      trailing: _LayerChip(c.layer),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              CoverageCard(country: c, registry: reg),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LayerChip extends StatelessWidget {
  const _LayerChip(this.layer);
  final CoverageLayer layer;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (label, color) = switch (layer) {
      CoverageLayer.available => ('Available', scheme.surfaceContainerHighest),
      CoverageLayer.reviewed => ('Reviewed', scheme.secondaryContainer),
      CoverageLayer.verified => ('Verified', scheme.primaryContainer),
    };
    return Chip(label: Text(label), backgroundColor: color);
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
    final c = country;
    final em = c.emergency;
    String unknown(String? v) => v ?? 'unknown';
    String yesNo(bool? v) => v == null ? 'unknown' : (v ? 'yes' : 'no');
    final languages = c.languages
        .map((t) => registry.language(t)?.name ?? t)
        .join(', ');
    return Scaffold(
      appBar: AppBar(title: Text(c.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(c.officialName, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            c.layer.label,
            key: const Key('coverage-layer'),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Text(
            registry.layerDefinitions[c.layer.name] ?? '',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const Divider(height: 24),
          _Row('Region', '${c.subregion}, ${c.region}'),
          _Row('Capital', c.capital.isEmpty ? 'none' : c.capital.join(', ')),
          _Row('Calling code', unknown(c.callingCode)),
          _Row(
            'Currency',
            c.currencies.map((x) => '${x.name} (${x.code})').join(', '),
          ),
          _Row('Official languages', languages.isEmpty ? 'unknown' : languages),
          _Row(
            'Time zones',
            c.timezones.isEmpty ? 'none' : c.timezones.join(', '),
          ),
          const Divider(height: 24),
          Text(
            'Emergency numbers',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (!em.isKnown)
            const Text(
              'Unknown for this territory. Ask locally or check the operator before you need it.',
              key: Key('emergency-unknown'),
            )
          else ...[
            if (em.general != null) _Row('All services', em.general!),
            _Row('Police', unknown(em.police)),
            _Row('Ambulance', unknown(em.ambulance)),
            _Row('Fire', unknown(em.fire)),
            if (em.notes != null) _Row('Notes', em.notes!),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                em.status == 'reviewed'
                    ? 'Reviewed against the official source.'
                    : 'Compiled from a public source on ${em.retrieved}; not yet reviewed by a local speaker.',
                key: const Key('emergency-status'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
          const Divider(height: 24),
          Text('Availability', style: Theme.of(context).textTheme.titleMedium),
          _Row('Apple App Store', yesNo(c.appleAppStore)),
          _Row(
            'Google Play (developer registration)',
            yesNo(c.googlePlayDeveloperRegistration),
          ),
          _Row('Public transit routing', c.transitGoogleRoutes),
          if (c.notes != null) ...[
            const Divider(height: 24),
            Text(c.notes!, style: Theme.of(context).textTheme.bodyMedium),
          ],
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
