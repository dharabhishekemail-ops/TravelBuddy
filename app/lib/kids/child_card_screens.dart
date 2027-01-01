import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart' show Bidi;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../theme/tb_field.dart';
import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import '../l10n/ui_locales.g.dart';
import '../registry/registry.dart';
import '../trips/trip_book.dart';
import '../widgets/run_safely.dart';
import '../widgets/tb_notice.dart';
import '../widgets/tb_page.dart';
import '../widgets/tb_rows.dart';
import 'child_card_book.dart';
import 'meeting_point_book.dart';
import 'meeting_point_screens.dart';
import '../theme/tb_theme.dart';
import '../core/action_registry.dart';

/// Picks a photo and returns its path, or null when the traveler cancels.
typedef PhotoPicker = Future<String?> Function(ImageSource source);

Future<String?> pickWithImagePicker(ImageSource source) async {
  final file = await ImagePicker().pickImage(
    source: source,
    maxWidth: 1200,
    imageQuality: 85,
  );
  return file?.path;
}

/// Shares a picture of the card; the share sheet also offers printing.
typedef CardSharer = Future<void> Function(String imagePath);

Future<void> shareWithSheet(String imagePath) async {
  await SharePlus.instance.share(ShareParams(files: [XFile(imagePath)]));
}

/// Deletes pictures of child cards left from sharing.  On Android the share
/// plugin copies a shared file into `<temporary files>/share_plus` and clears
/// that folder only at the next share (PRV-02).  A deleted card's pictures
/// ([cardId]) go at once; others only when older than [olderThan], so a
/// picture another app is still reading is left alone.
Future<void> clearSharedCopies(
  Future<Directory> Function() tempDir, {
  String? cardId,
  Duration olderThan = const Duration(minutes: 10),
}) async {
  try {
    final root = await tempDir();
    final cutoff = DateTime.now().subtract(olderThan);
    for (final dir in [root, Directory('${root.path}/share_plus')]) {
      if (!await dir.exists()) continue;
      await for (final f in dir.list()) {
        if (f is! File) continue;
        final name = f.uri.pathSegments.last;
        if (!name.startsWith('child-card-')) continue;
        final mine = cardId != null && name.startsWith('child-card-$cardId');
        if (mine || (await f.lastModified()).isBefore(cutoff)) {
          await f.delete();
        }
      }
    }
  } catch (_) {
    // Best effort: a copy that cannot be listed is removed by the next share.
  }
}

/// The app language that matches a BCP 47 tag from the registry, if any.
UiLocale? cardLocaleFor(String? tag) {
  if (tag == null || tag.isEmpty) return null;
  final norm = tag.replaceAll('_', '-');
  for (final l in kUiLocales) {
    if (l.locale.toLanguageTag() == norm) return l;
  }
  final language = norm.split('-').first;
  final script = norm.contains('-Hant') ? 'Hant' : null;
  for (final l in kUiLocales) {
    if (l.locale.languageCode == language && l.locale.scriptCode == script) {
      return l;
    }
  }
  return null;
}

/// The child cards (KID-01), from the Help tab.
class ChildCardListScreen extends StatelessWidget {
  const ChildCardListScreen({
    super.key,
    this.picker = pickWithImagePicker,
    this.sharer = shareWithSheet,
    this.tempDir = getTemporaryDirectory,
  });

