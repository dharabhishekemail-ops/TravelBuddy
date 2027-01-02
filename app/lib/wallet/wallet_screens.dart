import 'dart:async';

import '../core/done_typing.dart';

import 'dart:math' as math;
import 'dart:io';

import 'package:flutter/services.dart' show PlatformException;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tb_dropdown.dart';
import '../theme/tb_field.dart';
import '../core/action_registry.dart';
import '../kids/child_card_screens.dart' show PhotoPicker, pickWithImagePicker;
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart';
import '../guide/guide_name.dart';
import '../screens/privacy_screen.dart' show openPhoneSettings;
import '../trips/models.dart';
import '../widgets/run_safely.dart';
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import 'booking_cancel.dart';
import 'wallet_book.dart';

/// Today's date on the phone; tests set it.
CalendarDate Function() walletToday = () =>
    CalendarDate.fromDateTime(DateTime.now());

String _kindLabel(AppLocalizations l, WalletKind k) => switch (k) {
  WalletKind.ticket => l.walletKindTicket,
  WalletKind.pass => l.walletKindPass,
  WalletKind.booking => l.walletKindBooking,
  WalletKind.document => l.walletKindDocument,
};

IconData _kindIcon(WalletKind k) => switch (k) {
  WalletKind.ticket => Icons.confirmation_number_outlined,
  WalletKind.pass => Icons.card_membership_outlined,
  WalletKind.booking => Icons.hotel_outlined,
  WalletKind.document => Icons.description_outlined,
};

String _date(BuildContext context, CalendarDate d) =>
    MaterialLocalizations.of(context).formatMediumDate(d.toUtcDateTime());

/// The item's dates as one line, or null without dates.
String? _dates(BuildContext context, WalletItem i) {
  final from = i.validFrom;
  final until = i.validUntil;
  final l = AppLocalizations.of(context);
  if (from == null && until == null) return null;
  if (from == null) return l.walletDatesUntil(_date(context, until!));
  if (until == null) return l.walletDatesFrom(_date(context, from));
  if (from == until) return _date(context, from);
  return l.tripDatesRange(_date(context, from), _date(context, until));
}

/// The status as a small coloured label (WAL-03, WAL-06).
class _StatusChip extends StatelessWidget {
  const _StatusChip(this.status);
  final WalletStatus status;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = Theme.of(context).colorScheme;
    final (label, bg, fg) = switch (status) {
      WalletStatus.valid => (
        l.walletStatusValid,
        c.primaryContainer,
        c.onPrimaryContainer,
      ),
      WalletStatus.upcoming => (
        l.walletStatusUpcoming,
        c.secondaryContainer,
        c.onSecondaryContainer,
      ),
      WalletStatus.expired => (l.walletStatusExpired, c.error, c.onError),
      WalletStatus.used => (
        l.walletStatusUsed,
        c.surfaceContainerHighest,
        c.onSurfaceVariant,
      ),
      WalletStatus.cancelled => (
        l.walletStatusCancelled,
        c.surfaceContainerHighest,
        c.onSurfaceVariant,
      ),
    };
    return Container(
      key: const Key('wallet-status'),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: weighted(
          Theme.of(context).textTheme.labelMedium,
          FontWeight.w600,
        ).copyWith(color: fg),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.path, required this.kind, required this.size});
  final String? path;
  final WalletKind kind;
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
      child: Icon(_kindIcon(kind), size: size * 0.5, color: c.onSurfaceVariant),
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
        // A photo removed outside the app shows the placeholder.
        errorBuilder: (_, _, _) => placeholder,
      ),
    );
  }
}

