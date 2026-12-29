import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../registry/registry.dart';
import '../theme/tb_layout.dart';

/// Picks a destination from the coverage registry; returns its ISO code.
class CountryPickerScreen extends StatefulWidget {
  const CountryPickerScreen({super.key, required this.registry});
  final Registry registry;

  @override
  State<CountryPickerScreen> createState() => _CountryPickerScreenState();
}

class _CountryPickerScreenState extends State<CountryPickerScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final results = widget.registry.search(_query);
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.tripDestinationPick)),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                key: const Key('country-search'),
                autofocus: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l.coverageSearchHint,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
          ),
          SliverList.builder(
            itemCount: results.length,
            itemBuilder: (context, i) {
              final c = results[i];
              return ListTile(
                key: Key('country-${c.iso2}'),
                title: Text(c.nameIn(Localizations.localeOf(context))),
                subtitle: Text(c.subregion.isEmpty ? c.region : c.subregion),
                onTap: () => Navigator.of(context).pop(c.iso2),
              );
            },
          ),
        ],
      ),
    );
  }
}
