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
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        extraLabel(l, n),
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      n.shown,
                      textDirection: TextDirection.ltr,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    if (n.dial.isNotEmpty) ...[
                      const SizedBox(width: 10),
                      Icon(
                        Icons.call,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                    ],
                  ],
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
