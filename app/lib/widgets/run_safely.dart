import 'package:material_ui/material_ui.dart';

import '../core/stored_changes.dart';
import '../l10n/app_localizations.dart';

/// Runs a change from a button.  If the phone cannot store it, the book has
/// already put the previous state back; this tells the traveler so.  Any
/// other error is a defect and is not dressed up as a storage problem.
Future<void> runSafely(
  BuildContext context,
  Future<Object?> Function() change,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final failed = AppLocalizations.of(context).saveFailed;
  try {
    await change();
  } on StorageRefused {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
}
