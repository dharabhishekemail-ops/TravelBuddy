import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../registry/registry.dart';
import '../theme/tb_layout.dart';

/// A currency, chosen from every currency of the open-data registry (BDD
/// workflow, 30-Dec-2026: the budget and expense editors offered 26, so a
/// traveller from Peru, Egypt, Nigeria, Kenya, Kazakhstan, Taiwan, Nepal or
/// Iceland could not pick their own).  The field opens a sheet: the
/// traveller's [preferred] currencies first (home, destination, the trip's),
/// then the rest, with a search by code or by the country, in the app's
/// language ("রাশিয়া" finds RUB).
class CurrencyField extends StatelessWidget {
  const CurrencyField({
    super.key,
    required this.value,
    required this.label,
    required this.onChanged,
    this.preferred = const [],
  });

  final String value;
  final String label;
  final ValueChanged<String> onChanged;
  final List<String> preferred;

  /// The currency's symbol in the app's language, or nothing.
  static String symbolOf(String code, Locale locale) {
    for (final tag in [locale.toString(), 'en']) {
      try {
        final s = NumberFormat.simpleCurrency(
          locale: tag,
          name: code,
        ).currencySymbol;
        return s == code ? '' : s;
      } on Object {
        // Unknown to intl in this language.
      }
    }
    return '';
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _CurrencySheet(current: value, preferred: preferred),
    );
    if (picked != null && picked != value) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final symbol = symbolOf(value, locale);
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _pick(context),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(),
            suffixIcon: const Icon(Icons.expand_more),
          ),
          child: Text(
            symbol.isEmpty ? value : '$value  $symbol',
            maxLines: 1,
            overflow: TextOverflow.fade,
            softWrap: false,
          ),
        ),
      ),
    );
  }
}

class _CurrencySheet extends StatefulWidget {
  const _CurrencySheet({required this.current, required this.preferred});
  final String current;
  final List<String> preferred;

  @override
  State<_CurrencySheet> createState() => _CurrencySheetState();
}

class _CurrencySheetState extends State<_CurrencySheet> {
  late final Future<Registry> _registry = Registry.load();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.5,
      builder: (context, scroll) => FutureBuilder<Registry>(
        future: _registry,
        builder: (context, snap) {
          // Every currency in use, with the countries that use it.
          final byCode = <String, List<String>>{};
          for (final c in snap.data?.countries ?? const <Country>[]) {
            for (final cur in c.currencies) {
              byCode.putIfAbsent(cur.code, () => []).add(c.nameIn(locale));
            }
          }
          for (final code in [widget.current, ...widget.preferred]) {
            byCode.putIfAbsent(code, () => []);
          }
          final q = _query.trim().toLowerCase();
          bool matches(String code) =>
              q.isEmpty ||
              code.toLowerCase().contains(q) ||
              byCode[code]!.any((n) => n.toLowerCase().contains(q));
          final top = [
            for (final code in {widget.current, ...widget.preferred})
              if (matches(code)) code,
          ];
          final rest = [
            for (final code in byCode.keys.toList()..sort())
              if (!top.contains(code) && matches(code)) code,
          ];
          Widget row(String code) {
            final countries = byCode[code]!;
            final symbol = CurrencyField.symbolOf(code, locale);
            return ListTile(
              key: Key('currency-$code'),
              selected: code == widget.current,
              title: Text(symbol.isEmpty ? code : '$code  $symbol'),
              subtitle: countries.isEmpty
                  ? null
                  : Text(
                      countries.take(3).join(', ') +
                          (countries.length > 3 ? ' …' : ''),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
              trailing: code == widget.current ? const Icon(Icons.check) : null,
              onTap: () => Navigator.of(context).pop(code),
            );
          }

          return ListView(
            controller: scroll,
            padding: const EdgeInsets.fromLTRB(0, 0, 0, TbSpace.section),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: TbSpace.page),
                child: TextField(
                  key: const Key('currency-search'),
                  autofocus: false,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l.coverageSearchHint,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              const SizedBox(height: 8),
              ...top.map(row),
              if (top.isNotEmpty && rest.isNotEmpty)
                Divider(
                  height: 17,
                  indent: TbSpace.page,
                  endIndent: TbSpace.page,
                  color: theme.colorScheme.outlineVariant,
                ),
              ...rest.map(row),
            ],
          );
        },
      ),
    );
  }
}
