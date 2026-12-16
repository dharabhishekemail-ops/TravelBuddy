/// The presenter (UX-01, HUM-03): what the screen shows follows what an
/// action's result names, so Lina's words and the screen agree.
///
/// A request names a screen and, for some, one item ([Presentation]).  The
/// home shell opens it; a screen that lists items marks the named one.  If
/// the item is gone, the list is shown instead, and [shown] says what was
/// really shown, so Lina never describes something that is not on screen.
library;

import 'package:material_ui/material_ui.dart';

import 'action_registry.dart';

class Presenter extends ChangeNotifier {
  Presentation? _pending;
  Presentation? _shown;
  int _sequence = 0;

  /// What was last really put on screen; null when the last request could
  /// not be opened (a page on top would not close, such as an editor that is
  /// saving).
  Presentation? get shown => _shown;

  /// Raised with every request, so a screen marks an item once per request.
  int get sequence => _sequence;

  /// Asks for [p] to be shown.
  void show(Presentation p) {
    _pending = p;
    _sequence++;
    notifyListeners();
  }

  /// The request waiting to be opened, once.
  Presentation? takePending() {
    final p = _pending;
    _pending = null;
    return p;
  }

  /// The shell reports what it opened, or null for nothing.
  void opened(Presentation? p) {
    _shown = p;
    notifyListeners();
  }

  /// True when [screen] should mark the item [id].
  bool marks(AppScreen screen, String id) =>
      _shown?.screen == screen && _shown?.id == id;
}

/// Closes [state]'s own page after a wait, and only while it is still the
/// page on top: meanwhile the presenter may have opened another, which must
/// not be the one closed (UX-01).
void closeOwnPage<T extends Object?>(State<StatefulWidget> state, [T? result]) {
  if (!state.mounted) return;
  if (ModalRoute.of(state.context)?.isCurrent ?? false) {
    Navigator.of(state.context).pop(result);
  }
}

class PresenterScope extends InheritedNotifier<Presenter> {
  const PresenterScope({
    super.key,
    required Presenter presenter,
    required super.child,
  }) : super(notifier: presenter);

  /// Null when the app was built without one (some tests).
  static Presenter? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PresenterScope>()?.notifier;
}
