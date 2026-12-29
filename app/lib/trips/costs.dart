/// Shared costs (GRP-02): expenses in any currency, converted once at the
/// rate the traveler gives (its source and date kept), split equally among
/// the people chosen, and settled with the fewest payments.  All money is
/// whole minor units (paise, cents, yen) in integers, so every total
/// reconciles exactly; no floating point touches an amount.
library;

import 'models.dart';

/// Decimal places of [currency]'s minor unit (ISO 4217).  Unlisted
/// currencies use 2.
int minorDigits(String currency) => switch (currency) {
  'BIF' ||
  'CLP' ||
  'DJF' ||
  'GNF' ||
  'ISK' ||
  'JPY' ||
  'KMF' ||
  'KRW' ||
  'PYG' ||
  'RWF' ||
  'UGX' ||
  'UYI' ||
  'VND' ||
  'VUV' ||
  'XAF' ||
  'XOF' ||
  'XPF' => 0,
  'BHD' || 'IQD' || 'JOD' || 'KWD' || 'LYD' || 'OMR' || 'TND' => 3,
  _ => 2,
};

final _decimal = RegExp(r'^\d{1,12}([.,]\d{1,8})?$');

/// [text] ("1234.5", "1234,50") as minor units of a currency with [digits]
/// decimals; null when it is not a plain amount or has more decimals.
int? parseMinor(String text, int digits) {
  final t = text.trim();
  if (!_decimal.hasMatch(t)) return null;
  final parts = t.replaceAll(',', '.').split('.');
  final frac = parts.length > 1 ? parts[1] : '';
  if (frac.length > digits) return null;
  return int.parse(parts[0]) * _pow10(digits) +
      (frac.isEmpty ? 0 : int.parse(frac.padRight(digits, '0')));
}

/// A positive decimal rate ("91.50"), or null.
({int num, int scale})? parseRate(String text) {
  final t = text.trim();
  if (!_decimal.hasMatch(t)) return null;
  final parts = t.replaceAll(',', '.').split('.');
  final frac = parts.length > 1 ? parts[1] : '';
  final num = int.parse(parts[0] + frac);
  return num == 0 ? null : (num: num, scale: frac.length);
}

int _pow10(int n) {
  var v = 1;
  for (var i = 0; i < n; i++) {
    v *= 10;
  }
  return v;
}

/// [minor] units of a currency with [fromDigits] decimals, at [rate] (one
/// unit of it in the other currency), as minor units of the other currency
/// with [toDigits] decimals; rounded half up.
int convertMinor(
  int minor,
  int fromDigits,
  ({int num, int scale}) rate,
  int toDigits,
) {
  final n = minor * rate.num * _pow10(toDigits);
  final d = _pow10(fromDigits) * _pow10(rate.scale);
  return (2 * n + d) ~/ (2 * d);
}

/// Shares of [amount] among [count] people: equal, the remainder one unit
/// each to the first ones, so the shares add up to [amount] exactly.
List<int> equalShares(int amount, int count) {
  final base = amount ~/ count;
  final rem = amount % count;
  return [for (var i = 0; i < count; i++) base + (i < rem ? 1 : 0)];
}

/// One payment that settles part of the group's debts.
class Transfer {
  const Transfer(this.from, this.to, this.amount);
  final String from;
  final String to;

  /// Minor units of the settle currency.
  final int amount;

  @override
  bool operator ==(Object other) =>
      other is Transfer &&
      other.from == from &&
      other.to == to &&
      other.amount == amount;

  @override
  int get hashCode => Object.hash(from, to, amount);

  @override
  String toString() => 'Transfer($from -> $to: $amount)';
}

class CostSummary {
  const CostSummary({
    required this.total,
    required this.paid,
    required this.share,
    required this.transfers,
  });

  /// Everything spent, in minor units of the settle currency.
  final int total;

  /// What each person paid, and their share of what was spent.
  final Map<String, int> paid;
  final Map<String, int> share;

  /// The fewest payments that settle everyone.
  final List<Transfer> transfers;

  /// Positive: gets money back; negative: owes.
  int balance(String person) => (paid[person] ?? 0) - (share[person] ?? 0);
}

/// Who paid what, who owes what, and how to settle.  People are listed in
/// [order] first (the trip's travelers), then any others the expenses name.
CostSummary summarize(TripCosts costs, List<String> order) {
  final paid = <String, int>{};
  final share = <String, int>{};
  var total = 0;
  for (final e in costs.expenses) {
    total += e.baseAmount;
    paid[e.paidBy] = (paid[e.paidBy] ?? 0) + e.baseAmount;
    final shares = equalShares(e.baseAmount, e.splitAmong.length);
    for (var i = 0; i < e.splitAmong.length; i++) {
      final p = e.splitAmong[i];
      share[p] = (share[p] ?? 0) + shares[i];
    }
  }
  final people = [
    ...order,
    for (final p in {...paid.keys, ...share.keys})
      if (!order.contains(p)) p,
  ];
  // Largest creditor and debtor first; ties in the people's order.
  final balances = [
    for (final p in people) (p, (paid[p] ?? 0) - (share[p] ?? 0)),
  ];
  final creditors = [
    for (final b in balances)
      if (b.$2 > 0) [b.$1, b.$2],
  ]..sort((a, b) => (b[1] as int).compareTo(a[1] as int));
  final debtors = [
    for (final b in balances)
      if (b.$2 < 0) [b.$1, -b.$2],
  ]..sort((a, b) => (b[1] as int).compareTo(a[1] as int));
  final transfers = <Transfer>[];
  var c = 0;
  var d = 0;
  while (c < creditors.length && d < debtors.length) {
    final give = debtors[d][1] as int;
    final get = creditors[c][1] as int;
    final amount = give < get ? give : get;
    transfers.add(
      Transfer(debtors[d][0] as String, creditors[c][0] as String, amount),
    );
    debtors[d][1] = give - amount;
    creditors[c][1] = get - amount;
    if (debtors[d][1] == 0) d++;
    if (creditors[c][1] == 0) c++;
  }
  return CostSummary(
    total: total,
    paid: paid,
    share: share,
    transfers: transfers,
  );
}
