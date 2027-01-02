import 'dart:async';

import '../core/done_typing.dart';

import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../theme/tb_dropdown.dart';
import '../theme/tb_field.dart';
import '../theme/tb_layout.dart';
import '../widgets/tb_notice.dart';
import '../core/busy_page.dart';
import '../core/stored_changes.dart';
import '../guide/interpreter_languages.dart';
import '../l10n/app_localizations.dart';
import '../l10n/ui_locales.g.dart';
import '../registry/registry.dart';
import 'country_picker.dart';
import 'models.dart';
import 'trip_book.dart';
import 'traveler_names.dart';
import '../core/action_registry.dart';

/// Creates or edits a trip (ACC-01, ACC-02, ACC-05).  Only the destination is
/// required; place, dates and languages can come later.  Nothing here asks for
/// location (ACC-03).
class TripEditorScreen extends StatefulWidget {
  const TripEditorScreen({super.key, this.tripId});

  /// Null creates a new trip.
  final String? tripId;

  @override
  State<TripEditorScreen> createState() => _TripEditorScreenState();
}

class _TripEditorScreenState extends State<TripEditorScreen> {
  final _place = TextEditingController();
  String? _destination;
  CalendarDate? _start;
  CalendarDate? _end;
  final Set<String> _travelerIds = {};
  String? _replyLanguage;
  String? _localLanguage;
  bool _initialised = false;
  bool _showDestinationError = false;
  late final Future<Registry> _registry = Registry.load();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialised) return;
    _initialised = true;
    final book = TripScope.of(context);
    final trip = widget.tripId == null ? null : book.trip(widget.tripId!);
    if (trip != null) {
      _destination = trip.destination;
      _place.text = trip.place ?? '';
      _start = trip.start;
      _end = trip.end;
      _travelerIds.addAll(trip.travelerIds);
      _replyLanguage = trip.replyLanguage;
      _localLanguage = trip.localLanguage;
    } else if (book.draft case final d?) {
      // Half typed when the app was closed (ACC-04): carry on from there.
      _restoreDraft(d, book);
    } else if (book.self != null) {
      _travelerIds.add(book.self!.id);
    } else {
      // A first trip: the traveler has no record yet, so there was no "You"
      // to tick, and a first trip with a companion left the traveler off it
      // (BDD workflow, 30-Dec-2026).  Make it now, ticked.
      unawaited(
        book.ensureSelf().then((me) {
          if (mounted) setState(() => _travelerIds.add(me.id));
        }, onError: (Object _) {}),
      );
    }
  }

  /// Whether the fields came from a draft (the notice says so).
  bool _fromDraft = false;

  void _restoreDraft(Map<String, Object?> d, TripBook book) {
    CalendarDate? date(Object? v) {
      try {
        return v is String ? CalendarDate.parse(v) : null;
      } on FormatException {
        return null;
      }
    }

    _fromDraft = true;
    _destination = d['destination'] as String?;
    _place.text = (d['place'] as String?) ?? '';
    _start = date(d['start']);
    _end = date(d['end']);
    // Only travellers still in the book.
    for (final id
        in (d['travelerIds'] as List?)?.whereType<String>() ??
            const <String>[]) {
      if (book.travelers.any((t) => t.id == id)) _travelerIds.add(id);
    }
    _replyLanguage = d['replyLanguage'] as String?;
    _localLanguage = d['localLanguage'] as String?;
  }

  /// The new trip's fields, kept as they change so a trip half typed when
  /// the phone closes the app is not lost.  Nothing is kept until something
  /// was entered; editing an existing trip keeps nothing.
  String? _lastDraft;
  void _keepDraft() {
    if (widget.tripId != null || _createdId != null || !mounted) return;
    final fields = <String, Object?>{
      'destination': _destination,
      'place': _place.text,
      'start': _start?.toString(),
      'end': _end?.toString(),
      'travelerIds': _travelerIds.toList(),
      'replyLanguage': _replyLanguage,
      'localLanguage': _localLanguage,
    };
    final entered =
        _destination != null ||
        _place.text.trim().isNotEmpty ||
        _start != null ||
        _end != null;
    final json = jsonEncode(fields);
    if (!entered || json == _lastDraft) return;
    _lastDraft = json;
    unawaited(
      TripScope.of(context).saveDraft(fields).then((_) {}, onError: (_) {}),
    );
  }

  void _startOver() {
    final book = TripScope.of(context);
    setState(() {
      _fromDraft = false;
      _destination = null;
      _place.clear();
      _start = null;
      _end = null;
      _travelerIds
        ..clear()
        ..addAll([?book.self?.id]);
      _replyLanguage = null;
      _localLanguage = null;
      _lastDraft = null;
    });
    unawaited(book.clearDraft().then((_) {}, onError: (_) {}));
  }

  @override
  void initState() {
    super.initState();
    _place.addListener(_keepDraft);
  }

  @override
  void dispose() {
    _place.dispose();
    super.dispose();
  }

  String _title(Registry reg) {
    final country =
        reg.country(_destination!)?.nameIn(Localizations.localeOf(context)) ??
        _destination!;
    final place = _place.text.trim();
    return place.isEmpty ? country : '$place, $country';
  }

  /// One save at a time: a second tap while saving does nothing, so a trip
  /// is never created twice and no second screen is closed.
  bool _busy = false;

  Future<void> _save(Registry reg) async {
    if (_busy) return;
    if (_destination == null) {
      setState(() => _showDestinationError = true);
      return;
    }
    // Focus leaves the page while it saves; it comes back if the page stays.
    final focused = FocusManager.instance.primaryFocus;
    setState(() => _busy = true);
    try {
      await _saveOnce(reg);
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        refocusAfterWait(this, focused);
      }
    }
  }

  Future<void> _saveOnce(Registry reg) async {
    final book = TripScope.of(context);
    final actions = ActionScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).saveFailed;
    try {
      await _store(book, actions, reg);
      if (widget.tripId == null) {
        unawaited(book.clearDraft().then((_) {}, onError: (_) {}));
      }
    } on StorageRefused {
      // The book kept its previous state; the editor stays open to retry.
      messenger.showSnackBar(SnackBar(content: Text(failed)));
      return;
    }
    closeOwnPage(this);
  }

  /// The trip this editor created, if its page could not close at once: a
  /// second Save changes that trip instead of making another.
  String? _createdId;

  Future<void> _store(
    TripBook book,
    ActionRegistry actions,
    Registry reg,
  ) async {
    if (_travelerIds.isEmpty) _travelerIds.add((await book.ensureSelf()).id);
    final local =
        _localLanguage ?? reg.country(_destination!)?.languages.firstOrNull;
    final created = _createdId;
    final tripId =
        widget.tripId ??
        (created != null && book.trip(created) != null ? created : null);
    if (tripId == null) {
      final result = await actions.perform('trip.create', {
        'title': _title(reg),
        'destination': _destination!,
        'place': _place.text,
        'start': _start?.toString(),
        'end': _end?.toString(),
        'travelerIds': _travelerIds.toList(),
        'replyLanguage': _replyLanguage,
        'localLanguage': local,
      });
      _createdId = result.facts['id']! as String;
    } else {
      await actions.perform('trip.update', {
        'tripId': tripId,
        'title': _title(reg),
        'destination': _destination!,
        'place': _place.text.trim().isEmpty ? null : _place.text.trim(),
        'start': _start?.toString(),
        'end': _end?.toString(),
        'travelerIds': _travelerIds.toList(),
        'replyLanguage': _replyLanguage,
        'localLanguage': local,
      });
    }
  }

  Future<void> _pickDates() async {
    if (_busy) return;
    final now = DateTime.now();
    doneTyping();

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3, 12, 31),
      initialDateRange: _start == null
          ? null
          : DateTimeRange(
              start: DateTime(_start!.year, _start!.month, _start!.day),
              end: DateTime(_end!.year, _end!.month, _end!.day),
            ),
    );
    if (picked == null) return;
    setState(() {
      _start = CalendarDate.fromDateTime(picked.start);
      _end = CalendarDate.fromDateTime(picked.end);
    });
  }

  Future<void> _addTraveler() async {
    if (_busy) return;
    final created = await showDialog<Traveler>(
      context: context,
      builder: (_) => const AddTravelerDialog(),
    );
    if (created != null) setState(() => _travelerIds.add(created.id));
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final book = TripScope.of(context);
    final actions = ActionScope.of(context);
    final trip = book.trip(widget.tripId!)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.tripDeleteConfirm(trip.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('confirm-delete'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.actionDelete),
          ),
        ],
      ),
    );
    if (ok != true || !mounted || _busy) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await actions.perform('trip.delete', {'tripId': trip.id});
    } on ArgumentError {
      // Already gone (deleted elsewhere meanwhile): nothing left to delete.
    } on StorageRefused {
      messenger.showSnackBar(SnackBar(content: Text(l.saveFailed)));
      return;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    closeOwnPage(this);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = TripScope.of(context);
    final ml = MaterialLocalizations.of(context);
    // While saving or deleting the page does not close, by the back gesture
    // or by a screen Lina opens (UX-01).
    // Nothing on it can be used meanwhile either: a picker or dialog opened
    // mid-save would keep the page from closing once it is saved.
    // Keeps the new trip's fields after every change (ACC-04).
    WidgetsBinding.instance.addPostFrameCallback((_) => _keepDraft());
    return PopScope(
      canPop: !_busy,
      // Left on purpose (back): the half-typed trip is not kept.
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && widget.tripId == null) {
          _lastDraft = '';
          unawaited(book.clearDraft().then((_) {}, onError: (_) {}));
        }
      },
      child: IgnorePointer(
        ignoring: _busy,
        // Nor by keyboard: focus leaves the page while it saves.
        child: ExcludeFocus(
          excluding: _busy,
          child: Scaffold(
            appBar: AppBar(
              title: PageTitle(widget.tripId == null ? l.tripNew : l.tripEdit),
              actions: [
                if (widget.tripId != null)
                  IconButton(
                    key: const Key('trip-delete'),
                    tooltip: l.tripDelete,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _busy ? null : _delete,
                  ),
              ],
            ),
            body: PageColumn(
              child: FutureBuilder<Registry>(
                future: _registry,
                builder: (context, snap) {
                  if (!snap.hasData) {
                    return snap.hasError
                        ? Center(child: Text(l.coverageLoadError))
                        : const Center(child: CircularProgressIndicator());
                  }
                  final reg = snap.data!;
                  final country = _destination == null
                      ? null
                      : reg.country(_destination!);
                  final localOptions = <String>{
                    ...?country?.languages,
                    'en',
                  }.toList();
                  final localValue = _localLanguage ?? localOptions.first;
                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (_fromDraft) ...[
                        TbNotice(
                          message: l.tripDraftRestored,
                          tone: TbNoticeTone.info,
                          icon: Icons.history,
                          messageKey: const Key('trip-draft-notice'),
                          actionLabel: l.tripDraftStartOver,
                          actionIcon: Icons.restart_alt,
                          actionKey: const Key('trip-draft-start-over'),
                          onAction: _startOver,
                        ),
                        const SizedBox(height: TbSpace.card),
                      ],
                      Text(
                        l.tripDestination,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 4),
                      OutlinedButton.icon(
                        key: const Key('trip-destination'),
                        icon: const Icon(Icons.public),
                        label: Text(
                          country?.nameIn(Localizations.localeOf(context)) ??
                              l.tripDestinationPick,
                        ),
                        onPressed: () async {
                          final iso2 = await Navigator.of(context).push<String>(
                            MaterialPageRoute(
                              builder: (_) =>
                                  CountryPickerScreen(registry: reg),
                            ),
                          );
                          if (iso2 != null) {
                            setState(() {
                              _destination = iso2;
                              _localLanguage = null;
                              _showDestinationError = false;
                            });
                          }
                        },
                      ),
                      if (_showDestinationError)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            l.tripNeedsDestination,
                            key: const Key('trip-destination-error'),
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                      TbLabelled(
                        label: l.tripPlace,
                        base: InputDecoration(
                          hintText: l.tripPlaceHint,
                          border: const OutlineInputBorder(),
                        ),
                        field: (d) => TextField(
                          key: const Key('trip-place'),
                          controller: _place,
                          decoration: d,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l.tripDates,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(
                        _start == null
                            ? l.tripDatesNotSet
                            : l.tripDatesRange(
                                ml.formatMediumDate(_start!.toUtcDateTime()),
                                ml.formatMediumDate(_end!.toUtcDateTime()),
                              ),
                        key: const Key('trip-dates'),
                      ),
                      Wrap(
                        spacing: 8,
                        children: [
                          TextButton.icon(
                            key: const Key('trip-choose-dates'),
                            icon: const Icon(Icons.date_range),
                            label: Text(l.tripChooseDates),
                            onPressed: _pickDates,
                          ),
                          if (_start != null)
                            TextButton(
                              onPressed: () =>
                                  setState(() => _start = _end = null),
                              child: Text(l.tripClearDates),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l.tripTravelers,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          for (final t in book.travelers)
                            FilterChip(
                              key: Key('traveler-${t.id}'),
                              label: Text(travelerName(l, t)),
                              selected: _travelerIds.contains(t.id),
                              onSelected: (on) => setState(
                                () => on
                                    ? _travelerIds.add(t.id)
                                    : _travelerIds.remove(t.id),
                              ),
                            ),
                        ],
                      ),
                      // A text button, not a chip: its label wraps instead of
                      // being cut off at large text sizes.
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          key: const Key('traveler-add'),
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          icon: const Icon(Icons.person_add_alt),
                          label: Text(l.travelerAdd),
                          onPressed: _addTraveler,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TbLabelled(
                        label: l.tripReplyLanguage,
                        dropdown: true,
                        base: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                        field: (d) => DropdownButtonFormField<String>(
                          key: const Key('trip-reply-language'),
                          isExpanded: true,
                          itemHeight: null,
                          isDense: false,
                          initialValue: _replyLanguage ?? '',
                          decoration: tbDropDecoration(context, d),
                          items: [
                            DropdownMenuItem(
                              value: '',
                              child: TbChoice(l.languageSameAsApp),
                            ),
                            for (final u in kUiLocales)
                              DropdownMenuItem(
                                value: u.tag,
                                child: TbChoice(u.nativeName),
                              ),
                            // Lina also speaks the other languages Gemini Live
                            // lists, though the screens stay in the app's.
                            for (final e in interpreterLanguages.entries)
                              if (!_uiBases.contains(e.key))
                                DropdownMenuItem(
                                  value: e.key,
                                  child: TbChoice(e.value),
                                ),
                            // A value saved by a newer version stays shown.
                            if (_replyLanguage case final r?
                                when !kUiLocales.any((u) => u.tag == r) &&
                                    !interpreterLanguages.containsKey(r))
                              DropdownMenuItem(value: r, child: TbChoice(r)),
                          ],
                          onChanged: (v) => setState(
                            () => _replyLanguage = (v == null || v.isEmpty)
                                ? null
                                : v,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TbLabelled(
                        label: l.tripLocalLanguage,
                        dropdown: true,
                        base: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                        field: (d) => DropdownButtonFormField<String>(
                          key: ValueKey('trip-local-language-$_destination'),
                          isExpanded: true,
                          itemHeight: null,
                          isDense: false,
                          initialValue: localValue,
                          decoration: tbDropDecoration(context, d),
                          items: [
                            for (final tag in localOptions)
                              DropdownMenuItem(
                                value: tag,
                                child: TbChoice(reg.language(tag)?.name ?? tag),
                              ),
                          ],
                          onChanged: (v) => setState(() => _localLanguage = v),
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        key: const Key('trip-save'),
                        icon: const Icon(Icons.check),
                        label: Text(l.tripSave),
                        onPressed: _busy ? null : () => _save(reg),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Adds a companion; refuses a name that cannot be told apart (ACC-05).
class AddTravelerDialog extends StatefulWidget {
  const AddTravelerDialog({super.key});

  @override
  State<AddTravelerDialog> createState() => _AddTravelerDialogState();
}

class _AddTravelerDialogState extends State<AddTravelerDialog> {
  final _name = TextEditingController();
  final _label = TextEditingController();
  bool _stepFree = false;
  bool _child = false;
  int _age = 8;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _label.dispose();
    super.dispose();
  }

  bool _busy = false;

  /// One add at a time: a second tap while adding does nothing, so the
  /// dialog is closed once and never the editor below it.
  Future<void> _submit() async {
    if (_busy || _name.text.trim().isEmpty) return;
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final book = TripScope.of(context);
      final result = await ActionScope.of(context).perform('trip.addTraveler', {
        'name': _name.text,
        'label': _label.text,
        'stepFree': _stepFree,
        if (_child) 'childAge': _age,
      });
      closeOwnPage(this, book.traveler(result.facts['id']! as String));
      return;
    } on DuplicateTravelerException {
      if (mounted) {
        setState(() => _error = l.travelerDuplicate(_name.text.trim()));
      }
    } on StorageRefused {
      if (mounted) setState(() => _error = l.saveFailed);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    // While adding, the dialog does not close (UX-01): closing it would take
    // the editor below with it.
    return PopScope(
      canPop: !_busy,
      child: AlertDialog(
        title: Text(l.travelerAdd),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const Key('traveler-name'),
                controller: _name,
                autofocus: true,
                decoration: InputDecoration(labelText: l.travelerName),
              ),
              TextField(
                key: const Key('traveler-label'),
                controller: _label,
                decoration: InputDecoration(
                  labelText: l.travelerLabel,
                  hintText: l.travelerLabelHint,
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.travelerStepFree),
                value: _stepFree,
                onChanged: (v) => setState(() => _stepFree = v),
              ),
              // Hotels and airlines price children by age.
              SwitchListTile(
                key: const Key('traveler-child'),
                contentPadding: EdgeInsets.zero,
                title: Text(l.travelerChild),
                value: _child,
                onChanged: (v) => setState(() => _child = v),
              ),
              if (_child)
                DropdownButtonFormField<int>(
                  key: const Key('traveler-age'),
                  initialValue: _age,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l.travelerChildAge),
                  items: [
                    for (var a = 0; a <= 17; a++)
                      DropdownMenuItem(
                        value: a,
                        child: Text(l.travelerAgeYears(a)),
                      ),
                  ],
                  onChanged: (v) => setState(() => _age = v ?? _age),
                ),
              if (_error != null)
                Text(
                  _error!,
                  key: const Key('traveler-error'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _busy ? null : () => Navigator.of(context).pop(),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('traveler-save'),
            onPressed: _busy ? null : _submit,
            child: Text(l.actionSave),
          ),
        ],
      ),
    );
  }
}

/// The base codes of the app's own languages ("zh_Hant" -> "zh").
final _uiBases = {
  for (final u in kUiLocales) u.tag.split(RegExp('[-_]')).first,
};