/// The Wallet tab (WAL-01, WAL-06): what can be used now, what comes next,
/// and what is used or expired, kept apart so an expired item is never taken
/// for a valid one.
class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key, this.picker = pickWithImagePicker});

  final PhotoPicker picker;

  void _open(BuildContext context, Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = WalletScope.maybeOf(context);
    final theme = Theme.of(context);
    if (book == null) return const SizedBox.shrink();
    final today = walletToday();
    final ready = <WalletItem>[];
    final upcoming = <WalletItem>[];
    final past = <WalletItem>[];
    for (final i in book.items) {
      switch (i.statusOn(today)) {
        case WalletStatus.valid:
          ready.add(i);
        case WalletStatus.upcoming:
          upcoming.add(i);
        case WalletStatus.expired ||
            WalletStatus.used ||
            WalletStatus.cancelled:
          past.add(i);
      }
    }
    int byStart(WalletItem a, WalletItem b) =>
        (a.validFrom ?? a.validUntil ?? today).compareTo(
          b.validFrom ?? b.validUntil ?? today,
        );
    ready.sort(
      (a, b) => (a.validUntil ?? const CalendarDate(9999, 12, 31)).compareTo(
        b.validUntil ?? const CalendarDate(9999, 12, 31),
      ),
    );
    upcoming.sort(byStart);
    past.sort((a, b) => byStart(b, a));

    Widget section(String key, String title, List<WalletItem> items) => Column(
      key: Key('wallet-section-$key'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: TbSpace.section, bottom: 8),
          child: Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        for (final i in items)
          Card(
            margin: const EdgeInsets.only(bottom: TbSpace.gap),
            child: InkWell(
              key: Key('wallet-item-${i.id}'),
              borderRadius: BorderRadius.circular(12),
              onTap: () =>
                  _open(context, WalletItemView(itemId: i.id, picker: picker)),
              child: Padding(
                padding: const EdgeInsets.all(TbSpace.gap),
                child: Row(
                  children: [
                    _Thumb(
                      path: book.photoFile(i.photo),
                      kind: i.kind,
                      size: 56,
                    ),
                    const SizedBox(width: TbSpace.gap),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(i.title, style: theme.textTheme.titleMedium),
                          if (i.holder.isNotEmpty)
                            Text(l.walletForHolder(i.holder)),
                          if (_dates(context, i) case final d?)
                            Text(
                              d,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          const SizedBox(height: 6),
                          _StatusChip(i.statusOn(today)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
          ),
      ],
    );

    return ListView(
      padding: kPagePadding.copyWith(bottom: 96),
      children: [
        // What the Wallet is for, only while it is empty: a page that
        // explains itself every time is noise (direction B).
        if (book.items.isEmpty) ...[
          Text(l.walletIntro, style: theme.textTheme.headlineSmall),
          const SizedBox(height: TbSpace.card),
        ],
        FilledButton.icon(
          key: const Key('wallet-add'),
          icon: const Icon(Icons.add_a_photo_outlined),
          label: Text(l.walletAdd),
          onPressed: () => _open(context, WalletEditorScreen(picker: picker)),
        ),
        const SizedBox(height: TbSpace.gap),
        Text(
          l.walletShareTip(guideNameOf(context)),
          key: const Key('wallet-share-tip'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (book.recoveredFromCorruption || book.hasSetAside)
          Card(
            margin: const EdgeInsets.only(top: TbSpace.card),
            color: theme.colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(TbSpace.gap),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.walletRecovered, key: const Key('wallet-recovered')),
                  if (book.hasSetAside)
                    TextButton(
                      key: const Key('wallet-discard-set-aside'),
                      onPressed: () => runSafely(
                        context,
                        () =>
                            ActionScope.of(context)
                                .perform('wallet.discardSetAside', const {}),
                      ),
                      child: Text(l.setAsideDelete),
                    ),
                ],
              ),
            ),
          ),
        if (book.items.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: TbSpace.section),
            child: Column(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 56,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(height: TbSpace.gap),
                Text(
                  l.walletEmpty,
                  key: const Key('wallet-empty'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        if (ready.isNotEmpty) section('ready', l.walletSectionReady, ready),
        if (upcoming.isNotEmpty)
          section('upcoming', l.walletSectionUpcoming, upcoming),
        if (past.isNotEmpty) section('past', l.walletSectionPast, past),
      ],
    );
  }
}

/// One item: its standing first, then the original photo, ready to scan
/// (WAL-03).  An expired item says so above and across the photo.
class WalletItemView extends StatelessWidget {
  const WalletItemView({
    super.key,
    required this.itemId,
    this.picker = pickWithImagePicker,
  });

  final String itemId;
  final PhotoPicker picker;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = WalletScope.of(context);
    final item = book.item(itemId);
    // Deleted (for example while its editor was being closed): an empty page
    // the person can leave.
    if (item == null) return Scaffold(appBar: AppBar());
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final status = item.statusOn(walletToday());
    final photo = book.photoFile(item.photo);
    final banner = switch (status) {
      WalletStatus.expired => (
        l.walletExpiredBanner(_date(context, item.validUntil!)),
        c.errorContainer,
        c.onErrorContainer,
        Icons.error_outline,
      ),
      WalletStatus.upcoming => (
        l.walletUpcomingBanner(_date(context, item.validFrom!)),
        c.secondaryContainer,
        c.onSecondaryContainer,
        Icons.schedule,
      ),
      WalletStatus.used => (
        l.walletUsedBanner,
        c.surfaceContainerHighest,
        c.onSurfaceVariant,
        Icons.check_circle_outline,
      ),
      WalletStatus.cancelled => (
        l.walletCancelledBanner(_date(context, item.cancelledOn!)),
        c.surfaceContainerHighest,
        c.onSurfaceVariant,
        Icons.event_busy_outlined,
      ),
      WalletStatus.valid => null,
    };
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(item.title),
        actions: [
          IconButton(
            key: const Key('wallet-edit'),
            tooltip: l.walletEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    WalletEditorScreen(itemId: item.id, picker: picker),
              ),
            ),
          ),
        ],
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            if (banner case (final text, final bg, final fg, final icon))
              Container(
                key: Key('wallet-banner-${status.name}'),
                margin: const EdgeInsets.only(bottom: TbSpace.card),
                padding: const EdgeInsets.all(TbSpace.gap),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(icon, color: fg),
                    const SizedBox(width: TbSpace.gap),
                    Expanded(
                      child: Text(
                        text,
                        style: theme.textTheme.bodyLarge?.copyWith(color: fg),
                      ),
                    ),
                  ],
                ),
              ),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _StatusChip(status),
                Text(
                  _kindLabel(l, item.kind),
                  style: theme.textTheme.labelLarge,
                ),
              ],
            ),
            if (item.holder.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  l.walletForHolder(item.holder),
                  style: theme.textTheme.titleMedium,
                ),
              ),
            if (_dates(context, item) case final d?)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(d, key: const Key('wallet-dates')),
              ),
            const SizedBox(height: TbSpace.card),
            if (photo == null)
              Container(
                height: 120,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(l.walletNoPhoto),
              )
            else ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    InkWell(
                      key: const Key('wallet-photo'),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => _FullPhoto(
                            path: photo,
                            expired: status == WalletStatus.expired,
                          ),
                        ),
                      ),
                      child: Image.file(
                        File(photo),
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                        errorBuilder: (_, _, _) => SizedBox(
                          height: 120,
                          child: Center(child: Text(l.walletNoPhoto)),
                        ),
                      ),
                    ),
                    if (status == WalletStatus.expired)
                      const Positioned(
                        left: 0,
                        right: 0,
                        top: 0,
                        child: _ExpiredStripe(),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.walletPhotoHint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: c.onSurfaceVariant,
                  ),
                ),
              ),
            ],
            if (item.notes.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: TbSpace.card),
                child: SelectableText(
                  item.notes,
                  key: const Key('wallet-notes-text'),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            // An expired or cancelled item cannot be used, so it is not
            // marked used.
            if (status != WalletStatus.expired &&
                status != WalletStatus.cancelled) ...[
              const SizedBox(height: TbSpace.section),
              OutlinedButton.icon(
                key: const Key('wallet-mark-used'),
                icon: Icon(item.used ? Icons.undo : Icons.check),
                label: Text(item.used ? l.walletMarkNotUsed : l.walletMarkUsed),
                onPressed: () => runSafely(
                  context,
                  () => ActionScope.of(context).perform('wallet.markUsed', {
                    'itemId': item.id,
                    'used': !item.used,
                  }),
                ),
              ),
            ],
            // A booking made in TravelBuddy is cancelled through the
            // provider, on its terms (AGT-05).
            if (item.order != null &&
                status != WalletStatus.cancelled &&
                status != WalletStatus.expired) ...[
              const SizedBox(height: TbSpace.gap),
              CancelBookingButton(key: Key('cancel-${item.id}'), item: item),
            ],
          ],
        ),
      ),
    );
  }
}

