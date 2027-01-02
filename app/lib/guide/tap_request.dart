/// What Lina prepared and waits for the traveler's tap (DAT-04): a card on
/// the conversation page that says, in the app's language, what will happen
/// and to what, with Confirm and Not now.  Nothing runs until Confirm.
library;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../kids/child_card_book.dart';
import '../l10n/app_localizations.dart';
import '../l10n/ui_locales.g.dart';
import '../medication/medication_book.dart';
import '../theme/tb_layout.dart';
import '../trips/trip_book.dart';
import '../wallet/wallet_book.dart';

/// What the card says: the action in plain words, the details it acts on,
/// and whether it deletes something.
typedef TapSummary = ({String what, List<String> details, bool deletes});

TapSummary tapSummary(BuildContext context, ActionNeedsTap request) {
  final l = AppLocalizations.of(context);
  final a = request.args;
  String? text(String key) {
    final v = a[key];
    return v is String && v.trim().isNotEmpty ? v.trim() : null;
  }

  // A date as the phone's language writes it; anything else as given.
  String? date(String? iso) {
    final d = iso == null ? null : DateTime.tryParse(iso);
    if (d == null) return iso;
    for (final tag in [Localizations.localeOf(context).toString(), 'en']) {
      try {
        return DateFormat.yMMMd(tag).format(d);
      } on Object {
        // A locale intl does not know: the next one.
      }
    }
    return iso;
  }

  String? trip(String? id) =>
      id == null ? null : TripScope.maybeOf(context)?.trip(id)?.title;
  String? item(String? id) =>
      id == null ? null : WalletScope.maybeOf(context)?.item(id)?.title;
  String? card(String? id) =>
      id == null ? null : ChildCardScope.maybeOf(context)?.card(id)?.name;
  String? plan(String? id) => id == null
      ? null
      : context
            .dependOnInheritedWidgetOfExactType<MedicationScope>()
            ?.notifier
            ?.plan(id)
            ?.label;

  final (
    String what,
    List<String?> details,
    bool deletes,
  ) = switch (request.name) {
    'guide.remember' => (l.tapRemember, [text('text')], false),
    'guide.forgetAll' => (l.tapForgetAll, const [], true),
    'trip.addTraveler' => (l.tapAddTraveler, [text('name')], false),
    'trip.delete' => (l.tapDeleteTrip, [trip(text('tripId'))], true),
    'group.askVote' => (
      l.tapAskGroup,
      [
        text('question'),
        switch (a['options']) {
          final List<Object?> o => o.whereType<String>().join(' · '),
          _ => null,
        },
      ],
      false,
    ),
    'wallet.save' => (
      l.tapSaveWallet,
      [
        text('title') ?? item(text('itemId')),
        text('holder'),
        _span(date(text('validFrom')), date(text('validUntil'))),
        // What Lina read off the ticket (train, car, seat, reference):
        // checked here, before it is kept.
        text('notes'),
        if (a['useShownPhoto'] == true) l.tapKeepsPhoto,
      ],
      false,
    ),
    'wallet.markUsed' => (
      a['used'] == false ? l.tapMarkNotUsed : l.tapMarkUsed,
      [item(text('itemId'))],
      false,
    ),
    'wallet.delete' => (l.tapDeleteWallet, [item(text('itemId'))], true),
    'childCard.save' => (
      l.tapSaveChildCard,
      [text('name') ?? card(text('cardId'))],
      false,
    ),
    'childCard.delete' => (l.tapDeleteChildCard, [card(text('cardId'))], true),
    'medicine.confirm' => (l.tapConfirmMedicine, [plan(text('planId'))], false),
    'medicine.delete' => (l.tapDeleteMedicine, [plan(text('planId'))], true),
    'medicine.dose' => (l.tapRecordDose, const [], false),
    'medicine.showNames' => (l.tapMedicineNames, const [], false),
    'settings.language' => (
      l.tapSetting,
      [
        l.settingsLanguage,
        text('tag') == null || text('tag') == 'system'
            ? l.settingsLanguageSystem
            : kUiLocales
                      .where((u) => u.tag == text('tag'))
                      .firstOrNull
                      ?.nativeName ??
                  text('tag'),
      ],
      false,
    ),
    'settings.theme' => (
      l.tapSetting,
      [
        l.settingsTheme,
        switch (text('mode')) {
          'light' => l.themeLight,
          'dark' => l.themeDark,
          _ => l.themeSystem,
        },
      ],
      false,
    ),
    'settings.textSize' => (
      l.tapSetting,
      [
        l.settingsTextSize,
        if (a['scale'] case final num s) '${(s * 100).round()} %',
      ],
      false,
    ),
    'settings.reduceMotion' => (l.tapSetting, [l.settingsReduceMotion], false),
    'privacy.deleteAll' => (l.tapDeleteAll, const [], true),
    final n when n.endsWith('.discardSetAside') => (
      l.tapDiscardSetAside,
      const [],
      true,
    ),
    _ => (l.tapGoAhead, const [], false),
  };
  return (what: what, details: [for (final d in details) ?d], deletes: deletes);
}

/// One date, or the two ends of a span.
String? _span(String? from, String? until) =>
    from == null || until == null || from == until
    ? from ?? until
    : '$from – $until';

/// One request, as a card: what Lina asks to do, and the two answers.
class TapRequestCard extends StatelessWidget {
  const TapRequestCard({
    super.key,
    required this.request,
    required this.guideName,
    required this.onConfirm,
    required this.onDecline,
    this.busy = false,
  });

  final ActionNeedsTap request;
  final String guideName;
  final VoidCallback onConfirm;
  final VoidCallback onDecline;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final s = tapSummary(context, request);
    final accent = s.deletes ? c.error : c.primary;
    return Card(
      key: Key('tap-${request.name}'),
      margin: EdgeInsets.zero,
      color: c.surfaceContainerHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: accent.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.tapTitle(guideName),
              style: theme.textTheme.labelLarge?.copyWith(color: accent),
            ),
            const SizedBox(height: 6),
            Text(
              s.what,
              key: const Key('tap-what'),
              style: theme.textTheme.titleMedium,
            ),
            for (final d in s.details) ...[
              const SizedBox(height: 4),
              Text(
                d,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: c.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: TbSpace.gap),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                TextButton(
                  key: const Key('tap-decline'),
                  onPressed: busy ? null : onDecline,
                  child: Text(l.tapNotNow),
                ),
                FilledButton(
                  key: const Key('tap-confirm'),
                  style: s.deletes
                      ? FilledButton.styleFrom(
                          backgroundColor: c.error,
                          foregroundColor: c.onError,
                        )
                      : null,
                  onPressed: busy ? null : onConfirm,
                  child: Text(l.tapConfirm),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
