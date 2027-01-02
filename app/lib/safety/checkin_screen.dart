import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../location/here.dart';
import '../medication/medication_book.dart' show phoneTimeZone;
import '../notifications/reminder_platform.dart';
import '../theme/tb_field.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted;
import '../widgets/tb_notice.dart';
import '../widgets/value_row.dart';
import 'checkin.dart';

/// Whether new check-ins can be set (the server's `checkin.enabled`).  A
/// check-in already running can be answered either way.
bool checkInOpen = false;

/// The phone's notifications for the check-in reminders; tests replace it.
ReminderPlatform checkInReminderPlatform = LocalNotificationsPlatform();

/// The phone's IANA time zone, for the times in the contact's e-mail; tests
/// replace it.
Future<String> Function() checkInZone = phoneTimeZone;

/// The lead times offered, in minutes.
const checkInLeads = [30, 60, 120, 240];

/// The reminder ids (outside the medicine range, which hashes dose ids).
const _soonReminderId = 7001;
const _dueReminderId = 7002;

/// Check-in (SOL-01): set a time, and if it passes unanswered the server
/// e-mails the traveler's confirmed contact once.  The page shows which
/// channels are set up and whether each was sent; SMS and a notification to
/// the contact's own app are "not available yet".
class CheckInScreen extends StatefulWidget {
  const CheckInScreen({super.key, this.now});

  /// The clock; tests replace it.
  final DateTime Function()? now;

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _traveler = TextEditingController();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _plan = TextEditingController();
  final _scroll = ScrollController();

  /// The check-in the page last showed (null: the form).  When it changes,
  /// the page starts again from the top, where the check-in time is.
  String? _shownId;
  final _travelerFocus = FocusNode();
  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();

  CheckInBook? _book;
  ContactState? _contactState;

  /// The address [_contactState] is about: a change of address forgets it.
  String? _stateFor;
  bool _asked = false;
  bool _busy = false;
  CheckInTrouble? _trouble;
  bool _showErrors = false;
  int? _leadMinutes;
  DateTime? _picked;
  bool _pickInvalid = false;
  int _grace = 15;
  bool _share = false;
  bool _noLocation = false;
  bool? _remindersSet;
  String? _snack;
  Timer? _tick;

