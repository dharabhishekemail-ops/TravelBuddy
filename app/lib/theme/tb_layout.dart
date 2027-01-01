import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// One spacing system for every screen (UX polish, 25-Dec-2026).  Screens use
/// these instead of their own numbers, so edges line up from page to page on
/// any phone or tablet: nothing is sized for one device.
abstract final class TbSpace {
  /// Left and right edge of every page, the app bar title included.
  static const page = 20.0;

  /// Inside a card.
  static const card = 16.0;

  /// Between related items.
  static const gap = 12.0;

  /// Between sections.
  static const section = 24.0;
}

/// The page's left and right edges.
const kPageInsets = EdgeInsets.symmetric(horizontal: TbSpace.page);

/// A page's scroll padding: page edges, a little air on top, room at the end.
const kPagePadding = EdgeInsets.fromLTRB(
  TbSpace.page,
  8,
  TbSpace.page,
  TbSpace.section + 8,
);

/// The app's text scaling (PRV-04), as the phones do at large sizes (iOS
/// Dynamic Type; Android 14's nonlinear font scaling): everyday text grows
/// fully, larger text grows by less, and order is always kept - a heading
/// stays larger than the body text under it at every setting.  The extra
/// size is what 12 pt text would gain plus a third of the setting on the
/// points above 12.  With [factor] 2: 14 pt becomes 26.6 pt, 16 pt 29.3 pt,
/// 22 pt 37.3 pt, 28 pt 45.3 pt.  At [factor] 1 nothing changes.
class TbTextScaler extends TextScaler {
  const TbTextScaler(this.factor);

  /// The text size the person chose (phone times app setting).
  final double factor;

  static const _full = 12.0;
  static const _rest = 1 / 3;

  @override
  double scale(double fontSize) {
    if (factor <= 1) return fontSize * factor;
    final grows = fontSize <= _full
        ? fontSize
        : _full + (fontSize - _full) * _rest;
    return fontSize + (factor - 1) * grows;
  }

  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => factor;

  @override
  bool operator ==(Object other) =>
      other is TbTextScaler && other.factor == factor;

  @override
  int get hashCode => factor.hashCode;

  @override
  String toString() => 'TbTextScaler($factor)';
}

/// Large headings follow the phone's text size but grow at most 1.4 times,
/// as large titles do in the phones' own apps; body text keeps the full scale
/// (accessibility).  Without this a 2x text setting made the trip name and
/// Lina's greeting fill the screen.
TextScaler headingScaler(BuildContext context) =>
    MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4);

/// A picture or map in a page: 4:3, but never taller than [maxShare] of the
/// screen (a phone held sideways, a short window), where it becomes a wide
/// banner instead.
class MediaBox extends StatelessWidget {
  const MediaBox({super.key, required this.child, this.maxShare = 0.45});
  final Widget child;
  final double maxShare;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.sizeOf(context).height * maxShare,
    ),
    child: AspectRatio(aspectRatio: 4 / 3, child: child),
  );
}

/// The widest a page's content grows (tablets, landscape, foldables): text and
/// buttons stay in a readable column, centred, instead of stretching across a
/// large screen.  Phones are narrower, so nothing changes there.
const kMaxContentWidth = 640.0;

/// Keeps [child] within [kMaxContentWidth], centred at the top.
class PageColumn extends StatelessWidget {
  const PageColumn({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
      child: child,
    ),
  );
}

/// A page title that never cuts off: at the app's heading size, shrunk a
/// little to fit when a long title meets a narrow phone.
class PageTitle extends StatelessWidget {
  const PageTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    // On a wide screen (a tablet) the page's content is a centred column:
    // the title starts where that column starts, not at the screen's edge.
    final width = MediaQuery.sizeOf(context).width;
    final column = width > kMaxContentWidth
        ? (width - kMaxContentWidth) / 2
        : 0.0;
    final leading = (ModalRoute.of(context)?.impliesAppBarDismissal ?? false)
        ? kToolbarHeight
        : 0.0;
    final pad = column > leading ? column - leading : 0.0;
    return Padding(
      padding: EdgeInsetsDirectional.only(start: pad),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(text, textScaler: headingScaler(context)),
      ),
    );
  }
}

/// The separator between short facts on one line ("Ambulance · Fire",
/// "Apr 12 · You"): the dot stays with the word before it, so a line never
/// starts with it.
const kDotSeparator = '\u00A0· ';