  final PhotoPicker picker;
  final CardSharer sharer;
  final Future<Directory> Function() tempDir;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = ChildCardScope.of(context);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.childCardsTitle)),
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('child-add'),
        icon: Icons.add,
        label: l.childCardAdd,
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ChildCardEditorScreen(picker: picker),
          ),
        ),
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            if (book.recoveredFromCorruption || book.hasSetAside) ...[
              TbNotice(
                message: l.childCardRecovered,
                messageKey: const Key('child-recovered'),
                tone: TbNoticeTone.error,
                actionLabel: book.hasSetAside ? l.setAsideDelete : null,
                actionIcon: Icons.delete_outline,
                actionKey: const Key('child-discard-set-aside'),
                onAction: () => runSafely(
                  context,
                  () =>
                      ActionScope.of(context)
                          .perform('childCard.discardSetAside', const {}),
                ),
              ),
              const SizedBox(height: TbSpace.gap),
            ],
            // With no card yet, the page says what a card is, in one place.
            if (book.cards.isEmpty)
              TbEmptyState(
                key: const Key('child-empty'),
                icon: Icons.child_care_outlined,
                title: l.childCardEmpty,
                body: l.childCardsSubtitle,
              )
            else ...[
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, end: 4),
                child: Text(
                  l.childCardsSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbRowGroup(
                children: [
                  for (final c in book.cards)
                    InkWell(
                      key: Key('child-${c.id}'),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ChildCardView(
                            cardId: c.id,
                            picker: picker,
                            sharer: sharer,
                            tempDir: tempDir,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: TbSpace.card,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: _Photo(
                                path: book.photoFile(c.photo),
                                size: 52,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                c.name,
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                            Icon(
                              Directionality.of(context) == TextDirection.rtl
                                  ? Icons.chevron_left
                                  : Icons.chevron_right,
                              size: 20,
                              color: theme.colorScheme.outline,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: TbSpace.section),
            MeetingPointCard(picker: picker),
          ],
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.path, required this.size});
  final String? path;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = path;
    final scheme = Theme.of(context).colorScheme;
    final placeholder = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(size >= 100 ? 16 : 12),
      ),
      child: Icon(
        Icons.child_care_outlined,
        size: size * 0.5,
        color: scheme.onSurfaceVariant,
      ),
    );
    if (p == null) return placeholder;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.file(
        File(p),
        width: size,
        height: size,
        fit: BoxFit.cover,
        // A photo removed outside the app shows the placeholder.
        errorBuilder: (_, _, _) => placeholder,
      ),
    );
  }
}

/// The card as it is shown to a stranger: the local language first, then
/// English.
class ChildCardView extends StatefulWidget {
  const ChildCardView({
    super.key,
    required this.cardId,
    this.picker = pickWithImagePicker,
    this.sharer = shareWithSheet,
    this.tempDir = getTemporaryDirectory,
  });

  final String cardId;
  final PhotoPicker picker;
  final CardSharer sharer;

  /// Where the shared picture is written for a moment.
  final Future<Directory> Function() tempDir;

  @override
  State<ChildCardView> createState() => _ChildCardViewState();
}

class _ChildCardViewState extends State<ChildCardView> {
  final _face = GlobalKey();
  late final Future<Registry> _registry = Registry.load();
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    clearSharedCopies(widget.tempDir);
  }

  /// Renders the card to a picture in the app's temporary files, shares it,
  /// then deletes the picture.  A copy the share plugin keeps is removed by
  /// [clearSharedCopies] (PRV-02).
  Future<void> _share() async {
    if (_sharing) return;
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).childCardShareFailed;
    final book = ChildCardScope.of(context);
    setState(() => _sharing = true);
    File? file;
    try {
      // A card is never sent without its photo: wait for the photo folder,
      // and refuse if the photo still cannot be found.
      final photo = book.card(widget.cardId)?.photo;
      if (photo != null) {
        await book.photosReady();
        if (!mounted) return;
        final path = book.photoFile(photo);
        if (path == null || !await File(path).exists()) {
          throw StateError('photo missing');
        }
        if (!mounted) return;
        // Let the card draw the photo before it is captured; a photo that
        // cannot be read would be drawn as the placeholder.
        var unreadable = false;
        await precacheImage(
          FileImage(File(path)),
          context,
          onError: (_, _) => unreadable = true,
        );
        if (unreadable) throw StateError('photo unreadable');
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted) return;
      }
      final boundary =
          _face.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final dir = await widget.tempDir();
      file = File('${dir.path}/child-card-${widget.cardId}.png');
      await file.writeAsBytes(bytes!.buffer.asUint8List());
      await widget.sharer(file.path);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    } finally {
      try {
        if (file != null && await file.exists()) await file.delete();
      } catch (_) {}
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final card = ChildCardScope.of(context).card(widget.cardId);
    // Deleted (for example while its editor was being closed): an empty
    // page the person can leave.
    if (card == null) return Scaffold(appBar: AppBar());
    final trip = TripScope.of(context).active;
    return FutureBuilder<Registry>(
      future: _registry,
      builder: (context, snap) {
        // A trip saved without a local language uses its destination's first
        // language, as the trip editor does.
        final localTag =
            trip?.localLanguage ??
            (trip == null
                ? null
                : snap.data?.country(trip.destination)?.languages.firstOrNull);
        return _scaffold(
          context,
          l,
          card,
          trip != null,
          localTag,
          snap.data,
          loaded: snap.connectionState == ConnectionState.done,
        );
      },
    );
  }

  Widget _scaffold(
    BuildContext context,
    AppLocalizations l,
    ChildCard card,
    bool hasTrip,
    String? localTag,
    Registry? registry, {
    required bool loaded,
  }) {
    final local = cardLocaleFor(localTag);
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(card.name),
        actions: [
          IconButton(
            key: const Key('child-edit'),
            tooltip: l.childCardEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ChildCardEditorScreen(
                  cardId: card.id,
                  picker: widget.picker,
                  tempDir: widget.tempDir,
                ),
              ),
            ),
          ),
        ],
      ),
      body: PageColumn(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (!hasTrip)
              Text(l.childCardNoTrip, key: const Key('child-no-trip'))
            else if (local == null && localTag != null)
              Text(
                l.childCardNoLocal(
                  registry?.language(localTag)?.name ?? localTag,
                ),
                key: const Key('child-no-local'),
              )
            else if (localTag == null && loaded)
              Text(l.childCardNoLocalKnown, key: const Key('child-no-local')),
            const SizedBox(height: 8),
            RepaintBoundary(
              key: _face,
              child: ChildCardFace(card: card, local: local),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('child-share'),
              icon: const Icon(Icons.ios_share),
              label: Text(l.childCardShare),
              onPressed: _sharing ? null : _share,
            ),
          ],
        ),
      ),
    );
  }
}

