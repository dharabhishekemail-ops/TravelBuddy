import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';

/// A page whose features are not built yet: what it is for, any actions that
/// already work, and a plain note that the rest comes later.  The requirement
/// IDs it will carry live in docs/WORK_PACKAGES.md, never on the screen.
/// Before an App Store submission such pages must be finished or hidden
/// (guideline 2.1, docs/APP_STORE_READINESS.md).
class PurposePage extends StatelessWidget {
  const PurposePage({
    super.key,
    required this.icon,
    required this.purpose,
    this.children = const [],
  });

  final IconData icon;
  final String purpose;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return ListView(
      padding: kPagePadding.copyWith(top: TbSpace.section),
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, size: 32, color: theme.colorScheme.primary),
          ),
        ),
        const SizedBox(height: TbSpace.card),
        Text(
          purpose,
          style: theme.textTheme.titleMedium,
          textScaler: headingScaler(context),
        ),
        const SizedBox(height: TbSpace.gap),
        ...children,
        if (children.isNotEmpty) const SizedBox(height: TbSpace.gap),
        Text(
          l.comingLater,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