/// A red stripe across the top of an expired item's photo.
class _ExpiredStripe extends StatelessWidget {
  const _ExpiredStripe();

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      key: const Key('wallet-expired-stripe'),
      color: c.error.withValues(alpha: 0.92),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Text(
        AppLocalizations.of(context).walletStatusExpired.toUpperCase(),
        textAlign: TextAlign.center,
        style: weighted(
          Theme.of(context).textTheme.titleMedium,
          FontWeight.w800,
        ).copyWith(color: c.onError, letterSpacing: 2),
      ),
    );
  }
}

/// The original on a white page, to zoom and show to a scanner.
class _FullPhoto extends StatelessWidget {
  const _FullPhoto({required this.path, required this.expired});
  final String path;
  final bool expired;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
    ),
    body: SafeArea(
      child: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(
              key: const Key('wallet-photo-full'),
              maxScale: 6,
              child: Center(child: Image.file(File(path))),
            ),
          ),
          if (expired)
            const Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: _ExpiredStripe(),
            ),
        ],
      ),
    ),
  );
}

/// Adds or changes an item: the photo first, then what it is and when it can
/// be used, confirmed by the traveler (WAL-01, WAL-02).
class WalletEditorScreen extends StatefulWidget {
  const WalletEditorScreen({
    super.key,
    this.itemId,
    this.picker = pickWithImagePicker,
    this.incomingPhoto,
  });

