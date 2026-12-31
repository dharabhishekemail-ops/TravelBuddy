/// A country's other numbers as rows to tap, each named in the traveler's
/// language where the app knows the service; the source's remaining text
/// below them, marked as English (GLB-02, SAF-01).
library;

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import 'extra_numbers.dart';

String extraLabel(AppLocalizations l, ExtraNumber n) => switch (n.service) {
  null => n.label,
  ExtraService.general => l.emergencyAllServices,
  ExtraService.police => l.emergencyPolice,
  ExtraService.ambulance => l.emergencyAmbulance,
  ExtraService.fire => l.emergencyFire,
  ExtraService.traffic => l.extraTraffic,
  ExtraService.tourist => l.extraTourist,
  ExtraService.nonEmergency => l.extraNonEmergency,
  ExtraService.municipal => l.extraMunicipal,
  ExtraService.coastGuard => l.extraCoastGuard,
  ExtraService.sea => l.extraSea,
  ExtraService.mountain => l.extraMountain,
  ExtraService.searchRescue => l.extraSearchRescue,
  ExtraService.civil => l.extraCivil,
  ExtraService.gas => l.extraGas,
  ExtraService.electricity => l.extraElectricity,
  ExtraService.water => l.extraWater,
  ExtraService.poison => l.extraPoison,
  ExtraService.road => l.extraRoad,
  ExtraService.children => l.extraChildren,
  ExtraService.crisis => l.extraCrisis,
  ExtraService.violence => l.extraViolence,
  ExtraService.doctor => l.extraDoctor,
  ExtraService.advice => l.extraAdvice,
  ExtraService.forest => l.extraForest,
  ExtraService.deaf => l.extraDeaf,
  ExtraService.mobile => l.extraMobile,
};

class ExtraNumbersView extends StatelessWidget {
  const ExtraNumbersView({
    super.key,
    required this.notes,
    required this.onCall,
  });
  final String notes;
  final void Function(String dial, String shown) onCall;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final x = extraNumbers(notes);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Container(
      key: const Key('help-emergency-notes'),
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, n) in x.numbers.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: TbSpace.card,
                endIndent: TbSpace.card,
                color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
              ),
            InkWell(
              key: Key('help-extra-$i'),
              onTap: n.dial.isEmpty ? null : () => onCall(n.dial, n.shown),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: TbSpace.card,
                  vertical: 12,
                ),
                child: _ExtraRow(
                  name: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(extraLabel(l, n), style: theme.textTheme.bodyLarge),
                      // Two lines with one name (Japan's #7119 and #9110)
                      // differ in what the call costs.
                      if (n.free case final free?)
                        Text(
                          free ? l.extraFreeCall : l.extraPaidCall,
                          key: Key('help-extra-cost-$i'),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: muted,
                          ),
                        ),
                    ],
                  ),
                  number: n.shown,
                  numberStyle: theme.textTheme.titleMedium?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: theme.colorScheme.primary,
                  ),
                  callable: n.dial.isNotEmpty,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
          if (x.rest case final rest?)
            Padding(
              padding: EdgeInsets.fromLTRB(
                TbSpace.card,
                x.numbers.isEmpty ? 10 : 14,
                TbSpace.card,
                10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.extraSourceEnglish,
                    style: theme.textTheme.labelLarge?.copyWith(color: muted),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    rest,
                    key: const Key('help-extra-rest'),
                    // The source's own words: English, read left to right.
                    textDirection: TextDirection.ltr,
                    locale: const Locale('en'),
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            )
          else if (x.cut)
            // The source stops after its last number: more may follow.
            Padding(
              padding: const EdgeInsets.fromLTRB(
                TbSpace.card,
                2,
                TbSpace.card,
                10,
              ),
              child: Text(
                '…',
                key: const Key('help-extra-more'),
                style: theme.textTheme.bodyMedium?.copyWith(color: muted),
              ),
            ),
        ],
      ),
    );
  }
}

/// One number's row: its name beside the number and a call icon, or, when
/// the number would leave the name less than half the row (large text on a
/// small phone), the number under the name, so no word is ever split.
class _ExtraRow extends StatelessWidget {
  const _ExtraRow({
    required this.name,
    required this.number,
    required this.numberStyle,
    required this.callable,
    required this.color,
  });

  final Widget name;
  final String number;
  final TextStyle? numberStyle;
  final bool callable;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final trailing = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(number, textDirection: TextDirection.ltr, style: numberStyle),
        if (callable) ...[
          const SizedBox(width: 10),
          // Grows with the text, as a big-text reader needs a visible target.
          Icon(
            Icons.call,
            size: MediaQuery.textScalerOf(context).scale(20).clamp(20, 32),
            color: color,
          ),
        ],
      ],
    );
    return LayoutBuilder(
      builder: (context, box) {
        final painter = TextPainter(
          text: TextSpan(text: number, style: numberStyle),
          textDirection: TextDirection.ltr,
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1,
        )..layout();
        final icon = MediaQuery.textScalerOf(context).scale(20).clamp(20, 32);
        final numberWidth = painter.width + (callable ? icon + 10 : 0) + 12;
        painter.dispose();
        if (box.maxWidth - numberWidth >= box.maxWidth / 2) {
          return Row(
            children: [
              Expanded(child: name),
              const SizedBox(width: 12),
              trailing,
            ],
          );
        }
        return Column(
          key: const Key('help-extra-stacked'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [name, const SizedBox(height: 4), trailing],
        );
      },
    );
  }
}
