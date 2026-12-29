import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';

/// One line of a quiet list (direction B): an accent icon, a title, an
/// optional line under it, an optional value at the end and a chevron when
/// it opens something.  Rows sit in a [TbRowGroup], which draws the card
/// and the thin dividers.  Everything wraps; nothing is cut off at any text
/// size, and the value moves under the title when it does not fit beside it.
class TbRow extends StatelessWidget {
  const TbRow({
    super.key,
    required this.title,
    this.icon,
    this.subtitle,
    this.value,
    this.onTap,
    this.iconColor,
    this.titleStyle,
  });

  final IconData? icon;
  final String title;
  final String? subtitle;
  final String? value;
  final VoidCallback? onTap;
  final Color? iconColor;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final big = scaler.scale(16) > 24;
    final valueText = value == null
        ? null
        : Text(
            value!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: muted,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          );
    final texts = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: titleStyle ?? theme.textTheme.titleMedium),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(color: muted),
          ),
        ],
        if (big && valueText != null) ...[const SizedBox(height: 4), valueText],
      ],
    );
    final row = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: TbSpace.card,
        vertical: 14,
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: scaler.scale(22).clamp(22, 36),
              color: iconColor ?? theme.colorScheme.primary,
            ),
            const SizedBox(width: 14),
          ],
          Expanded(child: texts),
          if (!big && valueText != null) ...[
            const SizedBox(width: 12),
            valueText,
          ],
          if (onTap != null) ...[
            const SizedBox(width: 8),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? Icons.chevron_left
                  : Icons.chevron_right,
              size: 20,
              color: theme.colorScheme.outline,
            ),
          ],
        ],
      ),
    );
    if (onTap == null) return row;
    return InkWell(onTap: onTap, child: row);
  }
}

/// A card of [TbRow]s with thin dividers between them.
class TbRowGroup extends StatelessWidget {
  const TbRowGroup({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: TbSpace.card,
                endIndent: TbSpace.card,
                color: scheme.outlineVariant,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// A small muted heading above a group ("Be ready", "Expenses").
class TbSectionLabel extends StatelessWidget {
  const TbSectionLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
