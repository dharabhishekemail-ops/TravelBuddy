import 'package:material_ui/material_ui.dart';

import '../guide/guide_name.dart';
import '../l10n/app_localizations.dart';
import 'action_registry.dart';
import 'actions.dart';

/// One tap undoes what Lina just changed (HUM-03: her changes come with
/// Undo).  The actions could always be undone, but only Lina's memory page
/// offered it: after she saved a budget, an expense or a ticket, nothing on
/// screen let the traveller take it back (BDD workflow, 30-Dec-2026).  This
/// shows a short bar, "Lina made this change", with Undo, after each change
/// of hers that can be undone.
class LinaUndo extends StatefulWidget {
  const LinaUndo({super.key, required this.child});
  final Widget child;

  @override
  State<LinaUndo> createState() => _LinaUndoState();
}

class _LinaUndoState extends State<LinaUndo> {
  ActionRegistry? _registry;
  ActionRecord? _seen;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final registry = ActionScope.of(context);
    if (!identical(registry, _registry)) {
      _registry?.removeListener(_changed);
      _registry = registry..addListener(_changed);
      _seen = registry.recent.firstOrNull;
    }
  }

  @override
  void dispose() {
    _registry?.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    final record = _registry?.recent.firstOrNull;
    if (record == null || identical(record, _seen)) return;
    _seen = record;
    if (record.origin != ActionOrigin.model ||
        record.undone ||
        record.result.undo == null ||
        !record.canUndo) {
      return;
    }
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    final l = AppLocalizations.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          key: const Key('lina-undo-bar'),
          content: Text(l.linaDidChange(guideNameOf(context))),
          duration: const Duration(seconds: 8),
          action: SnackBarAction(
            key: const Key('lina-undo'),
            label: l.actionUndo,
            onPressed: () async {
              if (!record.canUndo) {
                messenger.showSnackBar(
                  SnackBar(content: Text(l.undoChangedSince)),
                );
                return;
              }
              final back = await _registry!
                  .undo(record)
                  .catchError((Object _) => false);
              if (!back) {
                messenger.showSnackBar(SnackBar(content: Text(l.saveFailed)));
              }
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
