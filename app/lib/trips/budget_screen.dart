/// A trip's budget (WP-39 phase 1, AGT-02 planning part): the traveler's own
/// estimates, in one currency, added up exactly by the app as they type.
library;

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../l10n/app_localizations.dart';
import '../registry/registry.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart';
import '../widgets/value_row.dart';
import 'models.dart';
import 'trip_book.dart';

/// Currencies offered, with the destination's and the budget's own added.
const budgetCurrencies = [
  'AED', 'AUD', 'BDT', 'BRL', 'CAD', 'CHF', 'CNY', 'EUR', 'GBP', 'HKD', //
  'IDR', 'INR', 'JPY', 'KRW', 'MXN', 'MYR', 'NZD', 'PHP', 'RUB', 'SAR', //
  'SGD', 'THB', 'TRY', 'USD', 'VND', 'ZAR',
];

/// [amount] in [currency], whole units, in the app's language.
String formatMoney(int amount, String currency, String localeTag) {
  for (final locale in [localeTag.replaceAll('-', '_'), 'en']) {
    try {
      return NumberFormat.simpleCurrency(
        locale: locale,
        name: currency,
        decimalDigits: 0,
      ).format(amount);
    } on Object {
      // A locale intl does not know: English formatting.
    }
  }
  return '$currency $amount';
}

/// The currency of the phone's country ([deviceLocale]'s region), from the
/// registry; null when the locale names no country.
String? homeCurrency(String? deviceLocale, Registry registry) {
  final region = deviceLocale
      ?.split(RegExp('[-_]'))
      .skip(1)
      .where((p) => RegExp(r'^[A-Za-z]{2}$').hasMatch(p))
      .firstOrNull;
  if (region == null) return null;
  return registry.country(region.toUpperCase())?.currencies.firstOrNull?.code;
}

/// The currency a new budget starts in: the phone's region's, else the
/// destination's, else US dollars.
String defaultBudgetCurrency({
  String? deviceLocale,
  String? destination,
  Registry? registry,
}) {
  // The phone's region names the traveler's home currency (bn-BD: BDT,
  // es-PE: PEN, en-NG: NGN).  The registry knows every country's currency;
  // intl only guesses from the language for regions it lacks (es-PE gave
  // EUR, en-NG USD, sw-KE TZS: journey simulation, 29-Dec-2026).
  if (registry != null) {
    final code = homeCurrency(deviceLocale, registry);
    if (code != null) return code;
  }
  if (deviceLocale != null && deviceLocale.contains(RegExp('[-_]'))) {
    try {
      final code = NumberFormat.simpleCurrency(
        locale: deviceLocale.replaceAll('-', '_'),
      ).currencyName;
      if (code != null && RegExp(r'^[A-Z]{3}$').hasMatch(code)) return code;
    } on Object {
      // Unknown to intl.
    }
  }
  return destination ?? 'USD';
}

