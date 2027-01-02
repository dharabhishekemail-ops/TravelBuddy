/// Shared costs (GRP-02): what the group spent, who paid and who owes, the
/// payments that settle everyone, and the expenses themselves.
library;

import '../core/done_typing.dart';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tb_dropdown.dart';
import '../theme/tb_field.dart';
import '../core/action_registry.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart';
import '../widgets/run_safely.dart';
import '../widgets/tb_page.dart';
import '../widgets/value_row.dart';
import '../widgets/currency_field.dart';
import 'costs.dart';
import 'models.dart';
import 'traveler_names.dart';
import 'trip_book.dart';
import '../widgets/tb_rows.dart';

/// [minor] units of [currency], in the app's language.
String formatMinor(int minor, String currency, String localeTag) {
  final digits = minorDigits(currency);
  var scale = 1;
  for (var i = 0; i < digits; i++) {
    scale *= 10;
  }
  for (final locale in [localeTag.replaceAll('-', '_'), 'en']) {
    try {
      return NumberFormat.simpleCurrency(
        locale: locale,
        name: currency,
        decimalDigits: digits,
      ).format(minor / scale);
    } on Object {
      // A locale intl does not know: English formatting.
    }
  }
  return '$currency ${minor / scale}';
}

/// The people of a trip's costs: its travelers, then anyone else an expense
/// names.
List<String> costPeople(Trip trip, TripBook book) {
  final order = trip.travelerIds.isEmpty ? [?book.self?.id] : trip.travelerIds;
  final costs = trip.costs;
  // A set literal keeps the order and drops repeats.
  return <String>{
    ...order,
    for (final e in costs?.expenses ?? const <TripExpense>[]) ...[
      e.paidBy,
      ...e.splitAmong,
    ],
  }.toList();
}

String _person(AppLocalizations l, TripBook book, String id) {
  final t = book.traveler(id);
  return t == null ? '?' : travelerName(l, t);
}

/// One settle-up line, with "you" in its place when the phone's owner pays
/// or is paid: "You pay Asha $20", "Asha pays you $20", not "pays You".
String _transfer(
  AppLocalizations l,
  TripBook book,
  String from,
  String to,
  String amount,
) {
  if (book.traveler(from)?.isSelf ?? false) {
    return l.costYouPay(_person(l, book, to), amount);
  }
  if (book.traveler(to)?.isSelf ?? false) {
    return l.costPaysYou(_person(l, book, from), amount);
  }
  return l.costPays(_person(l, book, from), _person(l, book, to), amount);
}

