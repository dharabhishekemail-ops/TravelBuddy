/// Opening the phone's dialer for an emergency number (SAF-01), the same way
/// from every screen.  The app opens the dialer; the traveller presses call.
library;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

/// Whether the phone dials [dial] from a link.  Apple's Phone app does not
/// dial a tel: link that contains * or # (Apple's documentation of the tel
/// scheme), so on an iPhone such a number is dialled from the keypad.
bool dialsFromApp(String dial, TargetPlatform platform) =>
    platform != TargetPlatform.iOS || !dial.contains(RegExp('[#*]'));

/// Opens the dialer with [dial] through [open].  Where the phone cannot (a
/// tablet, an iPhone and a # number), the number is said, and copied for the
/// keypad, instead of a tap that does nothing.
Future<void> dialNumber(
  BuildContext context,
  String dial,
  String shown,
  Future<bool> Function(Uri uri) open,
) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final l = AppLocalizations.of(context);
  void say(String text) => messenger?.showSnackBar(
    SnackBar(content: Text(text), duration: const Duration(seconds: 10)),
  );
  if (!dialsFromApp(dial, Theme.of(context).platform)) {
    try {
      await Clipboard.setData(ClipboardData(text: dial));
    } catch (_) {
      // Not copied: the message still gives the number.
    }
    say(l.helpDialKeypad(shown));
    return;
  }
  bool opened;
  try {
    opened = await open(Uri(scheme: 'tel', path: dial));
  } catch (_) {
    opened = false;
  }
  if (!opened) say(l.helpCannotCall(shown));
}
