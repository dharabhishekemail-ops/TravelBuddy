/// Chip labels that never run off the screen (UXQ-01).
///
/// At 200 % text on a small phone, and in languages with long words, a choice
/// chip ran past the screen's edge ("Am besten bewert").  A chip's label is
/// scaled down only when it would not fit on the row at all.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A chip's label that is never wider than [maxWidth] allows: the chip's own
/// padding and check mark are kept, and the text is scaled down only when it
/// would not fit on the screen at all.
class TbChipLabel extends StatelessWidget {
  const TbChipLabel(this.text, {super.key, required this.maxWidth});

  final String text;

  /// The width the chip may take (its row's width).
  final double maxWidth;

  /// The chip's padding on both sides and its check mark.
  static const double _chrome = 76;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: math.max(40, maxWidth - _chrome)),
    child: FittedBox(fit: BoxFit.scaleDown, child: Text(text, maxLines: 1)),
  );
}

/// The width a row of chips on a page has: the screen less the page edges,
/// within the centred column of at most 640 points.
double tbChipRowWidth(BuildContext context) =>
    math.min(MediaQuery.sizeOf(context).width, 640.0) - 40;
