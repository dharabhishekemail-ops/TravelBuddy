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

/// Large headings follow the phone's text size but grow at most 1.4 times,
/// as large titles do in the phones' own apps; body text keeps the full scale
/// (accessibility).  Without this a 2x text setting made the trip name and
/// Lina's greeting fill the screen.
TextScaler headingScaler(BuildContext context) =>
    MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4);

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
