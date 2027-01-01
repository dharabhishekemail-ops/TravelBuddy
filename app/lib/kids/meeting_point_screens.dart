/// Meeting points (KID-02): set at a busy place, shown on every child card
/// until they end.
library;

import 'dart:async';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tb_dropdown.dart';
import '../theme/tb_field.dart';
import '../core/action_registry.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../widgets/run_safely.dart';
import 'child_card_screens.dart' show PhotoPicker, pickWithImagePicker;
import 'meeting_point_book.dart';

/// "18:00" or "6:00 PM", today or tomorrow, in the phone's time.
String meetingTime(BuildContext context, DateTime until) {
  final ml = MaterialLocalizations.of(context);
  final local = until.toLocal();
  final time = ml.formatTimeOfDay(
    TimeOfDay.fromDateTime(local),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );
  final now = DateTime.now();
  final sameDay =
      local.year == now.year &&
      local.month == now.month &&
      local.day == now.day;
  return sameDay ? time : '${ml.formatMediumDate(local)}, $time';
}

class _Photo extends StatelessWidget {
  const _Photo({required this.path, required this.size});
  final String? path;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final placeholder = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: c.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        Icons.place_outlined,
        size: size * 0.5,
        color: c.onSurfaceVariant,
      ),
    );
    final p = path;
    if (p == null) return placeholder;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.file(
        File(p),
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder,
      ),
    );
  }
}

/// The meeting point's card on the child cards page.
class MeetingPointCard extends StatelessWidget {
  const MeetingPointCard({super.key, this.picker = pickWithImagePicker});
  final PhotoPicker picker;

