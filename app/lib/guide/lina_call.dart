import 'package:material_ui/material_ui.dart';

import '../conversation/worker_client.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_theme.dart';
import 'conversation_screen.dart';
import 'guide_name.dart';

/// A conversation with Lina, or the Interpreter, that lasts across screens
/// (Abhishek, 29-Dec-2026: "as soon as the screen changes to any other
/// screen, Lina stops talking").  It used to be a page of its own, so any
/// move to another screen closed it, including the screens Lina opens
/// herself to show what she says (UX-01).
///
/// Now the conversation lives above the app's pages.  Open, it covers them;
/// the phone's back gesture, or a screen Lina opens, makes it small: a
/// bubble with her face above the tab bar while she keeps talking and
/// listening.  A tap on the bubble opens it again; End stops it.  While it
/// is open a transparent page sits on top of the app's pages, so the back
/// gesture and the presenter close that page, and the conversation follows.
class LinaCall extends ChangeNotifier {
  ConversationScreen? _screen;
  GlobalKey _key = GlobalKey();
  bool _expanded = false;
  bool _talking = false;
  bool _speaking = false;
  Route<void>? _route;
  NavigatorState? _navigator;

  /// A conversation exists (open or small).
  bool get active => _screen != null;

  /// It covers the app's pages.
  bool get expanded => _expanded;

  /// The live session is on: Lina listens and answers.
  bool get talking => _talking;

  /// Lina's voice is playing.
  bool get speaking => _speaking;

  /// The conversation's own page, kept alive across screens.
  ConversationScreen? get screen => _screen;
  GlobalKey get key => _key;

  /// Opens a conversation (or the Interpreter): the one already running
  /// when it is the same kind, otherwise a new one in its place.
  void start(
    BuildContext context, {
    required WorkerClient worker,
    bool interpreter = false,
    bool withFace = false,
  }) {
    final current = _screen;
    if (current == null || current.interpreter != interpreter) {
      _key = GlobalKey();
      _talking = false;
      _speaking = false;
      _screen = ConversationScreen(
        key: _key,
        worker: worker,
        interpreter: interpreter,
        withFace: withFace,
        onTalkingChanged: _setTalking,
        onSpeakingChanged: _setSpeaking,
        onMinimize: minimize,
        onTapWaiting: expand,
      );
      // Already open: show the new one in its place.
      notifyListeners();
    }
    _open(Navigator.of(context));
  }

  /// Opens the running conversation again (a tap on the bubble, which is
  /// above the app's pages: the pages it was opened over are used).
  void expand() {
    final navigator = _navigator;
    if (_screen == null || navigator == null || !navigator.mounted) return;
    _open(navigator);
  }

  void _open(NavigatorState navigator) {
    if (_expanded && _route?.isActive == true) return;
    _expanded = true;
    _navigator = navigator;
    final route = PageRouteBuilder<void>(
      opaque: false,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      settings: const RouteSettings(name: linaCallRoute),
      pageBuilder: (_, _, _) => const SizedBox.shrink(),
    );
    _route = route;
    notifyListeners();
    navigator.push(route).whenComplete(() {
      if (identical(_route, route)) _closed();
    });
  }

  /// Its page was closed (back, or a screen Lina opened): small while
  /// talking, gone when not.
  void _closed() {
    _route = null;
    _expanded = false;
    if (!_talking) {
      _screen = null;
    }
    notifyListeners();
  }

  /// Makes it small (the page's back arrow).
  void minimize() {
    final route = _route;
    if (route != null && route.isActive) {
      _navigator?.removeRoute(route);
      _closed();
    } else {
      _closed();
    }
  }

  /// Ends the conversation from the bubble.
  void end() {
    final route = _route;
    _route = null;
    if (route != null && route.isActive) _navigator?.removeRoute(route);
    _screen = null;
    _expanded = false;
    _talking = false;
    _speaking = false;
    notifyListeners();
  }

  void _setTalking(bool on) {
    if (_talking == on) return;
    _talking = on;
    // Ended while small: nothing left to show.
    if (!on && !_expanded) _screen = null;
    notifyListeners();
  }

  void _setSpeaking(bool on) {
    if (_speaking == on) return;
    _speaking = on;
    notifyListeners();
  }
}

/// The name of the transparent page that stands for an open conversation.
const linaCallRoute = '/lina-call';

class LinaCallScope extends InheritedNotifier<LinaCall> {
  const LinaCallScope({super.key, required LinaCall call, required super.child})
    : super(notifier: call);

  static LinaCall? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LinaCallScope>()?.notifier;
}

/// Opens a conversation: across screens where the app provides it (always),
/// as a page of its own otherwise (tests that show one screen).
void openConversation(
  BuildContext context, {
  required WorkerClient worker,
  bool interpreter = false,
  bool withFace = false,
}) {
  final call = LinaCallScope.maybeOf(context);
  if (call != null) {
    call.start(
      context,
      worker: worker,
      interpreter: interpreter,
      withFace: withFace,
    );
    return;
  }
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ConversationScreen(
        worker: worker,
        interpreter: interpreter,
        withFace: withFace,
      ),
    ),
  );
}

/// The app's pages with the conversation above them: open, it covers them;
/// small, a bubble above the tab bar.
class LinaCallLayer extends StatelessWidget {
  const LinaCallLayer({super.key, required this.call, required this.child});
  final LinaCall call;
  final Widget child;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: call,
    builder: (context, _) {
      final screen = call.screen;
      if (screen == null) return child;
      return Stack(
        children: [
          // Open, the pages below are hidden from screen readers too.
          ExcludeSemantics(excluding: call.expanded, child: child),
          Positioned.fill(
            child: Offstage(
              offstage: !call.expanded,
              child: TickerMode(
                enabled: call.expanded,
                // Its own overlay: text fields need one, and the app's is
                // inside the navigator below.
                child: Overlay(
                  key: ObjectKey(call.key),
                  initialEntries: [
                    OverlayEntry(builder: (_) => screen, maintainState: true),
                  ],
                ),
              ),
            ),
          ),
          if (!call.expanded)
            PositionedDirectional(
              end: 16,
              bottom: MediaQuery.viewPaddingOf(context).bottom + 96,
              child: _Bubble(call: call),
            ),
        ],
      );
    },
  );
}

/// Lina, small, while she keeps talking: her face (a gold ring while her
/// voice plays), a tap opens the conversation, End stops it.
class _Bubble extends StatelessWidget {
  const _Bubble({required this.call});
  final LinaCall call;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = guideNameOf(context);
    return Material(
      key: const Key('lina-bubble'),
      color: theme.colorScheme.surfaceContainerHigh,
      elevation: 6,
      shape: StadiumBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              button: true,
              label: l.convTalk(name),
              child: InkWell(
                key: const Key('lina-bubble-open'),
                customBorder: const CircleBorder(),
                onTap: call.expand,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: call.speaking ? TbColors.gold : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/guide/guide1/rest.jpg',
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.35),
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),
            // A label, not a tooltip: the bubble is above the app's pages,
            // outside their overlay.
            IconButton(
              key: const Key('lina-bubble-end'),
              // Red belongs to emergencies only: a quiet round button.
              style: IconButton.styleFrom(
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: theme.colorScheme.onSurface,
                minimumSize: const Size(48, 48),
              ),
              icon: Icon(Icons.call_end, semanticLabel: l.convEnd),
              onPressed: call.end,
            ),
          ],
        ),
      ),
    );
  }
}
