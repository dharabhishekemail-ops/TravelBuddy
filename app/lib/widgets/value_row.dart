import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';

/// A label (with an optional quieter line under it) and a value such as an
/// amount.  Side by side when both fit cleanly; otherwise the value goes
/// under the label, so nothing is broken into scraps at large text sizes or
/// in long languages (UXQ-01: aligned, nothing cut off, any screen).
class ValueRow extends StatelessWidget {
  const ValueRow({
    super.key,
    required this.label,
    required this.value,
    this.detail,
    this.labelStyle,
    this.valueStyle,
    this.detailStyle,
    this.valueKey,
    this.stacked,
  });

  final String label;
  final String value;
  final String? detail;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final TextStyle? detailStyle;
  final Key? valueKey;

  /// Forces the layout (a group of rows decides together, so they look
  /// alike); null decides from this row alone.
  final bool? stacked;

  static const _gap = 16.0;

  /// Whether a row with these texts fits side by side in [maxWidth].
  static bool fits(
    BuildContext context,
    double maxWidth, {
    required String label,
    required String value,
    String? detail,
    TextStyle? labelStyle,
    TextStyle? valueStyle,
    TextStyle? detailStyle,
  }) {
    double w(String t, TextStyle? s) => _measure(context, t, s);
    final vw = w(value, valueStyle);
    final room = maxWidth - vw - _gap;
    return vw <= maxWidth * 0.5 &&
        w(label, labelStyle) <= room &&
        (detail == null || w(detail, detailStyle) <= room);
  }

  static double _measure(BuildContext context, String text, TextStyle? style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    return painter.width;
  }

  double _width(BuildContext context, String text, TextStyle? style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    return painter.width;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ls = labelStyle ?? theme.textTheme.bodyLarge;
    final vs = valueStyle ?? theme.textTheme.bodyLarge;
    final ds =
        detailStyle ??
        theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        );
    final valueText = Text(value, key: valueKey, style: vs);
    return LayoutBuilder(
      builder: (context, box) {
        final max = box.maxWidth;
        final vw = _width(context, value, vs);
        final lw = _width(context, label, ls);
        final dw = detail == null ? 0.0 : _width(context, detail!, ds);
        final room = max - vw - _gap;
        // Side by side only when the label and its detail each fit on one
        // line beside the value, and the value takes at most half the row.
        final sideBySide = stacked == null
            ? vw <= max * 0.5 && lw <= room && dw <= room
            : !stacked!;
        final left = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: ls),
            if (detail != null) Text(detail!, style: ds),
          ],
        );
        if (sideBySide) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: left),
                const SizedBox(width: _gap),
                valueText,
              ],
            ),
          );
        }
        // The full width, from the start edge: never centred by a parent.
        return SizedBox(
          width: max,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [left, const SizedBox(height: 2), valueText],
            ),
          ),
        );
      },
    );
  }
}

/// A page title that never cuts off: at the app's heading size, shrunk a
/// little to fit when a long title meets a narrow phone.
class PageTitle extends StatelessWidget {
  const PageTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: AlignmentDirectional.centerStart,
    child: Text(text, textScaler: headingScaler(context)),
  );
}
