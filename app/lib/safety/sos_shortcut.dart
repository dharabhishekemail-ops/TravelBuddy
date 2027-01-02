/// The discreet SOS triggers (WSF-01): the app icon's "Quick help" shortcut
/// (press and hold the icon, on both platforms) and a long press on Help.
/// Neither platform lets an app listen to the side or volume buttons, so
/// these are the discreet triggers a store app can offer.
library;

import 'package:quick_actions/quick_actions.dart';

/// The home screen shortcut; tests leave it unset.
abstract class SosShortcut {
  /// Shows the shortcut titled [title]; [onOpen] runs when it is used, also
  /// when it started the app.
  Future<void> install(String title, void Function() onOpen);
}

SosShortcut? sosShortcut;

class PhoneSosShortcut implements SosShortcut {
  PhoneSosShortcut({this.actions = const QuickActions()});

  static const type = 'travelbuddy.sos';

  /// The phone's shortcuts; tests pass a stand-in.
  final QuickActions actions;
  bool _ready = false;
  void Function()? _onOpen;

  @override
  Future<void> install(String title, void Function() onOpen) async {
    _onOpen = onOpen;
    try {
      if (!_ready) {
        _ready = true;
        await actions.initialize((t) {
          if (t == type) _onOpen?.call();
        });
      }
      await actions.setShortcutItems([
        ShortcutItem(type: type, localizedTitle: title),
      ]);
    } on Object {
      // A phone without shortcuts: the long press on Help still works.
    }
  }
}
