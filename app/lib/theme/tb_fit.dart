/// Labels that never split a word, never end in "…" and never run off the
/// screen (UXQ-01).
///
/// At 200 % text on a small phone, and in languages with long words, a choice
/// chip ran past the screen's edge ("Am besten bewert"), the tab bar read
/// "Сего… Поез… Коше…", a button broke "Знакомьтесь: Лина" before its colon
/// and a pinned button set a long label in tiny type.  These keep the words
/// whole and scale down only as much as the words need.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'tb_layout.dart' show breakableParts;

/// Text that keeps to [maxLines] with every word whole: when it would need
/// more lines or more height than it has, or one word is wider than the
/// space, it is set smaller, just enough (never below [minScale] of its size;
/// past that it ends in "…").
class TbFitText extends StatelessWidget {
  const TbFitText(
    this.text, {
    super.key,
    this.style,
    this.maxLines = 2,
    this.textAlign,
    this.textScaler,
    this.minScale = 0.6,
  });

  final String text;
  final TextStyle? style;
  final int maxLines;
  final TextAlign? textAlign;

  /// The text size to start from; the phone's by default.
  final TextScaler? textScaler;
  final double minScale;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final base = DefaultTextStyle.of(context).style.merge(style);
      final scaler = textScaler ?? MediaQuery.textScalerOf(context);
      final size = base.fontSize;
      var chosen = base;
      if (box.maxWidth.isFinite && size != null) {
        final direction = Directionality.of(context);
        bool fits(TextStyle s) {
          final painter = TextPainter(
            text: TextSpan(text: text, style: s),
            textDirection: direction,
            textScaler: scaler,
            maxLines: maxLines,
          )..layout(maxWidth: box.maxWidth);
          // Within the height it is given too (a tab's label under its icon).
          final over =
              painter.didExceedMaxLines ||
              (box.maxHeight.isFinite && painter.height > box.maxHeight + 0.5);
          painter.dispose();
          if (over) return false;
          var widest = 0.0;
          for (final word in breakableParts(text)) {
            if (word.isEmpty) continue;
            final w = TextPainter(
              text: TextSpan(text: word, style: s),
              textDirection: direction,
              textScaler: scaler,
              maxLines: 1,
            )..layout();
            widest = math.max(widest, w.width);
            w.dispose();
          }
          return widest <= box.maxWidth;
        }

        if (!fits(base)) {
          var low = minScale;
          var high = 1.0;
          for (var i = 0; i < 8; i++) {
            final mid = (low + high) / 2;
            if (fits(base.copyWith(fontSize: size * mid))) {
              low = mid;
            } else {
              high = mid;
            }
          }
          chosen = base.copyWith(fontSize: size * low);
        }
      }
      return Text(
        text,
        style: chosen,
        maxLines: maxLines,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        textScaler: scaler,
      );
    },
  );
}

/// A chip's label that is never wider than [maxWidth] allows: the chip's own
/// padding and check mark are kept; a label too long for one line takes a
/// second line between its words ("Общественный / транспорт"), and only one
/// that still would not fit is scaled down.  Measured here rather than with a
/// LayoutBuilder, because a chip measures its label before laying it out.
class TbChipLabel extends StatelessWidget {
  const TbChipLabel(
    this.text, {
    super.key,
    required this.maxWidth,
    this.avatar = false,
  });

  final String text;

  /// The width the chip may take (its row's width).
  final double maxWidth;

  /// Whether the chip shows an icon before its label (it grows with the
  /// text size, and the check mark of a selected chip takes its place).
  final bool avatar;

  /// The chip's padding on both sides and its check mark.
  static const double _chrome = 76;

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style;
    final scaler = MediaQuery.textScalerOf(context);
    final room = math.max(
      40.0,
      // A selected chip's check mark grows with the text and is wider
      // than the icon it replaces: reserve its full size.
      maxWidth - _chrome - (avatar ? scaler.scale(24) + 16 : 0),
    );
    final direction = Directionality.of(context);
    // A chip sets its label on one line with a fade (softWrap off): ask for
    // wrapping explicitly, so a label wraps between words instead of being
    // cut; a word wider than the chip sets the label just small enough for
    // that word (never below half), still on up to two lines.
    // Measured again at the size chosen: Inter draws small sizes relatively
    // wider (its optical size), so scaling is not proportional.
    final size = style.fontSize;
    final parts = breakableParts(text);
    double widestAt(double f) {
      final scaled = size == null ? style : style.copyWith(fontSize: size * f);
      var m = 0.0;
      for (final w in parts) {
        final p = TextPainter(
          text: TextSpan(text: w, style: scaled),
          textDirection: direction,
          textScaler: scaler,
          maxLines: 1,
        )..layout();
        m = math.max(m, p.width);
        p.dispose();
      }
      return m;
    }

    var fit = 1.0;
    if (size != null) {
      var widest = widestAt(1);
      for (var i = 0; i < 6 && widest > room * 0.97 && fit > 0.5; i++) {
        fit = math.max(0.5, fit * room * 0.97 / widest);
        widest = widestAt(fit);
      }
    }
    final Widget child = Text(
      text,
      maxLines: 2,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.center,
      style: fit < 1 && size != null ? TextStyle(fontSize: size * fit) : null,
    );
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: room),
      child: child,
    );
  }
}

/// The width a row of chips on a page has: the screen less the page edges,
/// within the centred column of at most 640 points.
double tbChipRowWidth(BuildContext context) =>
    math.min(MediaQuery.sizeOf(context).width, 640.0) - 40;
