import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../location/directions.dart';
import '../theme/tb_layout.dart';
import '../widgets/tb_notice.dart';

/// The steps for a lost wallet, cards or passport (SAF-02), in order: the
/// same list on this page and in what Lina reads out with help.lost.
List<(String, String)> lostSteps(AppLocalizations l) => [
  ('search', l.lostStepSearch),
  ('block', l.lostStepBlock),
  ('police', l.lostStepPolice),
  ('passport', l.lostStepPassport),
  ('wallet', l.lostStepWallet),
];

/// What the maps app is asked to find: a category every maps app knows.
const lostPoliceQuery = 'police station';

/// A lost wallet, cards or passport: calm steps, one at a time, each ticked
/// when done (on this page only), and the nearest police station one tap
/// away in the phone's maps app.
class LostScreen extends StatefulWidget {
  const LostScreen({super.key});

  @override
  State<LostScreen> createState() => _LostScreenState();
}

class _LostScreenState extends State<LostScreen> {
  final _done = <String>{};

  void _toggle(String id) =>
      setState(() => _done.contains(id) ? _done.remove(id) : _done.add(id));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final steps = lostSteps(l);
    // The number's circle grows with the text, up to a point.
    final radius = MediaQuery.textScalerOf(context).scale(16).clamp(16.0, 26.0);
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.lostTitle)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            TbNotice(
              key: const Key('lost-danger'),
              message: l.lostDanger,
              tone: TbNoticeTone.caution,
              icon: Icons.emergency_outlined,
              actionLabel: l.lostEmergencyNumbers,
              actionIcon: Icons.call_outlined,
              actionKey: const Key('lost-emergency'),
              onAction: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: TbSpace.section),
            Text(
              l.lostIntro,
              key: const Key('lost-intro'),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            for (final (i, (id, text)) in steps.indexed) ...[
              Card(
                key: Key('lost-step-$id'),
                margin: const EdgeInsets.only(bottom: TbSpace.gap),
                child: Padding(
                  padding: const EdgeInsets.all(TbSpace.card),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Read out as "2. Block your cards…", ticked or not,
                      // whether the circle shows the number or a check.
                      Semantics(
                        container: true,
                        excludeSemantics: true,
                        checked: _done.contains(id),
                        label: '${i + 1}. $text',
                        onTap: () => _toggle(id),
                        child: InkWell(
                          key: Key('lost-tick-$id'),
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _toggle(id),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ExcludeSemantics(
                                child: CircleAvatar(
                                  radius: radius,
                                  backgroundColor: _done.contains(id)
                                      ? scheme.primary
                                      : scheme.secondaryContainer,
                                  foregroundColor: _done.contains(id)
                                      ? scheme.onPrimary
                                      : scheme.onSecondaryContainer,
                                  child: _done.contains(id)
                                      ? Icon(Icons.check, size: radius * 1.1)
                                      : Text(
                                          '${i + 1}',
                                          style: theme.textTheme.labelLarge
                                              ?.copyWith(
                                                // CircleAvatar turns text
                                                // scaling off: sized from
                                                // the circle instead.
                                                fontSize: radius * 0.9,
                                                color:
                                                    scheme.onSecondaryContainer,
                                              ),
                                        ),
                                ),
                              ),
                              const SizedBox(width: TbSpace.gap),
                              Expanded(
                                child: Text(
                                  text,
                                  key: Key('lost-text-$id'),
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: _done.contains(id)
                                        ? scheme.onSurfaceVariant
                                        : null,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (id == 'police') ...[
                        const SizedBox(height: TbSpace.gap),
                        // Under the step's words, not under its number.
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: radius * 2 + TbSpace.gap,
                          ),
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: FilledButton.tonalIcon(
                              key: const Key('lost-police'),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(48, 48),
                              ),
                              icon: const Icon(Icons.local_police_outlined),
                              label: Text(l.lostFindPolice),
                              onPressed: () => openNearby(
                                lostPoliceQuery,
                                Theme.of(context).platform,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