/// The trip's budget total as one line for its card, or null without a
/// budget; the plain label when the trip has no dates.
String? budgetSummary(BuildContext context, Trip trip) {
  final b = trip.budget;
  if (b == null) return null;
  final l = AppLocalizations.of(context);
  final total = b
      .breakdown(days: tripDays(trip), travelers: trip.travelerIds.length)
      .total;
  if (total == null) return l.budgetCardNoDates;
  return l.budgetCardTotal(
    formatMoney(total, b.currency, Localizations.localeOf(context).toString()),
  );
}

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key, required this.tripId});
  final String tripId;

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final _fields = {
    for (final i in BudgetItem.values) i: TextEditingController(),
  };
  String _currency = 'USD';
  int _margin = 10;
  String? _destinationCurrency;
  bool _loaded = false;
  bool _saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final trip = TripScope.of(context).trip(widget.tripId);
    final b = trip?.budget;
    if (b != null) {
      _currency = b.currency;
      _margin = b.marginPercent;
      final values = {
        BudgetItem.flights: b.flightsPerPerson,
        BudgetItem.stay: b.stayPerNight,
        BudgetItem.transport: b.transportPerDay,
        BudgetItem.food: b.foodPerDay,
        BudgetItem.activities: b.activities,
      };
      for (final e in values.entries) {
        if (e.value > 0) _fields[e.key]!.text = '${e.value}';
      }
    }
    if (trip != null) {
      Registry.load().then((r) {
        final code = r.country(trip.destination)?.currencies.firstOrNull?.code;
        if (!mounted) return;
        setState(() {
          _destinationCurrency = code;
          if (b == null) {
            _currency = defaultBudgetCurrency(
              deviceLocale: WidgetsBinding.instance.platformDispatcher.locale
                  .toLanguageTag(),
              destination: code,
              registry: r,
            );
          }
        });
      }, onError: (Object _) {});
    }
  }

  @override
  void dispose() {
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// The amount typed for [item]: 0 when empty, null when not allowed.
  int? _amount(BudgetItem item) {
    final t = _fields[item]!.text.trim();
    if (t.isEmpty) return 0;
    final v = int.tryParse(t);
    return v == null || v < 0 || v > TripBudget.maxAmount ? null : v;
  }

  TripBudget? get _budget {
    final a = {for (final i in BudgetItem.values) i: _amount(i)};
    if (a.values.any((v) => v == null)) return null;
    return TripBudget(
      currency: _currency,
      flightsPerPerson: a[BudgetItem.flights]!,
      stayPerNight: a[BudgetItem.stay]!,
      transportPerDay: a[BudgetItem.transport]!,
      foodPerDay: a[BudgetItem.food]!,
      activities: a[BudgetItem.activities]!,
      marginPercent: _margin,
    );
  }

  Future<void> _save({bool clear = false}) async {
    final budget = _budget;
    if (_saving || (!clear && budget == null)) return;
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).saveFailed;
    setState(() => _saving = true);
    try {
      await actions.perform('trip.budget', {
        'tripId': widget.tripId,
        if (clear)
          'clear': true
        else ...{
          'currency': budget!.currency,
          'flightsPerPerson': budget.flightsPerPerson.toDouble(),
          'stayPerNight': budget.stayPerNight.toDouble(),
          'transportPerDay': budget.transportPerDay.toDouble(),
          'foodPerDay': budget.foodPerDay.toDouble(),
          'activities': budget.activities.toDouble(),
          'marginPercent': budget.marginPercent.toDouble(),
        },
      });
    } on Object {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text(failed)));
      return;
    }
    if (mounted) navigator.pop();
  }

  String _label(AppLocalizations l, BudgetItem i) => switch (i) {
    BudgetItem.flights => l.budgetFlights,
    BudgetItem.stay => l.budgetStay,
    BudgetItem.transport => l.budgetTransport,
    BudgetItem.food => l.budgetFood,
    BudgetItem.activities => l.budgetActivities,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final trip = TripScope.of(context).trip(widget.tripId);
    // Deleted meanwhile: an empty page the person can leave.
    if (trip == null) return Scaffold(appBar: AppBar());
    final locale = Localizations.localeOf(context).toString();
    String money(int v) => formatMoney(v, _currency, locale);
    final days = tripDays(trip);
    final budget = _budget;
    final breakdown = budget?.breakdown(
      days: days,
      travelers: trip.travelerIds.length,
    );
    final currencies = {
      ...budgetCurrencies,
      ?_destinationCurrency,
      _currency,
    }.toList()..sort();
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    Widget row(
      String label,
      String? detail,
      String amount, {
      bool big = false,
      bool? stacked,
    }) {
      final style = big
          ? weighted(theme.textTheme.titleLarge, FontWeight.w700)
          : theme.textTheme.bodyLarge;
      return ValueRow(
        label: label,
        detail: detail,
        value: amount,
        labelStyle: style,
        valueStyle: big ? style : weighted(style, FontWeight.w600),
        detailStyle: muted,
        stacked: stacked,
      );
    }

    String? formula(BudgetLine line) {
      final parts = [
        money(line.amount),
        if (line.people != null) l.budgetPeople(line.people!),
        if (line.days != null &&
            (line.item == BudgetItem.transport || line.item == BudgetItem.food))
          l.budgetDays(line.days!),
        if (line.nights != null && line.item == BudgetItem.stay)
          l.budgetNights(line.nights!),
      ];
      return parts.length > 1 ? parts.join(' × ') : null;
    }

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.budgetTitle)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(trip.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(l.budgetIntro, style: muted),
            const SizedBox(height: TbSpace.card),
            DropdownButtonFormField<String>(
              key: ValueKey('budget-currency-$_currency'),
              initialValue: _currency,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l.budgetCurrency,
                border: const OutlineInputBorder(),
              ),
              items: [
                for (final c in currencies)
                  DropdownMenuItem(
                    value: c,
                    child: Text(
                      '$c  ${formatMoney(0, c, locale).replaceAll(RegExp(r'[\d\s.,]'), '')}',
                    ),
                  ),
              ],
              onChanged: (c) => setState(() => _currency = c ?? _currency),
            ),
            for (final i in BudgetItem.values) ...[
              const SizedBox(height: TbSpace.gap),
              // The label above its field: it wraps in any language at any
              // size instead of being cut off as a floating label.
              Text(_label(l, i), style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Semantics(
                label: _label(l, i),
                child: TextField(
                  key: Key('budget-${i.name}'),
                  controller: _fields[i],
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: '0',
                    suffixText: _currency,
                    border: const OutlineInputBorder(),
                    errorText: _amount(i) == null ? l.budgetBadAmount : null,
                  ),
                ),
              ),
            ],
            const SizedBox(height: TbSpace.gap),
            Text(l.budgetMargin(_margin), style: theme.textTheme.bodyLarge),
            Slider(
              key: const Key('budget-margin'),
              value: _margin.toDouble(),
              max: 30,
              divisions: 6,
              label: '$_margin%',
              onChanged: (v) => setState(() => _margin = v.round()),
            ),
            if (days == null)
              Padding(
                padding: const EdgeInsets.only(bottom: TbSpace.gap),
                child: Text(
                  l.budgetNeedDates,
                  key: const Key('budget-need-dates'),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            if (breakdown != null)
              Card(
                key: const Key('budget-breakdown'),
                child: Padding(
                  padding: const EdgeInsets.all(TbSpace.card),
                  // The item lines decide together: all side by side, or all
                  // stacked, so the card reads as one table.
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final lineStyle = theme.textTheme.bodyLarge;
                      final allFit = breakdown.lines.every(
                        (line) => ValueRow.fits(
                          context,
                          box.maxWidth,
                          label: _label(l, line.item),
                          detail: formula(line),
                          value: line.total == null ? '—' : money(line.total!),
                          labelStyle: lineStyle,
                          valueStyle: weighted(lineStyle, FontWeight.w600),
                          detailStyle: muted,
                        ),
                      );
                      return Column(
                        children: [
                          for (final line in breakdown.lines)
                            row(
                              _label(l, line.item),
                              formula(line),
                              line.total == null ? '—' : money(line.total!),
                              stacked: !allFit,
                            ),
                          if (breakdown.total != null) ...[
                            const Divider(),
                            row(
                              l.budgetSubtotal,
                              null,
                              money(breakdown.subtotal!),
                            ),
                            row(
                              l.budgetMarginLine(budget!.marginPercent),
                              null,
                              money(breakdown.margin!),
                            ),
                            const Divider(),
                            Semantics(
                              container: true,
                              child: KeyedSubtree(
                                key: const Key('budget-total'),
                                child: row(
                                  l.budgetTotal,
                                  null,
                                  money(breakdown.total!),
                                  big: true,
                                ),
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                ),
              ),
            const SizedBox(height: TbSpace.section),
            FilledButton(
              key: const Key('budget-save'),
              onPressed: _saving || budget == null ? null : _save,
              child: Text(l.actionSave),
            ),
            if (trip.budget != null)
              TextButton(
                key: const Key('budget-remove'),
                onPressed: _saving ? null : () => _save(clear: true),
                child: Text(l.budgetRemove),
              ),
          ],
        ),
      ),
    );
  }
}