/// The printable face of the card.  The local block uses the local
/// language's own wording and direction; English always follows.
class ChildCardFace extends StatelessWidget {
  const ChildCardFace({super.key, required this.card, required this.local});

  final ChildCard card;
  final UiLocale? local;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final english = lookupAppLocalizations(const Locale('en'));
    final loc = local;
    // The meeting point while it lasts (KID-02): whoever helps the child
    // knows where to bring them.
    final points = MeetingPointScope.maybeOf(context);
    final meeting = points?.current;
    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.error, width: 3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (card.photo != null)
              Center(
                child: _Photo(
                  path: ChildCardScope.maybeOf(context)?.photoFile(card.photo),
                  size: 160,
                ),
              ),
            if (loc != null && loc.locale.languageCode != 'en') ...[
              _Block(
                key: const Key('child-face-local'),
                card: card,
                l: lookupAppLocalizations(loc.locale),
                rtl: Bidi.isRtlLanguage(loc.locale.languageCode),
                meeting: meeting,
              ),
              const Divider(height: 24),
            ],
            _Block(
              key: const Key('child-face-en'),
              card: card,
              l: english,
              rtl: false,
              meeting: meeting,
            ),
            if (meeting != null) ...[
              if (meeting.note.trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    meeting.note.trim(),
                    key: const Key('child-face-meeting-note'),
                  ),
                ),
              if (meeting.photo != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Center(
                    child: _Photo(
                      path: points!.photoFile(meeting.photo),
                      size: 120,
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({
    super.key,
    required this.card,
    required this.l,
    required this.rtl,
    this.meeting,
  });

  final ChildCard card;
  final AppLocalizations l;
  final bool rtl;
  final MeetingPoint? meeting;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Directionality(
      textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text(l.childCardLost, style: t.headlineSmall),
          const SizedBox(height: 8),
          Text(l.childCardName(card.name), style: t.titleLarge),
          if (card.age != null) Text(l.childCardAge('${card.age}')),
          if (card.notes.trim().isNotEmpty)
            Text(l.childCardNotes(card.notes.trim())),
          Text(
            l.childCardCall(card.parentPhone),
            style: weighted(t.titleMedium, FontWeight.bold),
          ),
          if (card.stay.trim().isNotEmpty)
            Text(l.childCardStay(card.stay.trim())),
          if (meeting case final m?)
            Text(
              l.childCardMeetingPoint(m.place.trim()),
              style: weighted(t.titleMedium, FontWeight.bold),
            ),
        ],
      ),
    );
  }
}

/// Creates or edits a child card.
class ChildCardEditorScreen extends StatefulWidget {
  const ChildCardEditorScreen({
    super.key,
    this.cardId,
    this.picker = pickWithImagePicker,
    this.tempDir = getTemporaryDirectory,
  });

  final String? cardId;
  final PhotoPicker picker;
  final Future<Directory> Function() tempDir;

  @override
  State<ChildCardEditorScreen> createState() => _ChildCardEditorScreenState();
}

class _ChildCardEditorScreenState extends State<ChildCardEditorScreen> {
  final _name = TextEditingController();
  final _age = TextEditingController();
  final _notes = TextEditingController();
  final _phone = TextEditingController();
  final _stay = TextEditingController();
  late String _id;
  String? _photo;

  /// Photos picked in this editor that no saved card may use yet.
  final Set<String> _picked = {};
  String? _error;