  @override
  Widget build(BuildContext context) {
    final book = MeetingPointScope.maybeOf(context);
    if (book == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final p = book.current;
    void edit() => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MeetingPointEditorScreen(picker: picker),
      ),
    );
    // A card of the page's own system (the same surface and corners as
    // the row groups), edge to edge with everything else on the page.
    return Material(
      key: const Key('meet-card'),
      color: theme.colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.place_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(l.meetTitle, style: theme.textTheme.titleMedium),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (p == null) ...[
              Text(l.meetHint),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                key: const Key('meet-set'),
                icon: const Icon(Icons.add_location_alt_outlined),
                label: Text(l.meetSet),
                onPressed: edit,
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Photo(path: book.photoFile(p.photo), size: 64),
                  const SizedBox(width: TbSpace.gap),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.place,
                          key: const Key('meet-place-text'),
                          style: theme.textTheme.titleMedium,
                        ),
                        if (p.note.isNotEmpty) Text(p.note),
                        Text(
                          l.meetActive(meetingTime(context, p.until)),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: [
                  TextButton(
                    key: const Key('meet-change'),
                    onPressed: edit,
                    child: Text(l.meetChange),
                  ),
                  TextButton(
                    key: const Key('meet-remove'),
                    onPressed: () => runSafely(
                      context,
                      () =>
                          ActionScope.of(context)
                              .perform('meetingPoint.clear', const {}),
                    ),
                    child: Text(l.meetRemove),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// How long a meeting point lasts.
enum MeetingDuration { twoHours, fourHours, today, tomorrow }

/// When a meeting point set at [now] (local time) with [d] ends.
DateTime meetingEnd(DateTime now, MeetingDuration d) => switch (d) {
  MeetingDuration.twoHours => now.add(const Duration(hours: 2)),
  MeetingDuration.fourHours => now.add(const Duration(hours: 4)),
  MeetingDuration.today => DateTime(now.year, now.month, now.day, 23, 59),
  MeetingDuration.tomorrow => DateTime(
    now.year,
    now.month,
    now.day + 1,
    23,
    59,
  ),
};

/// The choices that make sense at [now]: "end of today" only while at least
/// two hours of the day are left (set at 23:59 it would end at once, and a
/// meeting point is not kept for minutes).
List<MeetingDuration> meetingChoices(DateTime now) => [
  for (final d in MeetingDuration.values)
    if (d != MeetingDuration.today ||
        meetingEnd(now, d).difference(now) >= const Duration(hours: 2))
      d,
];

/// When a meeting point saved at [now] with [d] ends: as [meetingEnd], but a
/// day that ran out while the page was open gives two hours, never minutes.
DateTime meetingSaveEnd(DateTime now, MeetingDuration d) =>
    meetingChoices(now).contains(d)
    ? meetingEnd(now, d)
    : meetingEnd(now, MeetingDuration.twoHours);

/// The first choice at [now]: the end of today, or two hours late at night.
MeetingDuration meetingDefault(DateTime now) =>
    meetingChoices(now).contains(MeetingDuration.today)
    ? MeetingDuration.today
    : MeetingDuration.twoHours;

class MeetingPointEditorScreen extends StatefulWidget {
  const MeetingPointEditorScreen({
    super.key,
    this.picker = pickWithImagePicker,
  });
  final PhotoPicker picker;

  @override
  State<MeetingPointEditorScreen> createState() =>
      _MeetingPointEditorScreenState();
}

class _MeetingPointEditorScreenState extends State<MeetingPointEditorScreen> {
  final _place = TextEditingController();
  final _note = TextEditingController();
  late final String _id;
  // Fixed when the page opens, so the list does not change under a finger.
  final List<MeetingDuration> _choices = meetingChoices(DateTime.now());
  MeetingDuration _duration = meetingDefault(DateTime.now());
  String? _photo;
  String? _error;
  bool _busy = false;
  bool _saved = false;
  MeetingPointBook? _book;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_book != null) return;
    final book = _book = MeetingPointScope.maybeOf(context)!;
    final current = book.current;
    _id = book.newId();
    if (current != null) {
      _place.text = current.place;
      _note.text = current.note;
    }
  }

  @override
  void dispose() {
    final p = _photo;
    if (!_saved && p != null) _book?.discardPhoto(p);
    _place.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    if (_busy) return;
    final book = _book!;
    final failed = AppLocalizations.of(context).saveFailed;
    setState(() => _busy = true);
    try {
      final path = await widget.picker(source);
      if (path == null || !mounted) return;
      final kept = await book.keepPhoto(path, _id);
      if (!mounted) {
        unawaited(book.discardPhoto(kept));
        return;
      }
      final old = _photo;
      setState(() => _photo = kept);
      if (old != null) unawaited(book.discardPhoto(old));
    } on Object {
      if (mounted) setState(() => _error = failed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _save() async {
    if (_busy) return;
    final l = AppLocalizations.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    if (_place.text.trim().isEmpty) {
      setState(() => _error = l.meetNeedPlace);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await actions.perform('meetingPoint.set', {
        'pointId': _id,
        'place': _place.text,
        'note': _note.text,
        'until': meetingSaveEnd(
          DateTime.now(),
          _duration,
        ).toUtc().toIso8601String(),
        'photo': _photo,
      });
    } on Object {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = l.saveFailed;
        });
      }
      return;
    }
    _saved = true;
    if (mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    InputDecoration field(String? label, [String? hint]) => InputDecoration(
      labelText: label,
      hintText: hint,
      border: const OutlineInputBorder(),
    );
    String label(MeetingDuration d) => switch (d) {
      MeetingDuration.twoHours => l.meetUntil2h,
      MeetingDuration.fourHours => l.meetUntil4h,
      MeetingDuration.today => l.meetUntilToday,
      MeetingDuration.tomorrow => l.meetUntilTomorrow,
    };
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.meetTitle)),
      body: PageColumn(
        child: SingleChildScrollView(
          // Built in full: an error line can always bring itself into view.
          padding: kPagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.meetHint, style: theme.textTheme.bodyLarge),
              const SizedBox(height: TbSpace.card),
              Center(child: _Photo(path: _book!.photoFile(_photo), size: 140)),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  TextButton.icon(
                    key: const Key('meet-photo-take'),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l.childCardPhotoTake),
                    onPressed: _busy ? null : () => _pick(ImageSource.camera),
                  ),
                  TextButton.icon(
                    key: const Key('meet-photo-choose'),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(l.childCardPhotoChoose),
                    onPressed: _busy ? null : () => _pick(ImageSource.gallery),
                  ),
                ],
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.meetPlace,
                base: field(null, l.meetPlaceHint),
                field: (d) => TextField(
                  key: const Key('meet-place'),
                  controller: _place,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.meetNote,
                base: field(null),
                field: (d) => TextField(
                  key: const Key('meet-note'),
                  controller: _note,
                  minLines: 1,
                  maxLines: 3,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.meetUntil,
                base: field(null),
                dropdown: true,
                field: (d) => DropdownButtonFormField<MeetingDuration>(
                  key: const Key('meet-until'),
                  initialValue: _duration,
                  isExpanded: true,
                  isDense: false,
                  itemHeight: null,
                  decoration: tbDropDecoration(context, d),
                  items: [
                    for (final d in _choices)
                      DropdownMenuItem(value: d, child: TbChoice(label(d))),
                  ],
                  onChanged: (d) => setState(() => _duration = d ?? _duration),
                ),
              ),
              if (_error != null)
                TbFormError(_error!, textKey: const Key('meet-error')),
              const SizedBox(height: TbSpace.section),
              FilledButton(
                key: const Key('meet-save'),
                onPressed: _busy ? null : _save,
                child: Text(l.actionSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
