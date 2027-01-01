import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../core/action_registry.dart';
import '../core/stored_changes.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_theme.dart';
import '../widgets/run_safely.dart';
import 'guide_face.dart';
import 'guide_name.dart';
import 'guide_profile.dart';
import 'visemes.dart';

/// "Lina and you" (HUM-04): her name, what she calls the traveler, her tone
/// and what she remembers, all kept on this phone and all changeable at
/// once.  Every change runs through the app's actions (HUM-03), so Lina can
/// later do the same when asked.
class GuideProfileScreen extends StatelessWidget {
  const GuideProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final profile = GuideProfileScope.maybeOf(context)!;
    final actions = ActionScope.of(context);
    final name = guideNameOf(context);
    final own = guideName(Localizations.localeOf(context));
    final full = profile.memories.length >= GuideProfile.maxMemories;

    return Scaffold(
      appBar: AppBar(title: PageTitle(l.linaAndYou(name))),
      body: PageColumn(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            Row(
              children: [
                ClipOval(
                  child: SizedBox.square(
                    dimension: 64,
                    child: const PhotoAppearance().build(
                      context,
                      Viseme.rest,
                      false,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        key: const Key('lina-profile-name'),
                        style: weighted(
                          theme.textTheme.titleLarge,
                          FontWeight.w700,
                        ),
                      ),
                      Text(
                        l.guideNotPerson,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (profile.recoveredFromCorruption || profile.hasSetAside) ...[
              const SizedBox(height: 16),
              Card(
                color: theme.colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.guideRecovered(name),
                        key: const Key('lina-recovered'),
                      ),
                      // Also before anything was set aside: the unreadable data
                      // is still stored and must be erasable at once (PRV-02).
                      TextButton(
                        key: const Key('lina-discard-set-aside'),
                        onPressed: () => runSafely(
                          context,
                          () => actions.perform(
                            'guide.discardSetAside',
                            const {},
                          ),
                        ),
                        child: Text(l.setAsideDelete),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            ListTile(
              key: const Key('lina-name'),
              contentPadding: EdgeInsets.zero,
              title: Text(l.guideNameLabel),
              subtitle: Text(name),
              trailing: const Icon(Icons.edit_outlined),
              onTap: () async {
                final picked = await askText(
                  context,
                  title: l.guideNameLabel,
                  initial: profile.name ?? '',
                  help: l.guideNameHint(own),
                  maxLength: GuideProfile.maxName,
                );
                if (picked == null || !context.mounted) return;
                await runSafely(
                  context,
                  () => actions.perform('guide.setName', {'name': picked}),
                );
              },
            ),
            ListTile(
              key: const Key('lina-call-me'),
              contentPadding: EdgeInsets.zero,
              title: Text(l.callMeLabel),
              subtitle: Text(profile.callMe ?? l.callMeNotSet),
              trailing: const Icon(Icons.edit_outlined),
              onTap: () async {
                final picked = await askText(
                  context,
                  title: l.callMeLabel,
                  initial: profile.callMe ?? '',
                  help: l.callMeHint,
                  maxLength: GuideProfile.maxName,
                );
                if (picked == null || !context.mounted) return;
                await runSafely(
                  context,
                  () => actions.perform('guide.setCallMe', {'name': picked}),
                );
              },
            ),
            const SizedBox(height: 12),
            Text(l.toneLabel, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            // One row while every word fits whole; chips that wrap when
            // they would not (long languages, large text, narrow phones).
            LayoutBuilder(
              builder: (context, box) {
                final tones = {
                  GuideTone.friendly: l.toneFriendly,
                  GuideTone.professional: l.toneProfessional,
                  GuideTone.playful: l.tonePlayful,
                };
                void choose(GuideTone t) => runSafely(
                  context,
                  () => actions.perform('guide.setTone', {'tone': t.name}),
                );
                final style = theme.textTheme.labelLarge;
                final scaler = MediaQuery.textScalerOf(context);
                var widest = 0.0;
                for (final label in tones.values) {
                  final painter = TextPainter(
                    text: TextSpan(text: label, style: style),
                    textDirection: Directionality.of(context),
                    textScaler: scaler,
                    maxLines: 1,
                  )..layout();
                  widest = widest < painter.width ? painter.width : widest;
                  painter.dispose();
                }
                // Each segment: its label, a check mark and padding.
                final fits = tones.length * (widest + 64) <= box.maxWidth;
                if (fits) {
                  return SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<GuideTone>(
                      key: const Key('lina-tone'),
                      segments: [
                        for (final e in tones.entries)
                          ButtonSegment(value: e.key, label: Text(e.value)),
                      ],
                      selected: {profile.tone},
                      onSelectionChanged: (s) => choose(s.single),
                    ),
                  );
                }
                return Wrap(
                  key: const Key('lina-tone'),
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final e in tones.entries)
                      ChoiceChip(
                        key: Key('lina-tone-${e.key.name}'),
                        label: Text(e.value),
                        selected: profile.tone == e.key,
                        onSelected: (_) => choose(e.key),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 6),
            Text(
              l.toneNote(name),
              key: const Key('lina-tone-note'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const Divider(height: 40),
            Text(l.memoriesTitle(name), style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              l.memoriesPrivacy(name),
              key: const Key('memories-privacy'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            if (profile.memories.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(l.memoriesEmpty, key: const Key('memories-empty')),
              ),
            for (final m in profile.memories)
              ListTile(
                key: Key('memory-${m.id}'),
                contentPadding: EdgeInsets.zero,
                title: Text(m.text),
                trailing: IconButton(
                  key: Key('memory-forget-${m.id}'),
                  tooltip: l.memoryForget,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _forget(context, actions, m.id),
                ),
              ),
            if (full)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.memoriesFull(name),
                  key: const Key('memories-full'),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilledButton.tonalIcon(
                key: const Key('memory-add'),
                icon: const Icon(Icons.add),
                label: Text(l.memoryAdd),
                onPressed: full ? null : () => _add(context, actions),
              ),
            ),
            if (profile.memories.isNotEmpty) ...[
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  key: const Key('memories-forget-all'),
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.error,
                  ),
                  onPressed: () => _forgetAll(context, actions, name),
                  child: Text(l.memoriesForgetAll),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _add(BuildContext context, ActionRegistry actions) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final name = guideNameOf(context);
    final text = await askText(
      context,
      title: l.memoryAdd,
      initial: '',
      hint: l.memoryAddHint,
      maxLength: GuideProfile.maxMemory,
      lines: 3,
    );
    if (text == null || text.trim().isEmpty) return;
    try {
      await actions.perform('guide.remember', {'text': text});
    } on MemoryFull {
      messenger.showSnackBar(SnackBar(content: Text(l.memoriesFull(name))));
    } on StorageRefused {
      messenger.showSnackBar(SnackBar(content: Text(l.saveFailed)));
    }
  }

  Future<void> _forget(
    BuildContext context,
    ActionRegistry actions,
    String id,
  ) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await actions.perform('guide.forget', {'memoryId': id});
    } on StorageRefused {
      messenger.showSnackBar(SnackBar(content: Text(l.saveFailed)));
      return;
    } on ArgumentError {
      return; // Already forgotten.
    }
    final record = actions.recent.firstOrNull;
    if (record == null || record.name != 'guide.forget') return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.memoryForgotten),
        action: SnackBarAction(
          key: const Key('memory-undo'),
          label: l.actionUndo,
          onPressed: () async {
            if (!record.canUndo) {
              messenger.showSnackBar(
                SnackBar(content: Text(l.undoChangedSince)),
              );
              return;
            }
            final back = await actions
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

  Future<void> _forgetAll(
    BuildContext context,
    ActionRegistry actions,
    String name,
  ) async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.memoriesForgetAllConfirm(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('memories-forget-all-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.memoriesForgetAll),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await runSafely(
      context,
      () => actions.perform('guide.forgetAll', const {}),
    );
  }
}

/// Asks for one line (or a few) of text; null when cancelled.
Future<String?> askText(
  BuildContext context, {
  required String title,
  required String initial,
  String? hint,
  String? help,
  required int maxLength,
  int lines = 1,
}) => showDialog<String>(
  context: context,
  builder: (_) => _TextDialog(
    title: title,
    initial: initial,
    hint: hint,
    help: help,
    maxLength: maxLength,
    lines: lines,
  ),
);

class _TextDialog extends StatefulWidget {
  const _TextDialog({
    required this.title,
    required this.initial,
    required this.hint,
    required this.help,
    required this.maxLength,
    required this.lines,
  });

  final String title;
  final String initial;
  final String? hint;
  final String? help;
  final int maxLength;
  final int lines;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        key: const Key('text-input'),
        controller: _text,
        autofocus: true,
        maxLength: widget.maxLength,
        minLines: 1,
        maxLines: widget.lines,
        decoration: InputDecoration(
          hintText: widget.hint,
          helperText: widget.help,
          helperMaxLines: 3,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.actionCancel),
        ),
        FilledButton(
          key: const Key('text-save'),
          onPressed: () => Navigator.of(context).pop(_text.text),
          child: Text(l.actionSave),
        ),
      ],
    );
  }
}