  /// A save or delete is being stored: back waits for it.
  bool _storing = false;

  /// A photo is being picked or copied in: the photo buttons wait.
  bool _picking = false;

  /// A picked photo is being copied in: Save and Delete wait.
  bool _copying = false;

  /// Completes when the photo being copied in is settled.
  Future<void>? _copied;

  /// A confirmed delete waits for that photo: back waits with it.
  bool _deleteWaiting = false;

  /// A save is running: it settles the picked photos itself when it ends.
  bool _saving = false;
  bool _saved = false;
  bool _loaded = false;

  /// Kept from set-up: dispose may not look up the widget tree.
  ChildCardBook? _book;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final book = _book = ChildCardScope.of(context);
    final existing = widget.cardId == null ? null : book.card(widget.cardId!);
    _id = existing?.id ?? book.newId();
    if (existing != null) {
      _name.text = existing.name;
      _age.text = existing.age?.toString() ?? '';
      _notes.text = existing.notes;
      _phone.text = existing.parentPhone;
      _stay.text = existing.stay;
      _photo = existing.photo;
    }
  }

  @override
  void dispose() {
    // Photos picked but not saved are deleted, so nothing is left behind.
    // A save still running settles its own photos when it ends.
    if (!_saved && !_saving) {
      for (final p in _picked) {
        _book?.discardPhoto(p);
      }
    }
    for (final c in [_name, _age, _notes, _phone, _stay]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    final book = ChildCardScope.of(context);
    final failed = AppLocalizations.of(context).saveFailed;
    // One picker at a time: a double tap would make the second one fail.
    if (_picking) return;
    setState(() => _picking = true);
    try {
      final path = await widget.picker(source);
      // Closed, or the card is being stored meanwhile: too late for a photo.
      if (path == null || !mounted || _storing || _saved) return;
      // Save and Delete wait for the copy, so a card is never saved with
      // the photo before it.
      setState(() => _copying = true);
      final copied = Completer<void>();
      _copied = copied.future;
      final String kept;
      try {
        kept = await book.keepPhoto(path, _id);
      } finally {
        // Settled (below) before a delete waiting for it goes on.
        scheduleMicrotask(copied.complete);
        _copied = null;
      }
      if (!mounted || _storing || _saved) {
        // Closed, or stored without it, while the photo was being copied:
        // nothing will save it.
        unawaited(book.discardPhoto(kept));
        return;
      }
      _picked.add(kept);
      if (mounted) setState(() => _photo = kept);
    } catch (_) {
      // The picker or the copy failed (for example a photo not downloaded).
      if (mounted) setState(() => _error = failed);
    } finally {
      if (mounted) {
        setState(() {
          _picking = false;
          _copying = false;
        });
      }
    }
  }

  Future<void> _save() async {
    if (_storing || _copying) return;
    final l = AppLocalizations.of(context);
    final book = ChildCardScope.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final ageText = _age.text.trim();
    final age = ageText.isEmpty ? null : int.tryParse(ageText);
    String? error;
    if (_name.text.trim().isEmpty) {
      error = l.childCardNeedName;
    } else if (_phone.text.trim().isEmpty) {
      error = l.childCardNeedPhone;
    } else if (ageText.isNotEmpty && (age == null || age < 0 || age > 17)) {
      error = l.childCardAgeInvalid;
    }
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    setState(() {
      _storing = true;
      _error = null;
    });
    _saving = true;
    try {
      await actions.perform('childCard.save', {
        'cardId': _id,
        'name': _name.text.trim(),
        'age': age,
        'notes': _notes.text.trim(),
        'parentPhone': _phone.text.trim(),
        'stay': _stay.text.trim(),
        'photo': _photo,
      });
    } catch (_) {
      _saving = false;
      if (mounted) {
        setState(() {
          _storing = false;
          _error = l.saveFailed;
        });
      } else {
        // Closed while saving, and nothing was saved.
        for (final p in _picked) {
          unawaited(book.discardPhoto(p));
        }
      }
      return;
    }
    _saved = true;
    _saving = false;
    // Photos picked here but replaced before saving are not needed.
    for (final p in _picked) {
      if (p != _photo) unawaited(book.discardPhoto(p));
    }
    // Already closed by the person: popping now would close another page.
    if (mounted) navigator.pop();
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final book = ChildCardScope.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final card = book.card(_id);
    if (card == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.childCardDeleteConfirm(card.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('child-confirm-delete'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.actionDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted || _storing) return;
    // A photo being copied in meanwhile is settled first; back waits too,
    // so a confirmed delete is not dropped.
    final copied = _copied;
    if (copied != null) {
      setState(() => _deleteWaiting = true);
      var settled = true;
      await copied.timeout(
        const Duration(seconds: 10),
        onTimeout: () => settled = false,
      );
      if (!mounted) return;
      setState(() => _deleteWaiting = false);
      if (!settled) {
        setState(() => _error = l.childCardDeleteWaiting);
        return;
      }
      if (_storing) return;
    }
    setState(() => _storing = true);
    try {
      await actions.perform('childCard.delete', {'cardId': _id});
    } catch (_) {
      if (mounted) {
        setState(() {
          _storing = false;
          _error = l.saveFailed;
        });
      }
      return;
    }
    unawaited(clearSharedCopies(widget.tempDir, cardId: _id));
    // Already closed: popping now would close other pages.
    if (!mounted) return;
    // The card view below shows nothing for a deleted card; close both.
    navigator
      ..pop()
      ..pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = ChildCardScope.of(context);
    final exists = book.card(_id) != null;
    InputDecoration field(String? label) =>
        InputDecoration(labelText: label, border: const OutlineInputBorder());
    // Not closed by back while a save or delete is being stored (one quick
    // write: no photo work is waited for then): the person sees how it
    // ended, and cannot open the card again meanwhile.
    return PopScope(
      canPop: !_storing && !_deleteWaiting,
      child: Scaffold(
        appBar: AppBar(
          title: PageTitle(l.childCardEditTitle),
          actions: [
            if (exists)
              IconButton(
                key: const Key('child-delete'),
                tooltip: l.actionDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: _storing || _copying ? null : _delete,
              ),
          ],
        ),
        body: PageColumn(
          child: SingleChildScrollView(
            // Built in full: an error line can always bring itself into view.
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Storing, or copying a photo in (Save and Delete wait for it):
                // say so.
                if (_storing || _deleteWaiting || _copying)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: LinearProgressIndicator(key: Key('child-working')),
                  ),
                Text(l.childCardPrivacy, key: const Key('child-privacy')),
                const SizedBox(height: 12),
                Center(child: _Photo(path: book.photoFile(_photo), size: 120)),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    TextButton.icon(
                      key: const Key('child-photo-take'),
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: Text(l.childCardPhotoTake),
                      onPressed: _storing || _picking
                          ? null
                          : () => _pick(ImageSource.camera),
                    ),
                    TextButton.icon(
                      key: const Key('child-photo-choose'),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(l.childCardPhotoChoose),
                      onPressed: _storing || _picking
                          ? null
                          : () => _pick(ImageSource.gallery),
                    ),
                    if (_photo != null)
                      TextButton.icon(
                        key: const Key('child-photo-remove'),
                        icon: const Icon(Icons.hide_image_outlined),
                        label: Text(l.childCardPhotoRemove),
                        onPressed: _storing || _picking
                            ? null
                            : () => setState(() => _photo = null),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TbLabelled(
                  label: l.childCardFieldName,
                  base: field(null),
                  field: (d) => TextField(
                    key: const Key('child-name'),
                    controller: _name,
                    decoration: d,
                  ),
                ),
                const SizedBox(height: 12),
                TbLabelled(
                  label: l.childCardFieldAge,
                  base: field(null),
                  field: (d) => TextField(
                    key: const Key('child-age'),
                    controller: _age,
                    keyboardType: TextInputType.number,
                    decoration: d,
                  ),
                ),
                const SizedBox(height: 12),
                TbLabelled(
                  label: l.childCardFieldNotes,
                  base: field(null),
                  field: (d) => TextField(
                    key: const Key('child-notes'),
                    controller: _notes,
                    maxLines: 3,
                    decoration: d,
                  ),
                ),
                const SizedBox(height: 12),
                TbLabelled(
                  label: l.childCardFieldPhone,
                  base: field(null),
                  field: (d) => TextField(
                    key: const Key('child-phone'),
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    decoration: d,
                  ),
                ),
                const SizedBox(height: 12),
                TbLabelled(
                  label: l.childCardFieldStay,
                  base: field(null),
                  field: (d) => TextField(
                    key: const Key('child-stay'),
                    controller: _stay,
                    decoration: d,
                  ),
                ),
                if (_error != null)
                  TbFormError(_error!, textKey: const Key('child-error')),
                const SizedBox(height: 24),
                FilledButton(
                  key: const Key('child-save'),
                  onPressed: _storing || _copying ? null : _save,
                  child: Text(l.actionSave),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
