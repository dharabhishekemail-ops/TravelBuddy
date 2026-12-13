import 'package:material_ui/material_ui.dart';

import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../l10n/app_localizations.dart';
import '../medication/medication_screens.dart';
import '../registry/coverage_screen.dart';
import '../widgets/purpose_page.dart';

/// Help and reminders.  Emergency numbers work today from the bundled
/// registry, offline and without a pass (SAF-01).  Trip-aware help cards
/// arrive in WP-21, reminders in WP-16 and WP-22.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PurposePage(
      icon: Icons.health_and_safety,
      purpose: l.purposeHelp,
      requirements: 'SAF-01..05, MED-01..05, KID-01, UX-03',
      children: [
        FilledButton.tonalIcon(
          key: const Key('help-emergency-numbers'),
          icon: const Icon(Icons.local_phone),
          label: Text(l.helpFindNumbers),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const CoverageScreen()),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            key: const Key('help-medication'),
            leading: const Icon(Icons.medication_outlined),
            title: Text(l.medTitle),
            subtitle: Text(l.medSubtitle),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const MedicationListScreen(),
              ),
            ),
          ),
        ),
        if (ChildCardScope.maybeOf(context) != null)
          Card(
            child: ListTile(
              key: const Key('help-child-cards'),
              leading: const Icon(Icons.child_care),
              title: Text(l.childCardsTitle),
              subtitle: Text(l.childCardsSubtitle),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ChildCardListScreen(),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
