import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../trips/trip_book.dart';
import '../widgets/purpose_page.dart';
import 'interpreter_screen.dart';

/// The guide's home (CON-01, CON-02).  Conversation arrives in WP-11.
class CompanionScreen extends StatelessWidget {
  const CompanionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final active = TripScope.of(context).active;
    return PurposePage(
      icon: Icons.record_voice_over,
      purpose: l.purposeCompanion,
      requirements: 'CON-01..06, INT-01..05, UX-01',
      children: [
        Card(
          child: ListTile(
            key: const Key('ai-disclosure'),
            leading: const Icon(Icons.smart_toy_outlined),
            title: Text(l.aiDisclosure),
          ),
        ),
        Card(
          child: ListTile(
            key: const Key('companion-trip'),
            leading: const Icon(Icons.luggage_outlined),
            title: Text(
              active == null
                  ? l.companionNoTrip
                  : l.companionActiveTrip(active.title),
            ),
          ),
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          key: const Key('open-interpreter'),
          icon: const Icon(Icons.translate),
          label: Text(l.screenInterpreter),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const InterpreterScreen()),
          ),
        ),
      ],
    );
  }
}
