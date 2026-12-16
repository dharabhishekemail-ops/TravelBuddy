/// Helpers for a page that waits on storage (UX-01): while it waits, the
/// presenter or a tap may change what is on screen, so the page closes only
/// itself and gives the keyboard focus back when it stays.
library;

import 'package:material_ui/material_ui.dart';

/// Closes [state]'s own page after a wait, and only while it is still the
/// page on top: meanwhile the presenter may have opened another, which must
/// not be the one closed.
void closeOwnPage<T extends Object?>(State<StatefulWidget> state, [T? result]) {
  if (!state.mounted) return;
  if (ModalRoute.of(state.context)?.isCurrent ?? false) {
    Navigator.of(state.context).pop(result);
  }
}

/// Gives the focus back to [node] once [state]'s page can take focus again
/// (after the frame that ends the wait), if the page is still open, still
/// on top (focus is never taken from a page above it) and the node still on
/// it.
void refocusAfterWait(State<StatefulWidget> state, FocusNode? node) {
  if (node == null) return;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final at = node.context;
    if (!state.mounted || at == null || !at.mounted) return;
    if (ModalRoute.of(state.context)?.isCurrent ?? false) node.requestFocus();
  });
}
