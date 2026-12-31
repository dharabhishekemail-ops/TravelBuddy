import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';

/// What a list says before it has anything (direction B): one card with a
/// tinted badge, a short title and, when given, what to do first.  Lines
/// come out even at every text size.
class TbEmptyState extends StatelessWidget {
  const TbEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.body,
  });

  final IconData icon;
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final scaler = MediaQuery.textScalerOf(context);
    final badge = scaler.scale(64).clamp(64.0, 88.0);
    return Material(
      color: scheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        child: Column(
          children: [
            Container(
              width: badge,
              height: badge,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: badge * 0.46,
                color: scheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 14),
            BalancedText(title, style: theme.textTheme.titleMedium),
            if (body != null) ...[
              const SizedBox(height: 6),
              BalancedText(
                body!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The page's main action, pinned under the list at full width (in
/// [Scaffold.bottomNavigationBar]).  Unlike a floating button it never
/// covers the page, and its label stays on one line at every text size
/// instead of being cut.
class TbBottomAction extends StatelessWidget {
  const TbBottomAction({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.buttonKey,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        // Only as tall as the button: an Align without a height factor
        // would take the whole screen.
        child: Align(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                TbSpace.page,
                12,
                TbSpace.page,
                12,
              ),
              child: FilledButton.icon(
                key: buttonKey,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                icon: Icon(icon),
                // One line: a pinned bar grows its text at most 1.4 times
                // (as the system's own bars do) and shrinks a long label to
                // fit, so it never takes a quarter of the screen.
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    textScaler: MediaQuery.textScalerOf(context)
                        .clamp(maxScaleFactor: 1.4),
                  ),
                ),
                onPressed: onPressed,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