/// [text] with every " · " made into [kDotSeparator].
String keepDots(String text) => text.replaceAll(' · ', kDotSeparator);

/// Text that wraps between words and never inside one ("Rettungsdienst" must
/// not become "Rettungs / dienst" on an emergency button).  When its longest
/// word is wider than the space, the text shrinks just enough for that word
/// to fit (to half its size at most); otherwise it is drawn at its normal
/// size.
class FitWordsText extends StatelessWidget {
  const FitWordsText(this.text, {super.key, this.style});
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final base = DefaultTextStyle.of(context).style.merge(style);
      final scaler = MediaQuery.textScalerOf(context);
      final size = scaler.scale(base.fontSize ?? 14);
      var widest = 0.0;
      for (final word in breakableParts(text)) {
        final painter = TextPainter(
          text: TextSpan(
            text: word,
            style: base.copyWith(fontSize: size),
          ),
          textDirection: Directionality.of(context),
          maxLines: 1,
        )..layout();
        if (painter.width > widest) widest = painter.width;
      }
      // A few pixels to spare: line breaking rounds differently from a
      // single measured word.
      final room = box.maxWidth - 4;
      final fit = widest > room && widest > 0
          ? (room / widest).clamp(0.5, 1.0)
          : 1.0;
      return Text(
        keepDots(text),
        style: base.copyWith(fontSize: size * fit),
        textScaler: TextScaler.noScaling,
      );
    },
  );
}

/// The pieces of [text] a line may not break inside: words, with a hyphen
/// or a slash ending a piece ("Medikamenten-" / "Erinnerungen"), as the line
/// breaker allows a break after them.
List<String> breakableParts(String text) => text
    .split(RegExp(r'\s+|(?<=[-\u2010/])'))
    .where((w) => w.isNotEmpty)
    .toList();

/// The widest single word of [text] in [style] at the phone's text size.
double widestWord(BuildContext context, String text, TextStyle style) {
  var widest = 0.0;
  for (final word in breakableParts(text)) {
    if (word.isEmpty) continue;
    final painter = TextPainter(
      text: TextSpan(text: word, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    widest = math.max(widest, painter.width);
    painter.dispose();
  }
  return widest;
}

/// Centred text whose lines come out even: it takes the narrowest width that
/// keeps the same number of lines, so a heading never leaves one short word
/// alone on its last line ("Add a photo of / it" becomes "Add a photo / of
/// it").  One line stays as it is.  Words are never split: a word wider than
/// the space sets the whole heading smaller (down to 60 %).
class BalancedText extends StatelessWidget {
  const BalancedText(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      var resolved = DefaultTextStyle.of(context).style.merge(style);
      // A word wider than the space would be split mid-word ("Бронировани/е
      // готово" at large text): set the heading just small enough instead.
      var widest = widestWord(context, text, resolved);
      if (box.maxWidth.isFinite &&
          widest > box.maxWidth &&
          resolved.fontSize != null) {
        final fit = math.max(0.6, box.maxWidth / widest * 0.98);
        resolved = resolved.copyWith(fontSize: resolved.fontSize! * fit);
        widest = widestWord(context, text, resolved);
      }
      final painter = TextPainter(
        text: TextSpan(text: text, style: resolved),
        textScaler: MediaQuery.textScalerOf(context),
        textDirection: Directionality.of(context),
        textAlign: TextAlign.center,
      );
      int lines(double width) {
        painter.layout(maxWidth: width);
        return painter.computeLineMetrics().length;
      }

      final full = box.maxWidth;
      var width = full;
      if (full.isFinite) {
        final want = lines(full);
        if (want > 1) {
          // Never narrower than the longest word, or balancing would split
          // it and still count the same number of lines.
          var low = math.min(full, math.max(full / 2, widest + 1));
          var high = full;
          for (var i = 0; i < 12; i++) {
            final mid = (low + high) / 2;
            if (lines(mid) > want) {
              low = mid;
            } else {
              high = mid;
            }
          }
          width = math.min(full, high + 1);
        }
      }
      painter.dispose();
      return Center(
        child: SizedBox(
          width: width,
          child: Text(text, style: resolved, textAlign: TextAlign.center),
        ),
      );
    },
  );
}
