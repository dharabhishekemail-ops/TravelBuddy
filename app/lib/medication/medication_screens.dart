import 'package:material_ui/material_ui.dart';
import 'package:timezone/timezone.dart' as tz;

import '../l10n/app_localizations.dart';
import '../registry/registry.dart';
import '../trips/models.dart';
import '../trips/trip_book.dart';
import 'medication.dart';
import 'medication_book.dart';

String _hm(BuildContext context, LocalTime t) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay(hour: t.hour, minute: t.minute),
      alwaysUse24HourFormat: true,
    );

/// Where to preview doses: the active trip's destination when it has a single
/// time zone (MED-02).  Null when there is no trip or the zone is ambiguous.
class _PreviewPlace {
  const _PreviewPlace(this.zone, this.name);
  final String zone;
  final String name;
}

Future<_PreviewPlace?> _previewPlace(BuildContext context) async {
  final trip = TripScope.of(context).active;
  if (trip == null) return null;
  final reg = await Registry.load();
  final c = reg.country(trip.destination);
  if (c == null || c.timezones.length != 1) return null;
  return _PreviewPlace(c.timezones.single, c.name);
}

/// The list of plans and the doses of the next 24 hours (MED-02, MED-03).
class MedicationListScreen extends StatefulWidget {
  const MedicationListScreen({super.key, this.clock = DateTime.now});

  /// Overridable for tests.
  final DateTime Function() clock;

  @override
  State<MedicationListScreen> createState() => _MedicationListScreenState();
}

