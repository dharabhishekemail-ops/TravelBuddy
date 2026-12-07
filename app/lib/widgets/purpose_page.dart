import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

/// A page whose features are not built yet: its purpose, the requirement IDs
/// that will land on it, and any actions that already work.  Requirement IDs
/// are shown for testers and are not translated.
class PurposePage extends StatelessWidget {
  const PurposePage({
    super.key,
    required this.icon,
    required this.purpose,
    required this.requirements,
    this.children = const [],
  });

  final IconData icon;
  final String purpose;
  final String requirements;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Icon(icon, size: 48, color: theme.colorScheme.primary),
        const SizedBox(height: 12),
        Text(purpose, style: theme.textTheme.titleMedium),
        const SizedBox(height: 16),
        ...children,
        if (children.isNotEmpty) const SizedBox(height: 16),
        Text(l.comingLater, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 4),
        Text(
          requirements,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
