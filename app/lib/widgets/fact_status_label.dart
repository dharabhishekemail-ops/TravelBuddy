import 'package:material_ui/material_ui.dart';

import '../core/provenance.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_theme.dart';

/// Shows how a fact is known: a status badge, when it was checked and who
/// said so (DAT-02, UX-02).  The badge carries text and an icon, never colour
/// alone (PRV-04).  An expired live value reads "Live status unavailable".
class FactStatusLabel extends StatelessWidget {
  const FactStatusLabel({super.key, required this.fact, required this.now});

  final Sourced<Object?> fact;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final status = fact.statusAt(now);
    final (label, icon, color) = switch (status) {
      FactStatus.live => (l.factLive, Icons.sensors, scheme.primary),
      FactStatus.scheduled => (
        l.factScheduled,
        Icons.schedule,
        scheme.secondary,
      ),
      FactStatus.cached => (l.factCached, Icons.history, scheme.tertiary),
      FactStatus.estimated => (
        l.factEstimated,
        Icons.trending_flat,
        scheme.tertiary,
      ),
      FactStatus.unknown => (l.factUnknown, Icons.help_outline, scheme.outline),
    };
    final when = fact.retrievedAt ?? fact.providerTime;
    final details = <String>[
      if (fact.isStaleAt(now)) l.factLiveUnavailable,
      if (when != null)
        l.factCheckedAt(
          MaterialLocalizations.of(context)
              .formatTimeOfDay(TimeOfDay.fromDateTime(when.toLocal())),
        ),
      if (fact.source != null) l.factSource(fact.source!.name),
    ];
    return Semantics(
      container: true,
      label: [label, ...details].join(', '),
      child: ExcludeSemantics(
        child: Wrap(
          spacing: 6,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    label,
                    key: const Key('fact-status'),
                    style: weighted(TextStyle(color: color), FontWeight.w600),
                  ),
                ),
              ],
            ),
            for (final d in details)
              Text(d, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