  final String? itemId;
  final PhotoPicker picker;

  /// A ticket opened or shared into TravelBuddy (from Mail, Files, Photos):
  /// a temporary picture, copied in as the new item's original and then
  /// deleted.
  final String? incomingPhoto;

  @override
  State<WalletEditorScreen> createState() => _WalletEditorScreenState();
}

class _WalletEditorScreenState extends State<WalletEditorScreen> {
  final _title = TextEditingController();
  final _holder = TextEditingController();
  final _notes = TextEditingController();
  late String _id;
  WalletKind _kind = WalletKind.ticket;
  CalendarDate? _from;
  CalendarDate? _until;
  String? _photo;

  /// Photos picked in this editor that no saved item may use yet.
  final Set<String> _picked = {};
  String? _error;

  /// The last photo failed because the phone refused access.
  bool _refusedAccess = false;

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
  WalletBook? _book;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final book = _book = WalletScope.of(context);
    final existing = widget.itemId == null ? null : book.item(widget.itemId!);
    _id = existing?.id ?? book.newId();
    if (existing != null) {
      _title.text = existing.title;
      _holder.text = existing.holder;
      _notes.text = existing.notes;
      _kind = existing.kind;
      _from = existing.validFrom;
      _until = existing.validUntil;
      _photo = existing.photo;
    }
    final incoming = widget.incomingPhoto;
    if (existing == null && incoming != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;
        await _pick(ImageSource.gallery, given: incoming);
        try {
          await File(incoming).delete();
        } on Object {
          // A temporary file the system clears anyway.
        }
      });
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
    for (final c in [_title, _holder, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(ImageSource source, {String? given}) async {
    final book = WalletScope.of(context);
    final failed = AppLocalizations.of(context).saveFailed;
    // One picker at a time: a double tap would make the second one fail.
    if (_picking) return;
    setState(() {
      _picking = true;
      if (_refusedAccess) _error = null;
      _refusedAccess = false;
    });
    try {
      final path = given ?? await widget.picker(source);
      // Closed, or the item is being stored meanwhile: too late for a photo.
      if (path == null || !mounted || _storing || _saved) return;
      // Save and Delete wait for the copy, so an item is never saved with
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
    } on PlatformException catch (e) {
      // The phone refused the camera or the photos (ACC-03): say which, and
      // offer the other way and the phone's settings.  Anything else failed.
      if (mounted) {
        final l = AppLocalizations.of(context);
        final refused = _refused(e.code);
        setState(() {
          _error = !refused
              ? failed
              : source == ImageSource.camera
              ? l.photoCameraOff
              : l.photoLibraryOff;
          _refusedAccess = refused;
        });
      }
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

  Future<void> _pickDates() async {
    if (_storing) return;
    final now = DateTime.now();
    final from = _from;
    final until = _until;
    doneTyping();

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 5, 12, 31),
      initialDateRange: from == null || until == null
          ? null
          : DateTimeRange(
              start: DateTime(from.year, from.month, from.day),
              end: DateTime(until.year, until.month, until.day),
            ),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _from = CalendarDate.fromDateTime(picked.start);
      _until = CalendarDate.fromDateTime(picked.end);
    });
  }

  Future<void> _save() async {
    if (_storing || _copying) return;
    final l = AppLocalizations.of(context);
    final book = WalletScope.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    if (_title.text.trim().isEmpty) {
      setState(() => _error = l.walletNeedTitle);
      return;
    }
    setState(() {
      _storing = true;
      _error = null;
    });
    _saving = true;
    try {
      await actions.perform('wallet.save', {
        'itemId': _id,
        'kind': _kind.name,
        'title': _title.text.trim(),
        'holder': _holder.text.trim(),
        'validFrom': _from?.toString(),
        'validUntil': _until?.toString(),
        'notes': _notes.text.trim(),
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
    if (!mounted) return;
    if (widget.itemId == null) {
      // A new item: show it, in place of the editor.
      navigator.pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => WalletItemView(itemId: _id, picker: widget.picker),
        ),
      );
    } else {
      navigator.pop();
    }
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final book = WalletScope.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final item = book.item(_id);
    if (item == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.walletDeleteConfirm(item.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('wallet-confirm-delete'),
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
        setState(() => _error = l.walletDeleteWaiting);
        return;
      }
      if (_storing) return;
    }
    setState(() => _storing = true);
    try {
      await actions.perform('wallet.delete', {'itemId': _id});
    } catch (_) {
      if (mounted) {
        setState(() {
          _storing = false;
          _error = l.saveFailed;
        });
      }
      return;
    }
    // Already closed: popping now would close other pages.
    if (!mounted) return;
    // The item view below shows nothing for a deleted item; close both.
    navigator
      ..pop()
      ..pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = WalletScope.of(context);
    final theme = Theme.of(context);
    final exists = book.item(_id) != null;
    final busy = _storing || _picking;
    InputDecoration field(String? label, [String? hint]) => InputDecoration(
      labelText: label,
      hintText: hint,
      border: const OutlineInputBorder(),
    );
    final from = _from;
    final until = _until;
    return PopScope(
      canPop: !_storing && !_deleteWaiting,
      child: Scaffold(
        appBar: AppBar(
          title: PageTitle(l.walletEditTitle),
          actions: [
            if (exists)
              IconButton(
                key: const Key('wallet-delete'),
                tooltip: l.actionDelete,
                icon: const Icon(Icons.delete_outline),
                onPressed: _storing || _copying ? null : _delete,
              ),
          ],
        ),
        body: PageColumn(
          child: ListView(
            padding: kPagePadding,
            children: [
              if (_storing || _deleteWaiting || _copying)
                const Padding(
                  padding: EdgeInsets.only(bottom: TbSpace.gap),
                  child: LinearProgressIndicator(key: Key('wallet-working')),
                ),
              _PhotoPanel(
                photo: book.photoFile(_photo),
                kind: _kind,
                busy: busy,
                onTake: () => _pick(ImageSource.camera),
                onChoose: () => _pick(ImageSource.gallery),
                onRemove: _photo == null
                    ? null
                    : () => setState(() => _photo = null),
              ),
              // A refused camera or photos is told where the traveller just
              // tapped, with the way to the phone's settings (ACC-03).
              if (_error != null && _refusedAccess) ...[
                const SizedBox(height: TbSpace.gap),
                TbNotice(
                  message: _error!,
                  messageKey: const Key('wallet-error'),
                  icon: Icons.no_photography_outlined,
                  actionLabel: l.privacyOpenSettings,
                  actionIcon: Icons.settings_outlined,
                  actionKey: const Key('wallet-open-settings'),
                  onAction: () => openPhoneSettings(),
                ),
              ],
              const SizedBox(height: TbSpace.section),
              TbSectionLabel(l.walletSectionDetails),
              TbLabelled(
                label: l.walletFieldKind,
                base: field(null),
                dropdown: true,
                field: (d) => DropdownButtonFormField<WalletKind>(
                  key: const Key('wallet-kind'),
                  initialValue: _kind,
                  isExpanded: true,
                  isDense: false,
                  itemHeight: null,
                  decoration: tbDropDecoration(context, d),
                  items: [
                    for (final k in WalletKind.values)
                      DropdownMenuItem(
                        value: k,
                        child: Row(
                          children: [
                            Icon(
                              _kindIcon(k),
                              // Grows with the text, as the label does.
                              size: MediaQuery.textScalerOf(context)
                                  .scale(20)
                                  .clamp(20.0, 32.0),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: TbChoice(_kindLabel(l, k))),
                          ],
                        ),
                      ),
                  ],
                  onChanged: busy
                      ? null
                      : (k) => setState(() => _kind = k ?? _kind),
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.walletFieldTitle,
                base: field(null, l.walletFieldTitleHint),
                field: (d) => TextField(
                  key: const Key('wallet-title'),
                  controller: _title,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.walletFieldHolder,
                base: field(null, l.walletFieldHolderHint),
                field: (d) => TextField(
                  key: const Key('wallet-holder'),
                  controller: _holder,
                  textCapitalization: TextCapitalization.words,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.section),
              TbSectionLabel(l.walletDates),
              TbRowGroup(
                children: [
                  InkWell(
                    key: const Key('wallet-choose-dates'),
                    onTap: busy ? null : _pickDates,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        TbSpace.card,
                        10,
                        6,
                        10,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.date_range_outlined,
                            size: MediaQuery.textScalerOf(context)
                                .scale(22)
                                .clamp(22.0, 34.0),
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              from == null && until == null
                                  ? l.walletDatesNone
                                  : from == null
                                  ? l.walletDatesUntil(_date(context, until!))
                                  : until == null
                                  ? l.walletDatesFrom(_date(context, from))
                                  : l.tripDatesRange(
                                      _date(context, from),
                                      _date(context, until),
                                    ),
                              key: const Key('wallet-dates'),
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: from == null && until == null
                                    ? theme.colorScheme.onSurfaceVariant
                                    : theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          if (from != null || until != null)
                            IconButton(
                              key: const Key('wallet-clear-dates'),
                              tooltip: l.walletDatesClear,
                              icon: const Icon(Icons.close),
                              onPressed: busy
                                  ? null
                                  : () => setState(() {
                                      _from = null;
                                      _until = null;
                                    }),
                            )
                          else
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Icon(
                                Directionality.of(context) == TextDirection.rtl
                                    ? Icons.chevron_left
                                    : Icons.chevron_right,
                                color: theme.colorScheme.outline,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: TbSpace.section),
              TextField(
                key: const Key('wallet-notes'),
                controller: _notes,
                minLines: 3,
                maxLines: 6,
                // A hint rather than a floating label: it wraps at any text
                // size, where a label would be cut to one line.
                decoration: InputDecoration(
                  hintText: l.walletFieldNotes,
                  hintMaxLines: 4,
                  border: const OutlineInputBorder(),
                ),
              ),
              if (_error != null && !_refusedAccess) ...[
                const SizedBox(height: TbSpace.gap),
                TbNotice(
                  message: _error!,
                  messageKey: const Key('wallet-error'),
                  tone: TbNoticeTone.error,
                ),
              ],
              const SizedBox(height: TbSpace.section),
              FilledButton(
                key: const Key('wallet-save'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
                onPressed: _storing || _copying ? null : _save,
                child: Text(l.actionSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// image_picker's codes when the phone refuses the camera or the photos.
bool _refused(String code) =>
    code == 'camera_access_denied' || code == 'photo_access_denied';

/// The photo of a ticket or pass in its editor: one card.  Empty, it says
/// what to add and that the photo stays on the phone exactly as taken; with
/// a photo, the photo fills it with a control to take it out.  The two ways
/// to add one sit inside the card as equal buttons.
class _PhotoPanel extends StatelessWidget {
  const _PhotoPanel({
    required this.photo,
    required this.kind,
    required this.busy,
    required this.onTake,
    required this.onChoose,
    required this.onRemove,
  });

  final String? photo;
  final WalletKind kind;
  final bool busy;
  final VoidCallback onTake;
  final VoidCallback onChoose;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final privacy = BalancedText(
      l.walletPrivacy,
      key: const Key('wallet-privacy'),
      style: theme.textTheme.bodySmall?.copyWith(
        color: scheme.onSurfaceVariant,
        height: 1.35,
      ),
    );
    final empty = Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 4),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              _kindIcon(kind),
              size: 34,
              color: scheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 14),
          // The app's own scaler (large sizes grow less than small ones),
          // not the heading cap: capped, the title would end up smaller
          // than the line under it at large text.
          BalancedText(l.walletPhotoAdd, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          privacy,
        ],
      ),
    );
    final p = photo;
    return Material(
      color: scheme.surfaceContainer,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (p == null)
            empty
          else
            Stack(
              children: [
                MediaBox(
                  maxShare: 0.4,
                  // The whole photo, never cropped: a ticket's edges carry
                  // its details.
                  child: ColoredBox(
                    color: scheme.surfaceContainerHighest,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          File(p),
                          fit: BoxFit.contain,
                          // A photo removed outside the app: a quiet
                          // placeholder.
                          errorBuilder: (_, _, _) => Center(
                            child: Icon(
                              _kindIcon(kind),
                              size: 48,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 10,
                  end: 10,
                  child: IconButton.filledTonal(
                    key: const Key('wallet-photo-remove'),
                    tooltip: l.childCardPhotoRemove,
                    icon: const Icon(Icons.hide_image_outlined),
                    onPressed: busy ? null : onRemove,
                  ),
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.all(TbSpace.card),
            child: _PhotoButtons(
              take: l.childCardPhotoTake,
              choose: l.childCardPhotoChoose,
              onTake: busy ? null : onTake,
              onChoose: busy ? null : onChoose,
            ),
          ),
          if (p != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                TbSpace.card,
                0,
                TbSpace.card,
                TbSpace.card,
              ),
              child: privacy,
            ),
        ],
      ),
    );
  }
}

/// Take a photo and Choose a photo, side by side at equal width; one above
/// the other when a label would not fit beside the other (large text, a
/// narrow phone, a long language), never cut.
class _PhotoButtons extends StatelessWidget {
  const _PhotoButtons({
    required this.take,
    required this.choose,
    required this.onTake,
    required this.onChoose,
  });

  final String take;
  final String choose;
  final VoidCallback? onTake;
  final VoidCallback? onChoose;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final style = Theme.of(context).textTheme.labelLarge;
      final scaler = MediaQuery.textScalerOf(context);
      double width(String s) => (TextPainter(
        text: TextSpan(text: s, style: style),
        textScaler: scaler,
        textDirection: Directionality.of(context),
        maxLines: 1,
      )..layout()).width;
      // Label, icon, the gap between them and the button's own padding.
      final need =
          math.max(width(take), width(choose)) + scaler.scale(18) + 8 + 48;
      final side = need <= (box.maxWidth - 10) / 2;
      final style52 = FilledButton.styleFrom(minimumSize: const Size(0, 52));
      // One line each.  When the longer label is too wide for a full-width
      // button, both labels shrink by the same amount, so the two buttons
      // always read as a pair.
      final fs = style?.fontSize ?? 14;
      final room = box.maxWidth - 52 - scaler.scale(18) - 8;
      final shrink = side
          ? 1.0
          : math.min(1.0, room / math.max(width(take), width(choose)));
      final labelScaler = TextScaler.linear(scaler.scale(fs) * shrink / fs);
      // (FittedBox only as a guard should a phone's font measure wider.)
      Widget label(String text) => FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(text, maxLines: 1, textScaler: labelScaler),
      );
      final a = FilledButton.tonalIcon(
        key: const Key('wallet-photo-take'),
        style: style52,
        icon: const Icon(Icons.photo_camera_outlined),
        label: label(take),
        onPressed: onTake,
      );
      final b = FilledButton.tonalIcon(
        key: const Key('wallet-photo-choose'),
        style: style52,
        icon: const Icon(Icons.photo_library_outlined),
        label: label(choose),
        onPressed: onChoose,
      );
      if (side) {
        return Row(
          children: [
            Expanded(child: a),
            const SizedBox(width: 10),
            Expanded(child: b),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [a, const SizedBox(height: 10), b],
      );
    },
  );
}
