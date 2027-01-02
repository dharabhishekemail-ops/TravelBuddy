/// Ride records (WSF-02): before a taxi or ride-hail car, the traveler keeps
/// its photo and number plate, and can share them through their own
/// messaging app.  Nothing is sent by TravelBuddy.
library;

import 'dart:async';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../core/action_registry.dart';
import '../kids/child_card_screens.dart' show PhotoPicker, pickWithImagePicker;
import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_field.dart';
import '../widgets/run_safely.dart';
import 'ride_book.dart';

/// Shares [text], with the photo at [photoPath] when there is one.
typedef RideSharer = Future<void> Function(String text, String? photoPath);

Future<void> shareRide(String text, String? photoPath) async {
  await SharePlus.instance.share(
    ShareParams(
      text: text,
      files: photoPath == null ? null : [XFile(photoPath)],
    ),
  );
}

String _when(BuildContext context, DateTime at) {
  final ml = MaterialLocalizations.of(context);
  final local = at.toLocal();
  return '${ml.formatMediumDate(local)}, '
      '${ml.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';
}

/// What a shared ride record says, in the app's language.
String rideShareText(BuildContext context, RideRecord r) {
  final l = AppLocalizations.of(context);
  return [
    l.rideShareText(_when(context, r.at), r.plate),
    if (r.car.isNotEmpty) l.rideShareCar(r.car),
    if (r.driver.isNotEmpty) l.rideShareDriver(r.driver),
  ].join('\n');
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
        Icons.local_taxi_outlined,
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

class RideListScreen extends StatelessWidget {
  const RideListScreen({
    super.key,
    this.picker = pickWithImagePicker,
    this.sharer = shareRide,
  });

  final PhotoPicker picker;
  final RideSharer sharer;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = RideScope.of(context);
    final rides = book.rides;
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.rideTitle)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            if (rides.isEmpty) ...[
              Text(l.rideSubtitle, style: theme.textTheme.headlineSmall),
              const SizedBox(height: TbSpace.card),
            ],
            FilledButton.icon(
              key: const Key('ride-add'),
              icon: const Icon(Icons.add_a_photo_outlined),
              label: Text(l.rideAdd),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      RideEditorScreen(picker: picker, sharer: sharer),
                ),
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            Text(
              l.rideKept(RideBook.keepDays),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (rides.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: TbSpace.section),
                child: Text(
                  l.rideEmpty,
                  key: const Key('ride-empty'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: TbSpace.gap),
            for (final r in rides)
              Card(
                margin: const EdgeInsets.only(bottom: TbSpace.gap),
                child: ListTile(
                  key: Key('ride-${r.id}'),
                  // At very large text the plate needs the row's width; the
                  // photo stays on the ride's own page (TbRow's rule).
                  leading: MediaQuery.textScalerOf(context).scale(16) > 24
                      ? null
                      : _Photo(path: book.photoFile(r.photo), size: 48),
                  title: Text(r.plate, style: theme.textTheme.titleMedium),
                  subtitle: Text(
                    [
                      _when(context, r.at),
                      if (r.car.isNotEmpty) r.car,
                    ].join(kDotSeparator),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => RideView(rideId: r.id, sharer: sharer),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One ride: the plate large, the photo, Share and Delete.
class RideView extends StatefulWidget {
  const RideView({super.key, required this.rideId, this.sharer = shareRide});
  final String rideId;
  final RideSharer sharer;

  @override
  State<RideView> createState() => _RideViewState();
}

class _RideViewState extends State<RideView> {
  bool _sharing = false;

  Future<void> _share(RideRecord r) async {
    if (_sharing) return;
    final book = RideScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).saveFailed;
    final text = rideShareText(context, r);
    setState(() => _sharing = true);
    try {
      final path = book.photoFile(r.photo);
      final exists = path != null && await File(path).exists();
      await widget.sharer(text, exists ? path : null);
    } on Object {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Future<void> _delete(RideRecord r) async {
    final l = AppLocalizations.of(context);
    final actions = ActionScope.of(context);
    final navigator = Navigator.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.rideDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('ride-confirm-delete'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.actionDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await runSafely(
      context,
      () => actions.perform('ride.delete', {'rideId': r.id}),
    );
    if (mounted && RideScope.of(context).ride(r.id) == null) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = RideScope.of(context);
    final r = book.ride(widget.rideId);
    if (r == null) return Scaffold(appBar: AppBar());
    final photo = book.photoFile(r.photo);
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(l.rideTitle),
        actions: [
          IconButton(
            key: const Key('ride-delete'),
            tooltip: l.actionDelete,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _delete(r),
          ),
        ],
      ),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(_when(context, r.at), style: theme.textTheme.bodyLarge),
            const SizedBox(height: 4),
            SelectableText(
              r.plate,
              key: const Key('ride-plate'),
              style: theme.textTheme.displaySmall,
            ),
            if (r.car.isNotEmpty)
              Text(r.car, style: theme.textTheme.titleMedium),
            if (r.driver.isNotEmpty)
              Text(r.driver, style: theme.textTheme.bodyLarge),
            const SizedBox(height: TbSpace.card),
            if (photo != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(photo),
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            const SizedBox(height: TbSpace.section),
            FilledButton.icon(
              key: const Key('ride-share'),
              icon: const Icon(Icons.ios_share),
              label: Text(l.rideShare),
              onPressed: _sharing ? null : () => _share(r),
            ),
            const SizedBox(height: TbSpace.gap),
            Text(
              l.rideKept(RideBook.keepDays),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A new ride: the car's photo, then its plate (required), car and driver.
class RideEditorScreen extends StatefulWidget {
  const RideEditorScreen({
    super.key,
    this.picker = pickWithImagePicker,
    this.sharer = shareRide,
  });

  final PhotoPicker picker;
  final RideSharer sharer;

  @override
  State<RideEditorScreen> createState() => _RideEditorScreenState();
}

class _RideEditorScreenState extends State<RideEditorScreen> {
  final _plate = TextEditingController();
  final _car = TextEditingController();
  final _driver = TextEditingController();
  late final String _id;
  String? _photo;
  String? _error;
  bool _busy = false;
  bool _saved = false;
  RideBook? _book;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_book != null) return;
    final book = _book = RideScope.of(context);
    _id = book.newId();
  }

  @override
  void dispose() {
    // A photo taken but never saved is not left behind.
    final p = _photo;
    if (!_saved && p != null) _book?.discardPhoto(p);
    for (final c in [_plate, _car, _driver]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    if (_busy) return;
    final book = RideScope.of(context);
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
    if (_plate.text.trim().isEmpty) {
      setState(() => _error = l.rideNeedPlate);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await actions.perform('ride.save', {
        'rideId': _id,
        'plate': _plate.text,
        'car': _car.text,
        'driver': _driver.text,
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
    if (!mounted) return;
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => RideView(rideId: _id, sharer: widget.sharer),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = RideScope.of(context);
    InputDecoration field(String? label) =>
        InputDecoration(labelText: label, border: const OutlineInputBorder());
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.rideAdd)),
      body: PageColumn(
        child: SingleChildScrollView(
          // Built in full: an error line can always bring itself into view.
          padding: kPagePadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: _Photo(path: book.photoFile(_photo), size: 160)),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  TextButton.icon(
                    key: const Key('ride-photo-take'),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l.childCardPhotoTake),
                    onPressed: _busy ? null : () => _pick(ImageSource.camera),
                  ),
                  TextButton.icon(
                    key: const Key('ride-photo-choose'),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(l.childCardPhotoChoose),
                    onPressed: _busy ? null : () => _pick(ImageSource.gallery),
                  ),
                ],
              ),
              const SizedBox(height: TbSpace.card),
              TbLabelled(
                label: l.ridePlate,
                base: field(null),
                field: (d) => TextField(
                  key: const Key('ride-plate-field'),
                  controller: _plate,
                  textCapitalization: TextCapitalization.characters,
                  style: theme.textTheme.titleLarge,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.rideCar,
                base: const InputDecoration(border: OutlineInputBorder()),
                field: (d) => TextField(
                  key: const Key('ride-car'),
                  controller: _car,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.rideDriver,
                base: const InputDecoration(border: OutlineInputBorder()),
                field: (d) => TextField(
                  key: const Key('ride-driver'),
                  controller: _driver,
                  textCapitalization: TextCapitalization.words,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              Text(
                l.rideKept(RideBook.keepDays),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (_error != null)
                TbFormError(_error!, textKey: const Key('ride-error')),
              const SizedBox(height: TbSpace.section),
              FilledButton(
                key: const Key('ride-save'),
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
