import 'dart:async';

import '../core/done_typing.dart';

import 'package:material_ui/material_ui.dart';
import 'package:timezone/timezone.dart' as tz;

import '../theme/tb_field.dart';
import '../theme/tb_fit.dart';
import '../theme/tb_layout.dart';
import '../core/busy_page.dart';
import '../core/stored_changes.dart';
import '../l10n/app_localizations.dart';
import '../widgets/run_safely.dart';
import '../notifications/reminder_platform.dart';
import '../screens/privacy_screen.dart' show openPhoneSettings;
import '../registry/registry.dart';
import '../trips/trip_book.dart';
import 'medication.dart';
import 'medication_book.dart';
import '../theme/tb_theme.dart';
import '../core/action_registry.dart';
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import '../widgets/tb_page.dart';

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
  if (!context.mounted) return null;
  return _PreviewPlace(
    c.timezones.single,
    c.nameIn(Localizations.localeOf(context)),
  );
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
  String? _previewTrip;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    // Statuses move with time: due, then missed; snoozes end (MED-03).
    _tick = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final trip = TripScope.of(context).active?.id;
    if (_preview == null || trip != _previewTrip) {
      _previewTrip = trip;
      _preview = _previewPlace(context);
    }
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
      appBar: AppBar(title: PageTitle(l.medTitle)),
      bottomNavigationBar: TbBottomAction(
        buttonKey: const Key('med-add'),
        icon: Icons.add,
        label: l.medAdd,
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const MedicationEditorScreen(),
          ),
        ),
      ),
      body: PageColumn(
        child: FutureBuilder<_PreviewPlace?>(
          future: _preview,
          builder: (context, snap) {
            final preview = snap.data;
            final doses = book.upcoming(now);

            return ListView(
              padding: kPagePadding,
              children: [
                // Not medical advice: always first, in the page's own words.
                TbNotice(
                  message: l.medNotAdvice,
                  messageKey: const Key('med-not-advice'),
                  tone: TbNoticeTone.info,
                  icon: Icons.medical_information_outlined,
                ),
                if (book.recoveredFromCorruption || book.hasSetAside) ...[
                  const SizedBox(height: TbSpace.gap),
                  TbNotice(
                    message: l.medRecovered,
                    messageKey: const Key('med-recovered'),
                    tone: TbNoticeTone.error,
                    actionLabel: book.hasSetAside ? l.setAsideDelete : null,
                    actionIcon: Icons.delete_outline,
                    actionKey: const Key('med-discard-set-aside'),
                    onAction: () => runSafely(
                      context,
                      () =>
                          ActionScope.of(context)
                              .perform('medicine.discardSetAside', const {}),
                    ),
                  ),
                ],
                if (book.plans.any((p) => p.isConfirmed) &&
                    book.delivery != ReminderDelivery.onTime) ...[
                  const SizedBox(height: TbSpace.gap),
                  // MED-05: the status says what to do, and the button does
                  // it.  Back in the app, reminders are checked again
                  // (app.dart, on resume).
                  TbNotice(
                    message: switch (book.delivery) {
                      ReminderDelivery.off => l.medDeliveryOff,
                      ReminderDelivery.mayBeLate => l.medDeliveryLate,
                      _ => l.medDeliveryNotAsked,
                    },
                    messageKey: const Key('med-delivery'),
                    icon: Icons.notifications_paused_outlined,
                    actionLabel:
                        book.delivery == ReminderDelivery.off ||
                            book.delivery == ReminderDelivery.mayBeLate
                        ? l.privacyOpenSettings
                        : null,
                    actionIcon: Icons.settings_outlined,
                    actionKey: const Key('med-open-settings'),
                    onAction: () => openPhoneSettings(),
                  ),
                ],
                const SizedBox(height: TbSpace.gap),
                TbRowGroup(
                  children: [
                    TbSwitchRow(
                      key: const Key('med-show-names'),
                      icon: Icons.lock_outline,
                      title: l.medShowNames,
                      subtitle: l.medShowNamesHint,
                      value: book.showNamesInNotifications,
                      onChanged: (v) => runSafely(
                        context,
                        () =>
                            ActionScope.of(context)
                                .perform('medicine.showNames', {'show': v}),
                      ),
                    ),
                  ],
                ),
                if (book.scheduledUntil case final until?)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
                    child: Text(
                      l.medScheduledUntil(
                        MaterialLocalizations.of(context)
                            .formatMediumDate(until.toLocal()),
                      ),
                      key: const Key('med-scheduled-until'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                if (doses.isNotEmpty) ...[
                  const SizedBox(height: TbSpace.section),
                  TbSectionLabel(l.medToday),
                  for (final o in doses)
                    _DoseTile(
                      occurrence: o,
                      plan: book.plan(o.planId)!,
                      status: book.log.status(o, now),
                      statusText: _status(l, book.log.status(o, now)),
                      preview: preview,
                      clock: widget.clock,
                    ),
                ],
                const SizedBox(height: TbSpace.section),
                if (book.plans.isEmpty)
                  TbEmptyState(
                    key: const Key('med-empty'),
                    icon: Icons.medication_outlined,
                    title: l.medEmpty,
                    body: l.medSubtitle,
                  )
                else ...[
                  TbSectionLabel(l.medYourPlans),
                  TbRowGroup(
                    children: [
                      for (final p in book.plans)
                        TbRow(
                          key: Key('med-plan-${p.id}'),
                          icon: p.isConfirmed && book.hasPhoneReminders(p.id)
                              ? Icons.notifications_active_outlined
                              : Icons.notifications_off_outlined,
                          iconColor:
                              p.isConfirmed && book.hasPhoneReminders(p.id)
                              ? null
                              : theme.colorScheme.onSurfaceVariant,
                          title: p.label,
                          subtitle: [
                            '${p.active.times.map((t) => _hm(context, t)).join(', ')} (${p.active.zone})',
                            !p.isConfirmed
                                ? l.medDraft
                                : book.hasPhoneReminders(p.id)
                                ? l.medOn
                                : l.medConfirmedInAppOnly,
                            if (p.replacementActive && p.replacement != null)
                              l.medTripScheduleActive,
                          ].join('\n'),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => p.isConfirmed
                                  ? MedicationEditorScreen(planId: p.id)
                                  : MedicationReviewScreen(planId: p.id),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            );
          },
        ),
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
    required this.clock,
  });

  final DoseOccurrence occurrence;
  final MedicationPlan plan;
  final DoseStatus status;
  final String statusText;
  final _PreviewPlace? preview;

  /// Read at the moment of each tap, never cached (a late snooze must not
  /// be saved already expired).
  final DateTime Function() clock;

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
    // A dose may be marked taken up to an hour early, which also cancels its
    // phone reminder; snooze and dismiss only once it is due.
    final soon =
        status == DoseStatus.upcoming &&
        o.instant.difference(clock().toUtc()) <= const Duration(minutes: 60);
    // A dismissed dose can still be marked taken if the traveler took it.
    final takenOnly = soon || status == DoseStatus.dismissed;
    final actionable =
        status == DoseStatus.due ||
        status == DoseStatus.snoozed ||
        status == DoseStatus.missed ||
        takenOnly;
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
              style: weighted(const TextStyle(), FontWeight.w600).copyWith(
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
                    onPressed: () => runSafely(
                      context,
                      () => ActionScope.of(context).perform('medicine.dose', {
                        'occurrenceId': o.id,
                        'action': 'taken',
                      }, now: clock()),
                    ),
                    child: Text(l.medTaken),
                  ),
                  // Snooze only where it rings again: the phone has not
                  // turned reminders off, and the dose is not of a draft or
                  // of a schedule switched away from.  A confirmed plan was
                  // asked for permission, so "not asked" here means the phone
                  // gave no answer (iOS cold start), not a refusal.
                  if (status != DoseStatus.missed &&
                      !takenOnly &&
                      book.delivery != ReminderDelivery.off &&
                      book.canRemindAgain(o.id))
                    OutlinedButton(
                      key: Key('dose-snooze-${o.id}'),
                      onPressed: () {
                        runSafely(
                          context,
                          () => ActionScope.of(context).perform(
                            'medicine.dose',
                            {'occurrenceId': o.id, 'action': 'snoozed'},
                            now: clock(),
                          ),
                        );
                      },
                      child: Text(l.medSnooze),
                    ),
                  if (status != DoseStatus.missed && !takenOnly)
                    TextButton(
                      key: Key('dose-dismiss-${o.id}'),
                      onPressed: () => runSafely(
                        context,
                        () => ActionScope.of(context).perform('medicine.dose', {
                          'occurrenceId': o.id,
                          'action': 'dismissed',
                        }, now: clock()),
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
  const MedicationEditorScreen({
    super.key,
    this.planId,
    this.initialZone,
    this.phoneZone = phoneTimeZone,
  });

  final String? planId;

  /// For tests; otherwise the phone's zone is read.
  final String? initialZone;

  /// Reads the phone's IANA zone; replaceable in tests.
  final Future<String> Function() phoneZone;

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
  bool _busy = false;

  /// The plan this editor stored, if its page could not be replaced at
  /// once: a second save changes that plan instead of storing another.
  String? _savedId;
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
      widget.phoneZone().then((z) {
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

  /// One save at a time: a second tap while saving does nothing, so a plan
  /// is never stored twice.
  Future<void> _save() async {
    if (_busy) return;
    // A form error is shown at once, without leaving the field being edited.
    final error = _formError();
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    // Focus leaves the page while it saves; it comes back if the page stays.
    final focused = FocusManager.instance.primaryFocus;
    setState(() => _busy = true);
    try {
      await _saveOnce();
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        refocusAfterWait(this, focused);
      }
    }
  }

  String? _formError() {
    final l = AppLocalizations.of(context);
    if (_label.text.trim().isEmpty) return l.medNeedLabel;
    if (_times.isEmpty || (_useTrip && _tripTimes.isEmpty)) {
      return l.medNeedTime;
    }
    if (!isKnownZone(_zone.text.trim()) ||
        (_useTrip && !isKnownZone(_tripZone.text.trim()))) {
      return l.medZoneInvalid;
    }
    return null;
  }

  Future<void> _saveOnce() async {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final original = DoseSchedule(zone: _zone.text.trim(), times: _times);
    final replacement = _useTrip
        ? DoseSchedule(zone: _tripZone.text.trim(), times: _tripTimes)
        : null;
    final id = widget.planId ?? _savedId;
    final existing = id == null ? null : book.plan(id);
    if (existing != null &&
        existing.isConfirmed &&
        existing.label == _label.text.trim() &&
        existing.instructions == _instructions.text &&
        MedicationPlan.scheduleKey(existing.original) ==
            MedicationPlan.scheduleKey(original) &&
        existing.replacementActive == _useTrip &&
        (!_useTrip ||
            MedicationPlan.scheduleKey(existing.replacement!) ==
                MedicationPlan.scheduleKey(replacement!))) {
      // Nothing changed: the plan stays confirmed and reminders stay on.
      closeOwnPage(this);
      return;
    }
    final MedicationPlan plan;
    if (existing == null) {
      plan = MedicationPlan(
        id: book.newId(),
        label: _label.text.trim(),
        instructions: _instructions.text,
        original: original,
        replacement: replacement,
        replacementActive: _useTrip,
        // The earlier of the two zones' dates, so no first-day dose of the
        // active schedule is lost; activeSince keeps out past doses.
        startDate: startDateFor([
          original,
          ?replacement,
        ], DateTime.now().toUtc()),
      );
    } else {
      final fresh = startDateFor([
        original,
        ?replacement,
      ], DateTime.now().toUtc());
      plan = existing.edited(
        // Never later than before: a newly added western zone keeps today's
        // doses; activeSince keeps out doses in the past.
        startDate: fresh < existing.startDate ? fresh : existing.startDate,
        label: _label.text.trim(),
        instructions: _instructions.text,
        original: original,
        replacement: () => replacement ?? existing.replacement,
        replacementActive: _useTrip,
      );
    }
    // Recorded before the wait: the book shows the stored plan before
    // savePlan returns, and the similar-medicine note must skip it then too.
    final before = _savedId;
    _savedId = plan.id;
    try {
      await book.savePlan(plan);
    } on StorageRefused {
      _savedId = before;
      if (mounted) setState(() => _error = l.saveFailed);
      return;
    }
    // Only this page is replaced, and only while it is the one on top.
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => MedicationReviewScreen(planId: plan.id),
      ),
    );
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final actions = ActionScope.of(context);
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
    if (ok != true || !mounted || _busy) return;
    setState(() => _busy = true);
    try {
      await actions.perform('medicine.delete', {'planId': p.id});
    } on ArgumentError {
      // Already gone (deleted elsewhere meanwhile): nothing left to delete.
    } on StorageRefused {
      if (mounted) setState(() => _error = l.saveFailed);
      return;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    closeOwnPage(this);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final similar = similarLabels(
      _label.text,
      book.plans,
      // Never the plan this editor itself stored.
      exceptId: widget.planId ?? _savedId,
    );
    // While saving or deleting the page does not close, by the back gesture
    // or by a screen Lina opens (UX-01).
    // Nothing on it can be used meanwhile either: a picker or dialog opened
    // mid-save would keep the page from closing once it is saved.
    return PopScope(
      canPop: !_busy,
      child: IgnorePointer(
        ignoring: _busy,
        // Nor by keyboard: focus leaves the page while it saves.
        child: ExcludeFocus(
          excluding: _busy,
          child: Scaffold(
            appBar: AppBar(
              title: PageTitle(l.medTitle),
              actions: [
                if (widget.planId != null)
                  IconButton(
                    key: const Key('med-delete'),
                    tooltip: l.medDelete,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _busy ? null : _delete,
                  ),
              ],
            ),
            body: PageColumn(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TbLabelled(
                    label: l.medLabel,
                    base: const InputDecoration(border: OutlineInputBorder()),
                    field: (d) => TextField(
                      key: const Key('med-label'),
                      controller: _label,
                      decoration: d,
                      // The name must be read back whole ("…modified-release
                      // tablets"), so it wraps instead of scrolling out of
                      // sight; Enter still moves on, it never adds a line.
                      minLines: 1,
                      maxLines: 3,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (similar.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        l.medSimilar(similar.first.label),
                        key: const Key('med-similar'),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: 12),
                  TbLabelled(
                    label: l.medInstructions,
                    base: InputDecoration(
                      helperText: l.medInstructionsHint,
                      border: const OutlineInputBorder(),
                    ),
                    field: (d) => TextField(
                      key: const Key('med-instructions'),
                      controller: _instructions,
                      minLines: 2,
                      maxLines: 6,
                      decoration: d,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ScheduleFields(
                    zone: _zone,
                    times: _times,
                    onChanged: () => setState(() {}),
                    phoneZone: widget.phoneZone,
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
                      if (v && _tripZone.text.isEmpty) {
                        _tripZone.text = _zone.text;
                      }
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
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    key: const Key('med-save'),
                    icon: const Icon(Icons.fact_check_outlined),
                    label: Text(l.medReview),
                    onPressed: _busy ? null : _save,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScheduleFields extends StatefulWidget {
  const _ScheduleFields({
    required this.zone,
    required this.times,
    required this.onChanged,
    this.keyPrefix = '',
    this.phoneZone = phoneTimeZone,
  });

  final TextEditingController zone;
  final List<LocalTime> times;
  final VoidCallback onChanged;
  final String keyPrefix;
  final Future<String> Function() phoneZone;

  @override
  State<_ScheduleFields> createState() => _ScheduleFieldsState();
}

class _ScheduleFieldsState extends State<_ScheduleFields> {
  TextEditingController? _field;

  /// Sets the zone in the stored value and in the visible field, so the two
  /// can never disagree.
  FocusNode? _zoneFocus;

  void _setZone(String z) {
    widget.zone.text = z;
    _field?.text = z;
    // The field itself lets go, so closing a dialog later (the time picker)
    // does not give it focus back and open its list and the keyboard again.
    _zoneFocus?.unfocus();
    FocusScope.of(context).unfocus();
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final times = widget.times;
    final keyPrefix = widget.keyPrefix;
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
                  widget.onChanged();
                },
              ),
            ActionChip(
              key: Key('${keyPrefix}med-add-time'),
              avatar: const Icon(Icons.schedule),
              label: TbChipLabel(
                l.medAddTime,
                maxWidth: tbChipRowWidth(context),
                avatar: true,
              ),
              onPressed: () async {
                doneTyping();

                final picked = await showTimePicker(
                  context: context,
                  initialTime: const TimeOfDay(hour: 8, minute: 0),
                );
                if (picked == null || !mounted) return;
                final t = LocalTime(picked.hour, picked.minute);
                if (!times.contains(t)) times.add(t);
                widget.onChanged();
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        Autocomplete<String>(
          key: Key('${keyPrefix}med-zone'),
          initialValue: TextEditingValue(text: widget.zone.text),
          optionsBuilder: (v) {
            final q = v.text.toLowerCase().replaceAll(' ', '_');
            if (q.isEmpty) return const Iterable<String>.empty();
            return zones.where((z) => z.toLowerCase().contains(q)).take(20);
          },
          onSelected: _setZone,
          fieldViewBuilder: (context, controller, focus, onSubmit) {
            _field = controller;
            _zoneFocus = focus;
            if (controller.text != widget.zone.text && !focus.hasFocus) {
              controller.text = widget.zone.text;
            }
            return TbLabelled(
              label: l.medZone,
              base: const InputDecoration(border: OutlineInputBorder()),
              field: (d) => TextField(
                key: Key('${keyPrefix}med-zone-field'),
                controller: controller,
                focusNode: focus,
                decoration: d,
                onChanged: (v) => widget.zone.text = v.trim(),
              ),
            );
          },
        ),
        if (keyPrefix.isEmpty)
          TextButton.icon(
            key: const Key('med-phone-zone'),
            icon: const Icon(Icons.phone_android),
            label: Text(l.medUsePhoneZone),
            onPressed: () async {
              final z = await widget.phoneZone();
              if (!mounted) return;
              _setZone(z);
            },
          ),
      ],
    );
  }
}

/// Reads the plan back exactly as entered; reminders start only on confirm
/// (MED-01).  Shows the destination-time preview when a trip is active.
class MedicationReviewScreen extends StatefulWidget {
  const MedicationReviewScreen({
    super.key,
    required this.planId,
    this.clock = DateTime.now,
  });
  final String planId;

  /// Overridable for tests.
  final DateTime Function() clock;

  @override
  State<MedicationReviewScreen> createState() => _MedicationReviewScreenState();
}

class _MedicationReviewScreenState extends State<MedicationReviewScreen> {
  Future<_PreviewPlace?>? _preview;
  String? _previewTrip;
  bool _busy = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final trip = TripScope.of(context).active?.id;
    if (_preview == null || trip != _previewTrip) {
      _previewTrip = trip;
      _preview = _previewPlace(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = MedicationScope.of(context);
    final actions = ActionScope.of(context);
    final p = book.plan(widget.planId);
    if (p == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    Widget schedule(DoseSchedule s) => Text(
      '${s.times.map((t) => _hm(context, t)).join(', ')} (${s.zone})',
      style: theme.textTheme.titleMedium,
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.medReview)),
      body: PageColumn(
        child: ListView(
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
                final today = widget.clock().toUtc();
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
            const SizedBox(height: 16),
            // MED-02: confirming or switching a schedule is never silent; the
            // traveler sees what comes next and what was last taken.
            Text(l.medNextDoses, style: theme.textTheme.labelLarge),
            for (final o in occurrences(
              p.confirmed(widget.clock().toUtc()),
              widget.clock().toUtc(),
              widget.clock().toUtc().add(const Duration(days: 2)),
            ).take(3))
              Text(
                '${MaterialLocalizations.of(context).formatMediumDate(o.localDate.toUtcDateTime())}, '
                '${_hm(context, o.localTime)} (${o.zone})',
                key: Key('med-next-${o.id}'),
              ),
            if (_switchWarning(book, p, widget.clock().toUtc())
                case final takenAt?)
              Card(
                color: theme.colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    l.medSwitchWarning(
                      '${MaterialLocalizations.of(context).formatMediumDate(takenAt.toLocal())}, '
                      '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(takenAt.toLocal()), alwaysUse24HourFormat: true)}',
                    ),
                    key: const Key('med-switch-warning'),
                  ),
                ),
              ),
            if (book.lastTaken(p.id) case final last?)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.medLastTaken(
                    '${MaterialLocalizations.of(context).formatMediumDate(last.at.toLocal())}, '
                    '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(last.at.toLocal()), alwaysUse24HourFormat: true)}',
                  ),
                  key: const Key('med-last-taken'),
                ),
              ),
            const SizedBox(height: 24),
            FilledButton.icon(
              key: const Key('med-confirm'),
              icon: const Icon(Icons.notifications_active),
              label: Text(l.medConfirm),
              onPressed: _busy
                  ? null
                  : () async {
                      setState(() => _busy = true);
                      final messenger = ScaffoldMessenger.of(context);
                      final failed = l.saveFailed;
                      var close = false;
                      try {
                        await actions.perform('medicine.confirm', {
                          'planId': p.id,
                        }, now: widget.clock());
                        close = true;
                      } on StorageRefused {
                        messenger.showSnackBar(SnackBar(content: Text(failed)));
                      } on ArgumentError {
                        // The plan was deleted meanwhile: nothing is left to
                        // confirm, so this screen closes.
                        close = book.plan(p.id) == null;
                        if (!close) rethrow;
                      } finally {
                        if (mounted) setState(() => _busy = false);
                      }
                      // Only this screen is closed, and only while it is shown.
                      if (close &&
                          mounted &&
                          (ModalRoute.of(this.context)?.isCurrent ?? false)) {
                        Navigator.of(this.context).pop();
                      }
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
      ),
    );
  }
}

/// When the first dose of the schedule being confirmed falls within a day of
/// the last dose marked taken, returns that Taken time so the read-back can
/// ask the traveler to check their plan (MED-02).  Never advises on dosing.
DateTime? _switchWarning(
  MedicationBook book,
  MedicationPlan p,
  DateTime nowUtc,
) {
  // Only a change of schedule warrants the warning; a daily dose under an
  // unchanged schedule is always within a day of the last one.
  if (p.confirmedScheduleKey == null ||
      MedicationPlan.scheduleKey(p.active) == p.confirmedScheduleKey) {
    return null;
  }
  final last = book.lastTaken(p.id);
  if (last == null) return null;
  final next = occurrences(
    p.confirmed(nowUtc),
    nowUtc,
    nowUtc.add(const Duration(days: 2)),
  );
  if (next.isEmpty) return null;
  final gap = next.first.instant.difference(last.at.toUtc());
  return gap < const Duration(hours: 24) && !gap.isNegative ? last.at : null;
}
