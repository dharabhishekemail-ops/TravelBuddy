/// Dropdowns that keep a long choice whole at large text (PRV-04, UXQ-01).
///
/// Flutter's form dropdown is dense by default: one line of fixed height, so
/// at 200 % text on a small phone "Same as the app" showed as "Same as the".
/// Every dropdown of the app is built non-dense with [tbDropDecoration] and
/// [TbChoice] items: up to two lines, then "…", the height of a text field
/// at normal text and taller only when the text needs it.
library;

import 'package:material_ui/material_ui.dart';

/// [base] with the padding of a non-dense dropdown: 4 at normal text (the
/// height of the text fields), more as the text grows so a two-line value
/// keeps clear of the floating label.
InputDecoration tbDropDecoration(BuildContext context, InputDecoration base) =>
    base.copyWith(
      contentPadding: EdgeInsetsDirectional.symmetric(
        horizontal: 14,
        vertical: (6 * MediaQuery.textScalerOf(context).scale(1) - 2).clamp(
          4.0,
          12.0,
        ),
      ),
    );

/// A dropdown choice: up to two lines, then "…".
class TbChoice extends StatelessWidget {
  const TbChoice(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, maxLines: 2, overflow: TextOverflow.ellipsis);
}
