import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../trips/trip_book.dart';
import '../trips/trip_editor.dart';

/// First run (ACC-01, CON-01): who the guide is, then straight to a trip or to
/// the app.  Nothing here asks for a permission (ACC-03).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = TripScope.of(context);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 24),
            Icon(
              Icons.travel_explore,
              size: 72,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              l.welcomeHeadline,
              key: const Key('welcome-headline'),
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(l.aiDisclosure, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 32),
            FilledButton.icon(
              key: const Key('welcome-start'),
              icon: const Icon(Icons.luggage),
              label: Text(l.welcomeStart),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TripEditorScreen(),
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              key: const Key('welcome-later'),
              onPressed: book.markWelcomeSeen,
              child: Text(l.welcomeLater),
            ),
          ],
        ),
      ),
    );
  }
}
