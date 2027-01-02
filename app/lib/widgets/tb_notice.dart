import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart';

/// How a [TbNotice] reads: a calm note, something the phone refused
/// (caution), or a failure.
enum TbNoticeTone { info, caution, error }

/// A short message inside a page, in a card of its own (direction B): a
/// tinted icon, the message in readable body text, and at most one action
/// under it.  Used where a screen must say that something did not work and
/// what to do instead, so it reads as part of the design rather than as red
/// text dropped between fields.  Wraps at every text size; the icon stays
/// beside the first line.
class TbNotice extends StatelessWidget {
  const TbNotice({
    super.key,
    required this.message,
    this.tone = TbNoticeTone.caution,
    this.icon,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.actionKey,
    this.messageKey,
  });

  final String message;
  final TbNoticeTone tone;
  final IconData? icon;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;
  final Key? actionKey;
  final Key? messageKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final (tint, accent) = switch (tone) {
      TbNoticeTone.info => (scheme.surfaceContainerHigh, scheme.primary),
      // Red is for emergencies only (docs/design/DESIGN.md): a failure is
      // told in the caution colours, with its own icon.
      TbNoticeTone.caution || TbNoticeTone.error =>
        dark
            ? (TbColors.cautionTint, TbColors.caution)
            : (scheme.tertiaryContainer, scheme.onTertiaryContainer),
    };
    final scaler = MediaQuery.textScalerOf(context);
    final iconSize = scaler.scale(22).clamp(22.0, 34.0);
    final label = actionLabel;
    return Material(
      color: tint,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          TbSpace.card,
          14,
          TbSpace.card,
          14,
        ),
        child: LayoutBuilder(
          builder: (context, box) {
            final mark = Icon(
              icon ??
                  switch (tone) {
                    TbNoticeTone.info => Icons.info_outline,
                    TbNoticeTone.caution => Icons.lock_outline,
                    TbNoticeTone.error => Icons.error_outline,
                  },
              size: iconSize,
              color: accent,
            );
            final body = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  key: messageKey,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface,
                    height: 1.35,
                  ),
                ),
                if (label != null) ...[
                  const SizedBox(height: 6),
                  TextButton.icon(
                    key: actionKey,
                    style: TextButton.styleFrom(
                      foregroundColor: accent,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      alignment: AlignmentDirectional.centerStart,
                      // At least 48 x 48 to tap (Android and iOS guidance).
                      minimumSize: const Size(48, 48),
                      tapTargetSize: MaterialTapTargetSize.padded,
                    ),
                    icon: Icon(
                      actionIcon ?? Icons.arrow_forward,
                      size: scaler.scale(18).clamp(18.0, 28.0),
                    ),
                    label: Text(label),
                    onPressed: onAction,
                  ),
                ],
              ],
            );
            // Beside the icon the message needs room for about a dozen
            // letters a line; with less (large text on a narrow phone) the
            // icon goes above it and the message takes the whole width,
            // rather than two words a line.
            final roomBeside = box.maxWidth - iconSize - 12;
            final letter = scaler.scale(
              theme.textTheme.bodyMedium?.fontSize ?? 14,
            );
            if (roomBeside < letter * 12) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [mark, const SizedBox(height: 10), body],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                mark,
                const SizedBox(width: 12),
                Expanded(child: body),
              ],
            );
          },
        ),
      ),
    );
  }
}