/// The trip card's line for its costs, or null with none.
String? costSummary(BuildContext context, Trip trip) {
  final costs = trip.costs;
  if (costs == null || costs.expenses.isEmpty) return null;
  final total = costs.expenses.fold<int>(0, (s, e) => s + e.baseAmount);
  return AppLocalizations.of(context).costCardTotal(
    formatMinor(
      total,
      costs.currency,
      Localizations.localeOf(context).toString(),
    ),
  );
}

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key, required this.tripId});
  final String tripId;

  void _edit(BuildContext context, [String? expenseId]) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              ExpenseEditorScreen(tripId: tripId, expenseId: expenseId),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = TripScope.of(context);
    final trip = book.trip(tripId);
    if (trip == null) return Scaffold(appBar: AppBar());
    final locale = Localizations.localeOf(context).toString();
    final costs = trip.costs;
    final people = costPeople(trip, book);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final expenses = [...?costs?.expenses]
      ..sort((a, b) => b.date.compareTo(a.date));
    final summary = costs == null ? null : summarize(costs, people);
    String money(int v) => formatMinor(v, costs!.currency, locale);
    final budgetTotal = trip.budget?.currency == costs?.currency
        ? trip.budget
              ?.breakdown(
                days: tripDays(trip),
                travelers: trip.travelerIds.length,
              )
              .total
        : null;

    IconData kindIcon(ExpenseKind k) => switch (k) {
      ExpenseKind.flights => Icons.flight_outlined,
      ExpenseKind.stay => Icons.hotel_outlined,
      ExpenseKind.transport => Icons.train_outlined,
      ExpenseKind.food => Icons.restaurant_outlined,
      ExpenseKind.activities => Icons.local_activity_outlined,
      ExpenseKind.other => Icons.receipt_long_outlined,
    };
    final empty = summary == null || expenses.isEmpty;
    Widget divider() => Divider(
      height: 1,
      indent: TbSpace.card,
      endIndent: TbSpace.card,
      color: theme.colorScheme.outlineVariant,
    );

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.costTitle)),
      // The one action stays in reach however long the list is: the shared
      // bar, with its edge, so the list never seems to run under the button.
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('cost-add'),
        icon: Icons.add,
        label: l.costAdd,
        onPressed: () => _edit(context),
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(trip.title, style: muted),
            if (empty) ...[
              const SizedBox(height: TbSpace.section),
              Text(
                l.costEmpty,
                key: const Key('cost-empty'),
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(l.costIntro, style: muted),
            ] else ...[
              // The total, large: the one number the page is about.
              const SizedBox(height: TbSpace.gap),
              Text(l.costTotal, style: muted),
              const SizedBox(height: 2),
              Text(
                money(summary.total),
                key: const Key('cost-total'),
                style: theme.textTheme.displaySmall?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                [
                  if (budgetTotal != null)
                    l.costOfBudget(
                      formatMoneyWhole(budgetTotal, costs!.currency, locale),
                    ),
                  l.costSettleIn(costs!.currency),
                ].join(kDotSeparator),
                style: muted,
              ),
              const SizedBox(height: TbSpace.section),
              TbSectionLabel(l.costPeople),
              Card(
                key: const Key('cost-summary'),
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    TbSpace.card,
                    8,
                    TbSpace.card,
                    TbSpace.card,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final p in people)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: ValueRow(
                            key: Key('cost-person-$p'),
                            label: _person(l, book, p),
                            labelStyle: theme.textTheme.titleMedium,
                            detail: switch (summary.balance(p)) {
                              > 0 => l.costGetsBackShort,
                              < 0 => l.costOwesShort,
                              _ => l.costEven,
                            },
                            value: summary.balance(p) == 0
                                ? '—'
                                : money(summary.balance(p).abs()),
                            valueStyle:
                                weighted(
                                  theme.textTheme.titleLarge,
                                  FontWeight.w500,
                                ).copyWith(
                                  color: summary.balance(p) < 0
                                      ? theme.colorScheme.error
                                      : summary.balance(p) > 0
                                      ? theme.colorScheme.primary
                                      : null,
                                ),
                          ),
                        ),
                      const Divider(height: TbSpace.section),
                      Text(l.costSettle, style: muted),
                      const SizedBox(height: 6),
                      if (summary.transfers.isEmpty)
                        Text(
                          l.costAllSettled,
                          key: const Key('cost-even'),
                          style: theme.textTheme.titleMedium,
                        )
                      else
                        for (final t in summary.transfers)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Text(
                              _transfer(l, book, t.from, t.to, money(t.amount)),
                              key: Key('cost-pay-${t.from}-${t.to}'),
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: TbSpace.section),
              TbSectionLabel(l.costOpen),
              Material(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(22),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (n, e) in expenses.indexed) ...[
                      if (n > 0) divider(),
                      InkWell(
                        key: Key('cost-item-${e.id}'),
                        onTap: () => _edit(context, e.id),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: TbSpace.card,
                            vertical: 14,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Icon(
                                  kindIcon(e.kind),
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ValueRow(
                                      label: e.title,
                                      labelStyle: theme.textTheme.titleMedium,
                                      detail: [
                                        MaterialLocalizations.of(context)
                                            .formatMediumDate(
                                              e.date.toUtcDateTime(),
                                            ),
                                        '${l.costPaidBy}: ${_person(l, book, e.paidBy)}',
                                      ].join(kDotSeparator),
                                      value: formatMinor(
                                        e.amount,
                                        e.currency,
                                        locale,
                                      ),
                                      valueStyle: theme.textTheme.titleMedium
                                          ?.copyWith(
                                            fontFeatures: const [
                                              FontFeature.tabularFigures(),
                                            ],
                                          ),
                                    ),
                                    if (e.currency != costs.currency) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        '= ${money(e.baseAmount)}  (1 ${e.currency} = ${e.rate} ${costs.currency})',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                              color: theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                            ),
                                      ),
                                      if (e.rateOn != null)
                                        Text(
                                          l.costRateNote(
                                            MaterialLocalizations.of(context)
                                                .formatMediumDate(
                                                  e.rateOn!.toUtcDateTime(),
                                                ),
                                          ),
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: theme
                                                    .colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                        ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Whole units, as the budget shows them.
String formatMoneyWhole(int amount, String currency, String localeTag) =>
    formatMinor(amount * _scale(minorDigits(currency)), currency, localeTag);

int _scale(int digits) {
  var v = 1;
  for (var i = 0; i < digits; i++) {
    v *= 10;
  }
  return v;
}

class ExpenseEditorScreen extends StatefulWidget {
  const ExpenseEditorScreen({super.key, required this.tripId, this.expenseId});
  final String tripId;
  final String? expenseId;

  @override
  State<ExpenseEditorScreen> createState() => _ExpenseEditorScreenState();
}

class _ExpenseEditorScreenState extends State<ExpenseEditorScreen> {
  final _title = TextEditingController();
  final _amount = TextEditingController();
  final _rate = TextEditingController();
  String _currency = 'USD';
  String? _settle;
  ExpenseKind _kind = ExpenseKind.food;
  String? _paidBy;
  final Set<String> _split = {};
  CalendarDate _date = CalendarDate.fromDateTime(DateTime.now());
  String? _error;
  bool _busy = false;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final book = TripScope.of(context);
    final trip = book.trip(widget.tripId);
    if (trip == null) return;
    final people = costPeople(trip, book);
    _settle = trip.costs?.currency ?? trip.budget?.currency;
    _currency = _settle ?? 'USD';
    _paidBy = book.self?.id ?? people.firstOrNull;
    _split.addAll(people);
    final e = trip.costs?.expenses
        .where((x) => x.id == widget.expenseId)
        .firstOrNull;
    if (e != null) {
      final digits = minorDigits(e.currency);
      _title.text = e.title;
      _amount.text = _plain(e.amount, digits);
      _currency = e.currency;
      _rate.text = e.rate ?? '';
      _kind = e.kind;
      _paidBy = e.paidBy;
      _split
        ..clear()
        ..addAll(e.splitAmong);
      _date = e.date;
    }
  }

  static String _plain(int minor, int digits) {
    if (digits == 0) return '$minor';
    final s = minor.toString().padLeft(digits + 1, '0');
    return '${s.substring(0, s.length - digits)}.${s.substring(s.length - digits)}';
  }

  @override
  void dispose() {
    for (final c in [_title, _amount, _rate]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _foreign => _settle != null && _currency != _settle;

  Future<void> _save() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    String? error;
    if (_title.text.trim().isEmpty) {
      error = l.costNeedTitle;
    } else if (parseMinor(_amount.text, minorDigits(_currency)) case final v
        when v == null || v <= 0) {
      error = l.costBadAmount;
    } else if (_split.isEmpty) {
      error = l.costNeedSplit;
    } else if (_foreign && parseRate(_rate.text) == null) {
      error = l.costRateNeeded(_currency);
    }
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await actions.perform('expense.save', {
        'tripId': widget.tripId,
        'expenseId': ?widget.expenseId,
        'title': _title.text.trim(),
        'kind': _kind.name,
        'amount': _amount.text.trim(),
        'currency': _currency,
        if (_foreign) 'rate': _rate.text.trim(),
        'paidBy': ?_paidBy,
        'splitAmong': [
          for (final p in costPeople(
            TripScope.of(context).trip(widget.tripId)!,
            TripScope.of(context),
          ))
            if (_split.contains(p)) p,
        ],
        'date': '$_date',
      });
    } on Object {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l.saveFailed;
        });
      }
      return;
    }
    if (mounted) navigator.pop();
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.costDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('cost-confirm-delete'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.actionDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await runSafely(
      context,
      () => actions.perform('expense.delete', {
        'tripId': widget.tripId,
        'expenseId': widget.expenseId,
      }),
    );
    if (mounted) navigator.pop();
  }

  String _kindLabel(AppLocalizations l, ExpenseKind k) => switch (k) {
    ExpenseKind.flights => l.costKindFlights,
    ExpenseKind.stay => l.costKindStay,
    ExpenseKind.transport => l.costKindTransport,
    ExpenseKind.food => l.costKindFood,
    ExpenseKind.activities => l.costKindActivities,
    ExpenseKind.other => l.costKindOther,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = TripScope.of(context);
    final trip = book.trip(widget.tripId);
    if (trip == null) return Scaffold(appBar: AppBar());
    final people = costPeople(trip, book);
    InputDecoration field(String? label) =>
        InputDecoration(labelText: label, border: const OutlineInputBorder());
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(l.costEditTitle),
        actions: [
          if (widget.expenseId != null)
            IconButton(
              key: const Key('cost-delete'),
              tooltip: l.actionDelete,
              icon: const Icon(Icons.delete_outline),
              onPressed: _busy ? null : _delete,
            ),
        ],
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            TbLabelled(
              label: l.costWhat,
              base: field(null),
              field: (d) => TextField(
                key: const Key('cost-title'),
                controller: _title,
                textCapitalization: TextCapitalization.sentences,
                decoration: d,
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            // Side by side while both labels fit their columns; stacked at
            // large text or in long languages, so neither is cut off.
            LayoutBuilder(
              builder: (context, box) {
                final amount = TbLabelled(
                  label: l.costAmount,
                  base: field(null),
                  field: (d) => TextField(
                    key: const Key('cost-amount'),
                    controller: _amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: d,
                  ),
                );
                final currency = CurrencyField(
                  key: ValueKey('cost-currency-$_currency'),
                  value: _currency,
                  label: l.budgetCurrency,
                  preferred: [?_settle],
                  onChanged: (c) => setState(() => _currency = c),
                );
                final column = (box.maxWidth - TbSpace.gap) / 5;
                final sideBySide =
                    TbLabelled.fits(context, l.costAmount, column * 3) &&
                    TbLabelled.fits(
                      context,
                      l.budgetCurrency,
                      column * 2,
                      dropdown: true,
                    ) &&
                    MediaQuery.textScalerOf(context).scale(1) <= 1.3;
                if (!sideBySide) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      amount,
                      const SizedBox(height: TbSpace.gap),
                      currency,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: amount),
                    const SizedBox(width: TbSpace.gap),
                    Expanded(flex: 2, child: currency),
                  ],
                );
              },
            ),
            if (_foreign) ...[
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.costRate(_currency, _settle!),
                base: field(null),
                field: (d) => TextField(
                  key: const Key('cost-rate'),
                  controller: _rate,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: d,
                ),
              ),
            ],
            const SizedBox(height: TbSpace.gap),
            TbLabelled(
              label: l.costKind,
              base: field(null),
              dropdown: true,
              field: (d) => DropdownButtonFormField<ExpenseKind>(
                key: const Key('cost-kind'),
                initialValue: _kind,
                isExpanded: true,
                isDense: false,
                itemHeight: null,
                decoration: tbDropDecoration(context, d),
                items: [
                  for (final k in ExpenseKind.values)
                    DropdownMenuItem(
                      value: k,
                      child: TbChoice(_kindLabel(l, k)),
                    ),
                ],
                onChanged: (k) => setState(() => _kind = k ?? _kind),
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            TbLabelled(
              label: l.costPaidBy,
              base: field(null),
              dropdown: true,
              field: (d) => DropdownButtonFormField<String>(
                key: const Key('cost-paid-by'),
                initialValue: people.contains(_paidBy) ? _paidBy : null,
                isExpanded: true,
                isDense: false,
                itemHeight: null,
                decoration: tbDropDecoration(context, d),
                items: [
                  for (final p in people)
                    DropdownMenuItem(
                      value: p,
                      child: TbChoice(_person(l, book, p)),
                    ),
                ],
                onChanged: (p) => setState(() => _paidBy = p),
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            Text(l.costSplit, style: theme.textTheme.titleSmall),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final p in people)
                  FilterChip(
                    key: Key('cost-split-$p'),
                    label: Text(_person(l, book, p)),
                    selected: _split.contains(p),
                    onSelected: (on) =>
                        setState(() => on ? _split.add(p) : _split.remove(p)),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            TextButton.icon(
              key: const Key('cost-date'),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              icon: const Icon(Icons.event_outlined),
              label: Text(
                MaterialLocalizations.of(context)
                    .formatMediumDate(_date.toUtcDateTime()),
              ),
              onPressed: () async {
                final now = DateTime.now();
                doneTyping();

                final picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime(now.year - 2),
                  lastDate: DateTime(now.year + 2, 12, 31),
                  initialDate: DateTime(_date.year, _date.month, _date.day),
                );
                if (picked != null && mounted) {
                  setState(() => _date = CalendarDate.fromDateTime(picked));
                }
              },
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: TbSpace.gap),
                child: Text(
                  _error!,
                  key: const Key('cost-error'),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            const SizedBox(height: TbSpace.section),
            FilledButton(
              key: const Key('cost-save'),
              onPressed: _busy ? null : _save,
              child: Text(l.actionSave),
            ),
          ],
        ),
      ),
    );
  }
}