class _MedicationListScreenState extends State<MedicationListScreen> {
  Future<_PreviewPlace?>? _preview;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preview ??= _previewPlace(context);
  }

  String _status(AppLocalizations l, DoseStatus s) => switch (s) {
    DoseStatus.upcoming => l.medStatusUpcoming,
    DoseStatus.due => l.medStatusDue,
    DoseStatus.snoozed => l.medStatusSnoozed,
    DoseStatus.taken => l.medStatusTaken,
    DoseStatus.dismissed => l.medStatusDismissed,
    DoseStatus.missed => l.medStatusMissed,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final now = widget.clock().toUtc();
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.medTitle)),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('med-add'),
        icon: const Icon(Icons.add),
        label: Text(l.medAdd),
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const MedicationEditorScreen(),
          ),
        ),
      ),
      body: FutureBuilder<_PreviewPlace?>(
        future: _preview,
        builder: (context, snap) {
          final preview = snap.data;
          final doses = book.upcoming(now);
          return ListView(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(l.medNotAdvice, key: const Key('med-not-advice')),
                ),
              ),
              SwitchListTile(
                key: const Key('med-show-names'),
                title: Text(l.medShowNames),
                subtitle: Text(l.medShowNamesHint),
                value: book.showNamesInNotifications,
                onChanged: book.setShowNames,
              ),
              if (doses.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
                  child: Text(l.medToday, style: theme.textTheme.titleSmall),
                ),
                for (final o in doses)
                  _DoseTile(
                    occurrence: o,
                    plan: book.plan(o.planId)!,
                    status: book.log.status(o, now),
                    statusText: _status(l, book.log.status(o, now)),
                    preview: preview,
                    now: now,
                  ),
              ],
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
                child: Text(l.medTitle, style: theme.textTheme.titleSmall),
              ),
              if (book.plans.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(l.medEmpty, key: const Key('med-empty')),
                ),
              for (final p in book.plans)
                Card(
                  child: ListTile(
                    key: Key('med-plan-${p.id}'),
                    title: Text(p.label),
                    subtitle: Text(
                      [
                        '${p.active.times.map((t) => _hm(context, t)).join(', ')} (${p.active.zone})',
                        p.isConfirmed ? l.medOn : l.medDraft,
                        if (p.replacementActive && p.replacement != null)
                          l.medTripScheduleActive,
                      ].join('\n'),
                    ),
                    isThreeLine: true,
                    trailing: Icon(
                      p.isConfirmed
                          ? Icons.notifications_active
                          : Icons.notifications_off,
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => p.isConfirmed
                            ? MedicationEditorScreen(planId: p.id)
                            : MedicationReviewScreen(planId: p.id),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _DoseTile extends StatelessWidget {
  const _DoseTile({
    required this.occurrence,
    required this.plan,
    required this.status,
    required this.statusText,
    required this.preview,
    required this.now,
  });

  final DoseOccurrence occurrence;
  final MedicationPlan plan;
  final DoseStatus status;
  final String statusText;
  final _PreviewPlace? preview;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final o = occurrence;
    final lines = <String>[
      '${_hm(context, o.localTime)} (${o.zone})',
      if (o.movedByClockChange) l.medClockChange,
    ];
    if (preview != null && preview!.zone != o.zone) {
      final v = viewIn(o, preview!.zone);
      final t = _hm(context, v.time);
      lines.add(switch (v.dayShift) {
        0 => l.medPreview(t, preview!.name),
        > 0 => l.medPreviewNextDay(t, preview!.name),
        _ => l.medPreviewPrevDay(t, preview!.name),
      });
    }
    final actionable =
        status == DoseStatus.due ||
        status == DoseStatus.snoozed ||
        status == DoseStatus.missed;
    return Card(
      key: Key('dose-${o.id}'),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(plan.label, style: Theme.of(context).textTheme.titleMedium),
            for (final line in lines) Text(line),
            Text(
              statusText,
              key: Key('dose-status-${o.id}'),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: status == DoseStatus.missed
                    ? Theme.of(context).colorScheme.error
                    : null,
              ),
            ),
            if (actionable)
              Wrap(
                spacing: 8,
                children: [
                  FilledButton(
                    key: Key('dose-taken-${o.id}'),
                    onPressed: () =>
                        book.record(DoseRecord(o.id, DoseAction.taken, now)),
                    child: Text(l.medTaken),
                  ),
                  if (status != DoseStatus.missed)
                    OutlinedButton(
                      key: Key('dose-snooze-${o.id}'),
                      onPressed: () => book.record(
                        DoseRecord(
                          o.id,
                          DoseAction.snoozed,
                          now,
                          snoozeUntil: now.add(const Duration(minutes: 10)),
                        ),
                      ),
                      child: Text(l.medSnooze),
                    ),
                  if (status != DoseStatus.missed)
                    TextButton(
                      key: Key('dose-dismiss-${o.id}'),
                      onPressed: () => book.record(
                        DoseRecord(o.id, DoseAction.dismissed, now),
                      ),
                      child: Text(l.medDismiss),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Edits a plan.  Saving keeps it a draft; reminders start only after the
/// read-back is confirmed (MED-01).
class MedicationEditorScreen extends StatefulWidget {
  const MedicationEditorScreen({super.key, this.planId, this.initialZone});

  final String? planId;

  /// For tests; otherwise the phone's zone is read.
  final String? initialZone;

  @override
  State<MedicationEditorScreen> createState() => _MedicationEditorScreenState();
}

class _MedicationEditorScreenState extends State<MedicationEditorScreen> {
  final _label = TextEditingController();
  final _instructions = TextEditingController();
  final _zone = TextEditingController();
  final _tripZone = TextEditingController();
  final List<LocalTime> _times = [];
  final List<LocalTime> _tripTimes = [];
  bool _useTrip = false;
  bool _init = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_init) return;
    _init = true;
    final p = widget.planId == null
        ? null
        : MedicationScope.of(context).plan(widget.planId!);
    if (p != null) {
      _label.text = p.label;
      _instructions.text = p.instructions;
      _zone.text = p.original.zone;
      _times.addAll(p.original.times);
      _useTrip = p.replacementActive && p.replacement != null;
      if (p.replacement != null) {
        _tripZone.text = p.replacement!.zone;
        _tripTimes.addAll(p.replacement!.times);
      }
    } else if (widget.initialZone != null) {
      _zone.text = widget.initialZone!;
    } else {
      phoneTimeZone().then((z) {
        if (mounted && _zone.text.isEmpty) setState(() => _zone.text = z);
      });
    }
  }

  @override
  void dispose() {
    _label.dispose();
    _instructions.dispose();
    _zone.dispose();
    _tripZone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final navigator = Navigator.of(context);
    String? error;
    if (_label.text.trim().isEmpty) {
      error = l.medNeedLabel;
    } else if (_times.isEmpty || (_useTrip && _tripTimes.isEmpty)) {
      error = l.medNeedTime;
    } else if (!isKnownZone(_zone.text.trim()) ||
        (_useTrip && !isKnownZone(_tripZone.text.trim()))) {
      error = l.medZoneInvalid;
    }
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    final original = DoseSchedule(zone: _zone.text.trim(), times: _times);
    final replacement = _useTrip
        ? DoseSchedule(zone: _tripZone.text.trim(), times: _tripTimes)
        : null;
    final existing = widget.planId == null ? null : book.plan(widget.planId!);
    final MedicationPlan plan;
    if (existing == null) {
      plan = MedicationPlan(
        id: book.newId(),
        label: _label.text.trim(),
        instructions: _instructions.text,
        original: original,
        replacement: replacement,
        replacementActive: _useTrip,
        startDate: CalendarDate.fromDateTime(DateTime.now()),
      );
    } else {
      plan = existing.edited(
        label: _label.text.trim(),
        instructions: _instructions.text,
        original: original,
        replacement: () => replacement ?? existing.replacement,
        replacementActive: _useTrip,
      );
    }
    await book.savePlan(plan);
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => MedicationReviewScreen(planId: plan.id),
      ),
    );
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final navigator = Navigator.of(context);
    final p = book.plan(widget.planId!)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.medDeleteConfirm(p.label)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('med-confirm-delete'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.actionDelete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await book.deletePlan(p.id);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final similar = similarLabels(
      _label.text,
      book.plans,
      exceptId: widget.planId,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l.medTitle),
        actions: [
          if (widget.planId != null)
            IconButton(
              key: const Key('med-delete'),
              tooltip: l.medDelete,
              icon: const Icon(Icons.delete_outline),
              onPressed: _delete,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            key: const Key('med-label'),
            controller: _label,
            decoration: InputDecoration(
              labelText: l.medLabel,
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          if (similar.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                l.medSimilar(similar.first.label),
                key: const Key('med-similar'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('med-instructions'),
            controller: _instructions,
            minLines: 2,
            maxLines: 6,
            decoration: InputDecoration(
              labelText: l.medInstructions,
              helperText: l.medInstructionsHint,
              helperMaxLines: 3,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          _ScheduleFields(
            zone: _zone,
            times: _times,
            onChanged: () => setState(() {}),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            key: const Key('med-use-trip'),
            contentPadding: EdgeInsets.zero,
            title: Text(l.medReplacement),
            subtitle: Text(l.medReplacementHint),
            value: _useTrip,
            onChanged: (v) => setState(() {
              _useTrip = v;
              if (v && _tripZone.text.isEmpty) _tripZone.text = _zone.text;
            }),
          ),
          if (_useTrip)
            _ScheduleFields(
              zone: _tripZone,
              times: _tripTimes,
              onChanged: () => setState(() {}),
              keyPrefix: 'trip-',
            ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _error!,
                key: const Key('med-error'),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton.icon(
            key: const Key('med-save'),
            icon: const Icon(Icons.fact_check_outlined),
            label: Text(l.medReview),
            onPressed: _save,
          ),
        ],
      ),
    );
  }
}

class _ScheduleFields extends StatelessWidget {
  const _ScheduleFields({
    required this.zone,
    required this.times,
    required this.onChanged,
    this.keyPrefix = '',
  });

  final TextEditingController zone;
  final List<LocalTime> times;
  final VoidCallback onChanged;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    ensureTimeZones();
    final zones = tz.timeZoneDatabase.locations.keys.toList()..sort();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.medTimes, style: Theme.of(context).textTheme.titleSmall),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final t in [...times]..sort())
              InputChip(
                key: Key('${keyPrefix}med-time-$t'),
                label: Text(_hm(context, t)),
                onDeleted: () {
                  times.remove(t);
                  onChanged();
                },
              ),
            ActionChip(
              key: Key('${keyPrefix}med-add-time'),
              avatar: const Icon(Icons.schedule),
              label: Text(l.medAddTime),
              onPressed: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: const TimeOfDay(hour: 8, minute: 0),
                );
                if (picked == null) return;
                final t = LocalTime(picked.hour, picked.minute);
                if (!times.contains(t)) times.add(t);
                onChanged();
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        Autocomplete<String>(
          key: Key('${keyPrefix}med-zone'),
          initialValue: TextEditingValue(text: zone.text),
          optionsBuilder: (v) {
            final q = v.text.toLowerCase().replaceAll(' ', '_');
            if (q.isEmpty) return const Iterable<String>.empty();
            return zones.where((z) => z.toLowerCase().contains(q)).take(20);
          },
          onSelected: (z) {
            zone.text = z;
            onChanged();
          },
          fieldViewBuilder: (context, controller, focus, onSubmit) {
            if (controller.text != zone.text && !focus.hasFocus) {
              controller.text = zone.text;
            }
            return TextField(
              key: Key('${keyPrefix}med-zone-field'),
              controller: controller,
              focusNode: focus,
              decoration: InputDecoration(
                labelText: l.medZone,
                border: const OutlineInputBorder(),
              ),
              onChanged: (v) => zone.text = v.trim(),
            );
          },
        ),
        if (keyPrefix.isEmpty)
          TextButton.icon(
            icon: const Icon(Icons.phone_android),
            label: Text(l.medUsePhoneZone),
            onPressed: () async {
              zone.text = await phoneTimeZone();
              onChanged();
            },
          ),
      ],
    );
  }
}

/// Reads the plan back exactly as entered; reminders start only on confirm
/// (MED-01).  Shows the destination-time preview when a trip is active.
class MedicationReviewScreen extends StatefulWidget {
  const MedicationReviewScreen({super.key, required this.planId});
  final String planId;

  @override
  State<MedicationReviewScreen> createState() => _MedicationReviewScreenState();
}

class _MedicationReviewScreenState extends State<MedicationReviewScreen> {
  Future<_PreviewPlace?>? _preview;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preview ??= _previewPlace(context);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final p = book.plan(widget.planId);
    if (p == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    Widget schedule(DoseSchedule s) => Text(
      '${s.times.map((t) => _hm(context, t)).join(', ')} (${s.zone})',
      style: theme.textTheme.titleMedium,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.medReview)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l.medReviewIntro, key: const Key('med-review-intro')),
          const Divider(height: 24),
          Text(l.medLabel, style: theme.textTheme.labelLarge),
          Text(
            p.label,
            key: const Key('med-review-label'),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(l.medInstructions, style: theme.textTheme.labelLarge),
          Text(
            p.instructions.isEmpty ? '—' : p.instructions,
            key: const Key('med-review-instructions'),
          ),
          const SizedBox(height: 12),
          Text(l.medTimes, style: theme.textTheme.labelLarge),
          schedule(p.original),
          if (p.replacementActive && p.replacement != null) ...[
            const SizedBox(height: 8),
            Text(l.medTripScheduleActive, style: theme.textTheme.labelLarge),
            schedule(p.replacement!),
          ],
          FutureBuilder<_PreviewPlace?>(
            future: _preview,
            builder: (context, snap) {
              final place = snap.data;
              if (place == null || place.zone == p.active.zone) {
                return const SizedBox.shrink();
              }
              final today = DateTime.now().toUtc();
              final preview = occurrences(
                p.confirmed(today),
                today,
                today.add(const Duration(days: 1)),
              );
              return Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final o in preview)
                      Builder(
                        builder: (context) {
                          final v = viewIn(o, place.zone);
                          final t = _hm(context, v.time);
                          return Text(
                            '${_hm(context, o.localTime)}: ${switch (v.dayShift) {
                              0 => l.medPreview(t, place.name),
                              > 0 => l.medPreviewNextDay(t, place.name),
                              _ => l.medPreviewPrevDay(t, place.name),
                            }}',
                          );
                        },
                      ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            key: const Key('med-confirm'),
            icon: const Icon(Icons.notifications_active),
            label: Text(l.medConfirm),
            onPressed: () async {
              final navigator = Navigator.of(context);
              await book.confirm(p.id, DateTime.now().toUtc());
              navigator.pop();
            },
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            key: const Key('med-change'),
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => MedicationEditorScreen(planId: p.id),
              ),
            ),
            child: Text(l.medChange),
          ),
        ],
      ),
    );
  }
}
