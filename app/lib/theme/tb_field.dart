/// Field labels that are never cut off (UXQ-01).
///
/// Material's label sits inside the field on one line and ends in "…" when
/// it is longer than the field: at 200 % text on a small phone "Car: colour,
/// make, model" showed as "Car: colour, ma…", and in German or Russian even
/// at normal text.  [TbLabelled] keeps the usual floating label while it
/// fits on one line, and otherwise puts the whole label above the field,
/// wrapping, with the field still announced by it.
library;

import 'package:material_ui/material_ui.dart';

/// A text field or dropdown labelled [label]: [field] receives the
/// decoration to use ([base] with the label inside or without it).
class TbLabelled extends StatelessWidget {
  const TbLabelled({
    super.key,
    required this.label,
    required this.field,
    this.base = const InputDecoration(),
    this.dropdown = false,
  });

  final String label;
  final InputDecoration base;
  final Widget Function(InputDecoration decoration) field;

  /// A dropdown: its arrow takes room from the label too.
  final bool dropdown;

  /// Whether [label] fits on one line in a field [width] wide: the field's
  /// padding on both sides (16 each), and a dropdown's arrow (32).
  static bool fits(
    BuildContext context,
    String label,
    double width, {
    bool dropdown = false,
  }) {
    final inset = dropdown ? 64.0 : 32.0;
    final theme = Theme.of(context);
    final painter = TextPainter(
      text: TextSpan(text: label, style: theme.textTheme.bodyLarge),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final ok = !painter.didExceedMaxLines && painter.width <= width - inset;
    painter.dispose();
    return ok;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      if (!box.hasBoundedWidth ||
          fits(context, label, box.maxWidth, dropdown: dropdown)) {
        return field(base.copyWith(labelText: label));
      }
      final theme = Theme.of(context);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Read once, as the field's own label below.
          ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          // The hint shows whenever the field is empty: whole, wrapping.
          Semantics(
            label: label,
            child: field(base.copyWith(hintMaxLines: base.hintMaxLines ?? 3)),
          ),
        ],
      );
    },
  );
}
