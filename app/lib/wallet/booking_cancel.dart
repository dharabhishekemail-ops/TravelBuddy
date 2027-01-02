/// Cancelling a booking made in TravelBuddy (AGT-05), from its Wallet item:
/// the airline's terms first (the refund, where it goes, until when the terms
/// hold), then cancelled only on the traveller's confirm.  Every figure is
/// the provider's; nothing here invents or rounds one.
library;

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../travel/flight_screens.dart' show formatMoney;
import '../travel/flights.dart';
import '../trips/models.dart';
import '../widgets/tb_notice.dart';
import 'wallet_book.dart';

/// What the traveller is told for [t].
String cancelTroubleText(AppLocalizations l, CancelTrouble t) => switch (t) {
  CancelTrouble.off => l.walletCancelOff,
  CancelTrouble.notYours => l.walletCancelNotYours,
  CancelTrouble.refused => l.walletCancelRefused,
  CancelTrouble.expired => l.walletCancelExpired,
  CancelTrouble.limit => l.walletCancelLimit,
  CancelTrouble.offline => l.walletCancelOffline,
  CancelTrouble.unconfirmed => l.walletCancelUnconfirmed,
};

/// The lines of the terms, in the order they are read: the refund, where it
/// goes, credits, the deadline, and the test note.
List<(String key, String text)> cancelTermLines(
  BuildContext context,
  CancelTerms t,
) {
  final l = AppLocalizations.of(context);
  final tag = Localizations.localeOf(context).toLanguageTag();
  final refund = t.refund;
  final until = t.expiresAt?.toLocal();
  final ml = MaterialLocalizations.of(context);
  return [
    if (refund == null)
      ('refund', l.walletCancelRefundUnknown)
    else if (double.tryParse(refund.amount) == 0)
      ('refund', l.walletCancelNoRefund)
    else
      ('refund', l.walletCancelRefund(formatMoney(refund, tag))),
    if (refund != null && double.tryParse(refund.amount) != 0)
      switch (t.refundTo) {
        'voucher' => ('to', l.walletCancelToVoucher),
        _ => ('to', l.walletCancelToPayment),
      },
    if (t.credits > 0) ('credits', l.walletCancelCredits),
    if (until != null)
      (
        'until',
        l.walletCancelUntil(
          '${ml.formatMediumDate(until)}, ${ml.formatTimeOfDay(TimeOfDay.fromDateTime(until), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}',
        ),
      ),
    if (t.test) ('test', l.walletCancelTest),
  ];
}

/// The button under a booking with a provider order, and what follows it.
class CancelBookingButton extends StatefulWidget {
  const CancelBookingButton({super.key, required this.item});
  final WalletItem item;

  @override
  State<CancelBookingButton> createState() => _CancelBookingButtonState();
}

class _CancelBookingButtonState extends State<CancelBookingButton> {
  bool _busy = false;
  CancelTrouble? _trouble;

  Future<void> _start() async {
    final order = widget.item.order!;
    final supply = flightSupply;
    final l = AppLocalizations.of(context);
    final book = WalletScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (supply == null) {
      setState(() => _trouble = CancelTrouble.off);
      return;
    }
    setState(() {
      _busy = true;
      _trouble = null;
    });
    try {
      final terms = await supply.cancelTerms(order);
      if (!mounted) return;
      setState(() => _busy = false);
      final yes = await showDialog<bool>(
        context: context,
        builder: (context) => _TermsDialog(terms: terms),
      );
      if (yes != true || !mounted) return;
      setState(() => _busy = true);
      final done = await supply.cancel(order, terms.cancellationId);
      final tag = mounted
          ? Localizations.localeOf(context).toLanguageTag()
          : 'en';
      final refund = done.refund;
      final line = l.walletCancelledNote(
        refund == null ? '—' : formatMoney(refund, tag),
      );
      final item = book.item(widget.item.id) ?? widget.item;
      await book.save(
        item.withBooking(
          cancelledOn: CalendarDate.fromDateTime(
            (done.confirmedAt ?? DateTime.now()).toLocal(),
          ),
          notes: item.notes.isEmpty ? line : '${item.notes}\n$line',
        ),
      );
      messenger.showSnackBar(
        SnackBar(
          key: const Key('wallet-cancelled'),
          content: Text(l.walletCancelled),
        ),
      );
      if (mounted) setState(() => _busy = false);
    } on CancelRefused catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _trouble = e.trouble;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final error = Theme.of(context).colorScheme.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          key: const Key('wallet-cancel'),
          style: OutlinedButton.styleFrom(
            foregroundColor: error,
            side: BorderSide(color: error),
            minimumSize: const Size(48, 48),
          ),
          icon: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.event_busy_outlined),
          label: Text(l.walletCancelBooking),
          onPressed: _busy ? null : _start,
        ),
        if (_trouble case final t?) ...[
          const SizedBox(height: TbSpace.gap),
          TbNotice(
            key: const Key('wallet-cancel-trouble'),
            message: cancelTroubleText(l, t),
            tone: t == CancelTrouble.unconfirmed
                ? TbNoticeTone.caution
                : TbNoticeTone.error,
          ),
        ],
      ],
    );
  }
}

class _TermsDialog extends StatelessWidget {
  const _TermsDialog({required this.terms});
  final CancelTerms terms;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final lines = cancelTermLines(context, terms);
    return AlertDialog(
      key: const Key('wallet-cancel-terms'),
      title: Text(l.walletCancelTitle),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, (key, text)) in lines.indexed)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : TbSpace.gap),
              child: Text(
                text,
                key: Key('wallet-cancel-$key'),
                style: i == 0
                    ? theme.textTheme.titleMedium
                    : theme.textTheme.bodyMedium,
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          key: const Key('wallet-cancel-keep'),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l.walletCancelKeep),
        ),
        FilledButton(
          key: const Key('wallet-cancel-confirm'),
          style: FilledButton.styleFrom(
            backgroundColor: theme.colorScheme.error,
            foregroundColor: theme.colorScheme.onError,
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l.walletCancelBooking),
        ),
      ],
    );
  }
}