  DateTime _now() => (widget.now ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
    _tick = Timer.periodic(const Duration(seconds: 20), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    _scroll.dispose();
    _book?.removeListener(_changed);
    for (final c in [_traveler, _name, _email, _plan]) {
      c.dispose();
    }
    for (final f in [_travelerFocus, _nameFocus, _emailFocus]) {
      f.dispose();
    }
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  Future<void> _load() async {
    final book = await CheckInBook.shared();
    if (!mounted) return;
    book.addListener(_changed);
    final c = book.contact;
    if (c != null) {
      _traveler.text = c.travelerName;
      _name.text = c.name;
      _email.text = c.email;
    }
    setState(() => _book = book);
    final service = checkInService;
    if (service == null) return;
    final active = book.active;
    try {
      if (active != null) {
        await book.heard(await service.status(active), _now());
      } else if (c != null && checkInOpen) {
        final state = await service.contactState(c.email);
        if (mounted) {
          setState(() {
            _contactState = state;
            _stateFor = c.email;
          });
        }
      }
    } on CheckInRefused catch (e) {
      if (e.trouble == CheckInTrouble.gone) await book.keep(null);
    }
  }

  String _time(DateTime t) {
    final ml = MaterialLocalizations.of(context);
    final local = t.toLocal();
    final clock = ml.formatTimeOfDay(
      TimeOfDay.fromDateTime(local),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    final today = _now().toLocal();
    final sameDay =
        local.year == today.year &&
        local.month == today.month &&
        local.day == today.day;
    return sameDay ? clock : '${ml.formatShortMonthDay(local)}, $clock';
  }

  CheckInContact get _typed => CheckInContact(
    name: _name.text.trim(),
    email: _email.text.trim().toLowerCase(),
    travelerName: _traveler.text.trim(),
  );

  bool get _namesOk =>
      checkInNameOk(_traveler.text) &&
      checkInNameOk(_name.text) &&
      checkInEmailOk(_email.text);

  ContactState? get _state => _stateFor == _typed.email ? _contactState : null;

  DateTime? get _dueAt {
    if (_picked != null) return _picked;
    final m = _leadMinutes;
    return m == null ? null : _now().add(Duration(minutes: m));
  }

  Future<void> _run(Future<void> Function(CheckInService s) step) async {
    final service = checkInService;
    if (service == null || _busy) return;
    setState(() {
      _busy = true;
      _trouble = null;
    });
    try {
      await step(service);
    } on CheckInRefused catch (e) {
      if (e.trouble == CheckInTrouble.gone) await _book?.keep(null);
      if (mounted) setState(() => _trouble = e.trouble);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _ask() async {
    if (!_namesOk) {
      setState(() => _showErrors = true);
      // The first field to fix comes into view with the keyboard on it.
      (!checkInNameOk(_traveler.text)
              ? _travelerFocus
              : !checkInNameOk(_name.text)
              ? _nameFocus
              : _emailFocus)
          .requestFocus();
      return;
    }
    final c = _typed;
    await _run((s) async {
      final (state, _) = await s.askContact(c);
      await _book?.keepContact(c);
      if (!mounted) return;
      setState(() {
        _contactState = state;
        _stateFor = c.email;
        _asked = true;
      });
    });
  }

  Future<void> _recheck() async {
    final c = _typed;
    await _run((s) async {
      final state = await s.contactState(c.email);
      if (mounted) {
        setState(() {
          _contactState = state;
          _stateFor = c.email;
        });
      }
    });
  }

  Future<void> _pickTime() async {
    final now = _now();
    final chosen = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        now.add(const Duration(hours: 2)).toLocal(),
      ),
    );
    if (chosen == null || !mounted) return;
    final local = now.toLocal();
    var at = DateTime(
      local.year,
      local.month,
      local.day,
      chosen.hour,
      chosen.minute,
    );
    if (!at.isAfter(local)) at = at.add(const Duration(days: 1));
    final lead = at.difference(local);
    setState(() {
      _pickInvalid = lead < checkInMinLead || lead > checkInMaxLead;
      _picked = _pickInvalid ? null : at.toUtc();
      _leadMinutes = null;
    });
  }

  Future<CheckInLocation?> _locate() async {
    try {
      final here = await locator.locate(Localizations.localeOf(context));
      return (
        lat: here.latitude,
        lng: here.longitude,
        accuracy: here.accuracyMeters,
        at: here.at,
      );
    } on HereUnavailable {
      return null;
    }
  }

  List<ScheduledReminder> _reminders(AppLocalizations l, ActiveCheckIn c) {
    final body = l.checkInReminderBody(c.contact.name, _time(c.alertAt));
    final soon = c.dueAt.subtract(const Duration(minutes: 10));
    return [
      if (soon.isAfter(_now().add(const Duration(minutes: 1))))
        ScheduledReminder(
          id: _soonReminderId,
          key: 'soon',
          atUtc: soon.toUtc(),
          title: l.checkInReminderSoonTitle(_time(c.dueAt)),
          body: body,
        ),
      ScheduledReminder(
        id: _dueReminderId,
        key: 'due',
        atUtc: c.dueAt.toUtc(),
        title: l.checkInReminderTitle,
        body: body,
      ),
    ];
  }

  Future<void> _remind(AppLocalizations l, ActiveCheckIn? c) async {
    try {
      if (c != null) {
        await checkInReminderPlatform.delivery(ask: true);
      }
      final set = await checkInReminderPlatform.replaceCheckInReminders(
        c == null ? const [] : _reminders(l, c),
        channelName: l.checkInChannelName,
      );
      if (mounted && c != null) setState(() => _remindersSet = set.isNotEmpty);
    } on Object {
      if (mounted && c != null) setState(() => _remindersSet = false);
    }
  }

  Future<void> _start() async {
    final l = AppLocalizations.of(context);
    final due = _dueAt;
    if (due == null || _state != ContactState.confirmed || !_namesOk) return;
    await _run((s) async {
      final location = _share ? await _locate() : null;
      final zone = await checkInZone();
      final started = await s.start(
        contact: _typed,
        dueAt: due,
        graceMinutes: _grace,
        plan: _plan.text.trim(),
        zone: zone,
        shareLocation: _share,
        location: location,
      );
      await _book?.keep(started);
      if (!mounted) return;
      setState(() => _noLocation = _share && location == null);
      await _remind(l, started);
    });
  }

  Future<void> _extend(ActiveCheckIn c) async {
    final l = AppLocalizations.of(context);
    final base = c.dueAt.isAfter(_now()) ? c.dueAt : _now();
    await _run((s) async {
      final status = await s.extend(c, base.add(const Duration(minutes: 30)));
      await _book?.heard(status, _now());
      final updated = _book?.active;
      if (updated != null) await _remind(l, updated);
    });
  }

  Future<void> _end(ActiveCheckIn c) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await _run((s) async {
      await s.end(c);
      await _book?.keep(null);
      await _remind(l, null);
      _snack = c.missed
          ? l.checkInEndedAfterAlert(c.contact.name)
          : l.checkInEnded;
      messenger.showSnackBar(
        SnackBar(key: const Key('checkin-ended'), content: Text(_snack!)),
      );
      if (mounted) {
        setState(() {
          _picked = null;
          _leadMinutes = null;
          _remindersSet = null;
          _noLocation = false;
        });
      }
    });
  }

  String _troubleText(AppLocalizations l, CheckInTrouble t) => switch (t) {
    CheckInTrouble.off => l.checkInOff,
    CheckInTrouble.notConfirmed => l.checkInTroubleNotConfirmed(
      _typed.name.isEmpty ? '…' : _typed.name,
    ),
    CheckInTrouble.gone => l.checkInTroubleGone,
    CheckInTrouble.alerted => l.checkInTroubleGone,
    CheckInTrouble.limit => l.checkInTroubleLimit,
    CheckInTrouble.offline => l.checkInTroubleOffline,
    CheckInTrouble.busy => l.checkInTroubleBusy,
    CheckInTrouble.rejected => l.checkInTroubleRejected,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final book = _book;
    final active = book?.active;
    final service = checkInService;
    if (book != null && active?.id != _shownId) {
      _shownId = active?.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) _scroll.jumpTo(0);
      });
    }
    final running = active != null && service != null;
    // A running check-in starts with its time; the explanation is for
    // setting one.
    final children = <Widget>[
      if (!running) ...[
        Text(l.checkInIntro, key: const Key('checkin-intro'), style: muted),
        const SizedBox(height: TbSpace.section),
      ],
    ];
    if (book == null) {
      children.add(const Center(child: CircularProgressIndicator()));
    } else if (running) {
      children.addAll(_activeView(l, theme, active));
    } else if (service == null || !checkInOpen) {
      children.addAll([
        TbNotice(
          key: const Key('checkin-off'),
          tone: TbNoticeTone.info,
          icon: Icons.schedule_outlined,
          message: l.checkInOff,
        ),
        const SizedBox(height: TbSpace.section),
        _channels(l, theme, contactName: null, ready: false),
      ]);
    } else {
      children.addAll(_form(l, theme, muted));
    }
    final trouble = _trouble;
    if (trouble != null) {
      children.addAll([
        const SizedBox(height: TbSpace.gap),
        TbNotice(
          key: const Key('checkin-trouble'),
          tone: TbNoticeTone.error,
          message: _troubleText(l, trouble),
        ),
      ]);
    }
    children.add(const SizedBox(height: TbSpace.section));
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.checkInTitle)),
      body: PageColumn(
        child: ListView(
          controller: _scroll,
          padding: kPagePadding,
          children: children,
        ),
      ),
    );
  }

  // ------------------------------------------------------------ running

  List<Widget> _activeView(
    AppLocalizations l,
    ThemeData theme,
    ActiveCheckIn c,
  ) {
    final scheme = theme.colorScheme;
    final now = _now();
    final left = c.dueAt.difference(now);
    final overdue = left.isNegative;
    final String leftText;
    if (overdue) {
      leftText = l.checkInOverdue(c.contact.name, _time(c.alertAt));
    } else {
      final minutes = (left.inSeconds / 60).ceil();
      leftText = minutes >= 60
          ? l.checkInLeftHours(minutes ~/ 60, minutes % 60)
          : l.checkInLeftMinutes(minutes);
    }
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return [
      if (c.alertedAt != null)
        TbNotice(
          key: const Key('checkin-missed-sent'),
          tone: TbNoticeTone.error,
          icon: Icons.mark_email_read_outlined,
          message: l.checkInMissedSent(c.contact.name, _time(c.alertedAt!)),
        )
      else if (c.emailFailed)
        TbNotice(
          key: const Key('checkin-missed-failed'),
          tone: TbNoticeTone.error,
          message: l.checkInMissedFailed(c.contact.name),
        )
      else
        Card(
          key: const Key('checkin-running'),
          margin: EdgeInsets.zero,
          color: overdue ? scheme.errorContainer : scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(TbSpace.card + 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.checkInBy,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: overdue
                        ? scheme.onErrorContainer
                        : scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 4),
                FitWordsText(
                  _time(c.dueAt),
                  key: const Key('checkin-due'),
                  style: weighted(theme.textTheme.displaySmall, FontWeight.w600)
                      .copyWith(
                        color: overdue
                            ? scheme.onErrorContainer
                            : scheme.onPrimaryContainer,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  leftText,
                  key: const Key('checkin-left'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: overdue
                        ? scheme.onErrorContainer
                        : scheme.onPrimaryContainer,
                  ),
                ),
                if (!overdue) ...[
                  const SizedBox(height: 4),
                  Text(
                    l.checkInAlertAt(c.contact.name, _time(c.alertAt)),
                    key: const Key('checkin-alert-at'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      const SizedBox(height: TbSpace.section),
      FilledButton.icon(
        key: const Key('checkin-safe'),
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
        onPressed: _busy ? null : () => _end(c),
        icon: _busy
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.check_circle_outline),
        label: Text(l.checkInSafe, textAlign: TextAlign.center),
      ),
      if (!c.missed) ...[
        const SizedBox(height: TbSpace.gap),
        OutlinedButton.icon(
          key: const Key('checkin-extend'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
          ),
          onPressed: _busy ? null : () => _extend(c),
          icon: const Icon(Icons.more_time),
          label: Text(l.checkInExtend, textAlign: TextAlign.center),
        ),
      ],
      const SizedBox(height: TbSpace.section),
      if (c.lastHeard != null)
        Text(
          l.checkInLastHeard(_time(c.lastHeard!)),
          key: const Key('checkin-last-heard'),
          style: muted,
        ),
      if (_remindersSet == true) ...[
        const SizedBox(height: 8),
        Text(
          l.checkInReminders,
          key: const Key('checkin-reminders'),
          style: muted,
        ),
      ],
      if (_remindersSet == false) ...[
        const SizedBox(height: TbSpace.gap),
        TbNotice(
          key: const Key('checkin-reminders-off'),
          tone: TbNoticeTone.caution,
          icon: Icons.notifications_off_outlined,
          message: l.checkInRemindersOff,
        ),
      ],
      if (_noLocation) ...[
        const SizedBox(height: TbSpace.gap),
        TbNotice(
          key: const Key('checkin-no-location'),
          tone: TbNoticeTone.caution,
          icon: Icons.location_off_outlined,
          message: l.checkInNoLocation,
        ),
      ],
      const SizedBox(height: TbSpace.section),
      _channels(
        l,
        theme,
        contactName: c.contact.name,
        ready: true,
        sentAt: c.alertedAt,
        failed: c.emailFailed,
      ),
    ];
  }

  // ------------------------------------------------------------ setting one

  Widget _heading(ThemeData theme, String text) => Padding(
    padding: const EdgeInsets.only(bottom: TbSpace.gap),
    child: Text(
      text,
      style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
    ),
  );

  Widget _field({
    required String label,
    required Key key,
    required TextEditingController controller,
    FocusNode? focus,
    String? error,
    String? hint,
    TextInputType? keyboard,
    TextCapitalization caps = TextCapitalization.words,
    int maxLines = 1,
    int? maxLength,
  }) => TbLabelled(
    label: label,
    base: InputDecoration(
      border: const OutlineInputBorder(),
      errorText: error,
      hintText: hint,
    ),
    field: (d) => TextField(
      key: key,
      controller: controller,
      focusNode: focus,
      keyboardType: keyboard,
      textCapitalization: caps,
      autocorrect: keyboard != TextInputType.emailAddress,
      maxLines: maxLines,
      minLines: 1,
      maxLength: maxLength,
      onChanged: (_) => setState(() {}),
      decoration: d,
    ),
  );

  List<Widget> _form(AppLocalizations l, ThemeData theme, TextStyle? muted) {
    final state = _state;
    final contactName = _typed.name;
    final due = _dueAt;
    final canStart =
        !_busy && state == ContactState.confirmed && due != null && _namesOk;
    String? nameError(TextEditingController c) =>
        _showErrors && !checkInNameOk(c.text) ? l.checkInNameInvalid : null;
    return [
      _heading(theme, l.checkInWho),
      _field(
        label: l.checkInYourName,
        key: const Key('checkin-traveler'),
        controller: _traveler,
        focus: _travelerFocus,
        error: nameError(_traveler),
      ),
      const SizedBox(height: TbSpace.gap),
      _field(
        label: l.checkInContactName,
        key: const Key('checkin-contact-name'),
        controller: _name,
        focus: _nameFocus,
        error: nameError(_name),
      ),
      const SizedBox(height: TbSpace.gap),
      _field(
        label: l.checkInContactEmail,
        key: const Key('checkin-contact-email'),
        controller: _email,
        focus: _emailFocus,
        keyboard: TextInputType.emailAddress,
        caps: TextCapitalization.none,
        error: _showErrors && !checkInEmailOk(_email.text)
            ? l.checkInEmailInvalid
            : null,
      ),
      const SizedBox(height: TbSpace.gap),
      switch (state) {
        ContactState.confirmed => TbNotice(
          key: const Key('checkin-confirmed'),
          tone: TbNoticeTone.info,
          icon: Icons.verified_outlined,
          message: l.checkInConfirmed(contactName),
        ),
        ContactState.stopped => TbNotice(
          key: const Key('checkin-stopped'),
          tone: TbNoticeTone.error,
          message: l.checkInStopped(contactName),
        ),
        ContactState.waiting when _asked => TbNotice(
          key: const Key('checkin-asked'),
          tone: TbNoticeTone.info,
          icon: Icons.mark_email_unread_outlined,
          message: l.checkInAsked(contactName),
          actionLabel: l.checkInRecheck,
          actionIcon: Icons.refresh,
          actionKey: const Key('checkin-recheck'),
          onAction: _busy ? null : _recheck,
        ),
        _ => Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            key: const Key('checkin-ask'),
            style: OutlinedButton.styleFrom(minimumSize: const Size(44, 48)),
            onPressed: _busy ? null : _ask,
            icon: const Icon(Icons.forward_to_inbox_outlined),
            label: Text(l.checkInAsk),
          ),
        ),
      },
      const SizedBox(height: TbSpace.section),
      _heading(theme, l.checkInWhen),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final m in checkInLeads)
            ChoiceChip(
              key: Key('checkin-when-$m'),
              label: Text(
                m < 60 ? l.checkInChipMinutes(m) : l.checkInChipHours(m ~/ 60),
              ),
              selected: _leadMinutes == m,
              onSelected: (_) => setState(() {
                _leadMinutes = m;
                _picked = null;
                _pickInvalid = false;
              }),
            ),
          ChoiceChip(
            key: const Key('checkin-when-pick'),
            avatar: const Icon(Icons.schedule, size: 18),
            label: Text(l.checkInPickTime),
            selected: _picked != null,
            onSelected: (_) => _pickTime(),
          ),
        ],
      ),
      if (due != null) ...[
        const SizedBox(height: TbSpace.gap),
        Text(
          l.checkInDueText(_time(due)),
          key: const Key('checkin-due-text'),
          style: theme.textTheme.titleMedium,
        ),
      ],
      if (_pickInvalid) ...[
        const SizedBox(height: 8),
        TbFormError(
          l.checkInTimeInvalid,
          textKey: const Key('checkin-time-invalid'),
        ),
      ],
      const SizedBox(height: TbSpace.section),
      _heading(theme, l.checkInGrace),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final g in checkInGraceChoices)
            ChoiceChip(
              key: Key('checkin-grace-$g'),
              label: Text(l.checkInChipMinutes(g)),
              selected: _grace == g,
              onSelected: (_) => setState(() => _grace = g),
            ),
        ],
      ),
      const SizedBox(height: 8),
      Text(
        l.checkInGraceText(contactName.isEmpty ? '…' : contactName, _grace),
        key: const Key('checkin-grace-text'),
        style: muted,
      ),
      const SizedBox(height: TbSpace.section),
      _field(
        label: l.checkInPlan,
        key: const Key('checkin-plan'),
        controller: _plan,
        hint: l.checkInPlanHint,
        caps: TextCapitalization.sentences,
        maxLines: 3,
        maxLength: 300,
      ),
      const SizedBox(height: 4),
      SwitchListTile(
        key: const Key('checkin-share'),
        contentPadding: EdgeInsets.zero,
        value: _share,
        onChanged: (v) => setState(() => _share = v),
        title: Text(l.checkInShare),
        subtitle: Text(l.checkInShareText),
      ),
      const SizedBox(height: TbSpace.gap),
      _channels(
        l,
        theme,
        contactName: contactName.isEmpty ? null : contactName,
        ready: true,
      ),
      const SizedBox(height: TbSpace.section),
      FilledButton.icon(
        key: const Key('checkin-start'),
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
        onPressed: canStart ? _start : null,
        icon: _busy
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.timer_outlined),
        label: Text(l.checkInStart, textAlign: TextAlign.center),
      ),
    ];
  }

  /// Which channels are set up, and whether each was sent (acceptance of
  /// SOL-01).
  Widget _channels(
    AppLocalizations l,
    ThemeData theme, {
    required String? contactName,
    required bool ready,
    DateTime? sentAt,
    bool failed = false,
  }) {
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyLarge?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final emailValue = sentAt != null
        ? l.checkInSentAt(_time(sentAt))
        : failed
        ? l.checkInNotSent
        : ready
        ? l.checkInReady
        : l.checkInNotAvailable;
    return Card(
      key: const Key('checkin-channels'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.checkInChannels,
              style: weighted(theme.textTheme.titleSmall, FontWeight.w600),
            ),
            const SizedBox(height: TbSpace.gap),
            ValueRow(
              label: contactName == null
                  ? l.checkInChannelEmailAny
                  : l.checkInChannelEmail(contactName),
              value: emailValue,
              valueKey: const Key('checkin-channel-email'),
              valueStyle: weighted(theme.textTheme.bodyLarge, FontWeight.w600)
                  .copyWith(
                    color: failed
                        ? scheme.error
                        : ready
                        ? scheme.primary
                        : scheme.onSurfaceVariant,
                  ),
            ),
            const Divider(height: 24),
            ValueRow(
              label: l.checkInChannelSms,
              value: l.checkInNotAvailable,
              valueKey: const Key('checkin-channel-sms'),
              valueStyle: muted,
            ),
            const Divider(height: 24),
            ValueRow(
              label: l.checkInChannelApp,
              value: l.checkInNotAvailable,
              valueKey: const Key('checkin-channel-app'),
              valueStyle: muted,
            ),
          ],
        ),
      ),
    );
  }
}
