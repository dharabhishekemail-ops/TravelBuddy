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
import '../location/here.dart' show hereState;
import 'ride_book.dart';

/// Shares [text], with the photos at [photos] (the car, the driver's ID).
typedef RideSharer = Future<void> Function(String text, List<String> photos);

Future<void> shareRide(String text, List<String> photos) async {
  await SharePlus.instance.share(
    ShareParams(
      text: text,
      files: photos.isEmpty ? null : [for (final p in photos) XFile(p)],
    ),
  );
}

String _when(BuildContext context, DateTime at) {
  final ml = MaterialLocalizations.of(context);
  final local = at.toLocal();
  return '${ml.formatMediumDate(local)}, '
      '${ml.formatTimeOfDay(TimeOfDay.fromDateTime(local), alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context))}';
}

/// The camera or library, and the share sheet, the ride screens use;
/// replaced in whole-app tests, where no phone is there to answer.
@visibleForTesting
PhotoPicker ridePicker = pickWithImagePicker;
@visibleForTesting
RideSharer rideSharer = shareRide;

Future<String?> _pickPhoto(ImageSource source) => ridePicker(source);
Future<void> _shareRide(String text, List<String> photos) =>
    rideSharer(text, photos);

/// What a shared ride record says, in the app's language.
String rideShareText(BuildContext context, RideRecord r) {
  final l = AppLocalizations.of(context);
  return [
    l.rideShareText(_when(context, r.at), r.plate),
    if (r.car.isNotEmpty) l.rideShareCar(r.car),
    if (r.driver.isNotEmpty) l.rideShareDriver(r.driver),
    if (r.place.isNotEmpty) l.rideSharePlace(r.place),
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
    this.picker = _pickPhoto,
    this.sharer = _shareRide,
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
  const RideView({super.key, required this.rideId, this.sharer = _shareRide});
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
      final photos = <String>[];
      for (final name in book.photosOf(r)) {
        final path = book.photoFile(name);
        if (path != null && await File(path).exists()) photos.add(path);
      }
      await widget.sharer(text, photos);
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
    final idPhoto = book.photoFile(r.idPhoto);
    Widget picture(String path, Key key) => Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.gap),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          File(path),
          key: key,
          width: double.infinity,
          fit: BoxFit.fitWidth,
          errorBuilder: (_, _, _) => const SizedBox.shrink(),
        ),
      ),
    );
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
            if (r.place.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2, right: 8),
                    child: Icon(
                      Icons.place_outlined,
                      size: MediaQuery.textScalerOf(context)
                          .scale(20)
                          .clamp(20, 32)
                          .toDouble(),
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      r.place,
                      key: const Key('ride-place'),
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: TbSpace.card),
            if (photo != null) picture(photo, const Key('ride-photo')),
            if (idPhoto != null) ...[
              Text(l.rideIdPhoto, style: theme.textTheme.titleSmall),
              const SizedBox(height: 4),
              picture(idPhoto, const Key('ride-id-photo')),
            ],
            const SizedBox(height: TbSpace.gap),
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
    this.picker = _pickPhoto,
    this.sharer = _shareRide,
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
  final _place = TextEditingController();
  late final String _id;
  String? _photo;
  String? _idPhoto;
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
    // Where the traveler is, if already known (never asked for here).
    _place.text = hereState.here?.place ?? hereState.typed ?? '';
  }

  @override
  void dispose() {
    // A photo taken but never saved is not left behind.
    for (final p in [?_photo, ?_idPhoto]) {
      if (!_saved) _book?.discardPhoto(p);
    }
    for (final c in [_plate, _car, _driver, _place]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(ImageSource source, {bool id = false}) async {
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
      final old = id ? _idPhoto : _photo;
      setState(() => id ? _idPhoto = kept : _photo = kept);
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
        'idPhoto': _idPhoto,
        'place': _place.text,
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
              TbLabelled(
                label: l.ridePlace,
                base: const InputDecoration(border: OutlineInputBorder()),
                field: (d) => TextField(
                  key: const Key('ride-place-field'),
                  controller: _place,
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.section),
              // The driver's ID card, where drivers show one (WSF-02).
              Text(l.rideIdPhoto, style: theme.textTheme.titleSmall),
              const SizedBox(height: 4),
              Text(
                l.rideIdPhotoNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _Photo(path: book.photoFile(_idPhoto), size: 72),
                  const SizedBox(width: TbSpace.gap),
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      children: [
                        TextButton.icon(
                          key: const Key('ride-id-take'),
                          icon: const Icon(Icons.badge_outlined),
                          label: Text(l.childCardPhotoTake),
                          onPressed: _busy
                              ? null
                              : () => _pick(ImageSource.camera, id: true),
                        ),
                        TextButton.icon(
                          key: const Key('ride-id-choose'),
                          icon: const Icon(Icons.photo_library_outlined),
                          label: Text(l.childCardPhotoChoose),
                          onPressed: _busy
                              ? null
                              : () => _pick(ImageSource.gallery, id: true),
                        ),
                      ],
                    ),
                  ),
                ],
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
