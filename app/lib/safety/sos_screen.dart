/// WSF-01: the discreet SOS pages.  [SosScreen] is what a trigger opens: quiet
/// (no sound, no speech, nothing flashing), with a few seconds to cancel
/// silently before anything is sent; then who is told and until when, a fake
/// incoming call and the emergency numbers.  [SosSetupScreen] is where the
/// traveller prepares it, from Help.  [FakeCallScreen] is drawn by the app
/// itself, never the phone's call system, and calls nobody.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../guide/guide_voice.dart' show sharedGuideVoice;
import '../l10n/app_localizations.dart';
import '../location/here.dart';
import '../registry/coverage_screen.dart' show emergencyLines;
import '../registry/dial.dart';
import '../registry/registry.dart';
import '../screens/help_screen.dart' show EmergencyCallButton;
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted, TbColors;
import '../trips/trip_book.dart';
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import 'checkin.dart';
import 'checkin_screen.dart' show CheckInScreen, checkInOpen, checkInZone;
import 'sos.dart';

/// Sends the message fallback through the traveller's own apps; tests
/// replace it.
Future<void> Function(String text) sosSharer = (text) =>
    SharePlus.instance.share(ShareParams(text: text));

/// Where the phone is now, for sharing; null when it cannot tell.
Future<CheckInLocation?> sosLocate(Locale locale) async {
  try {
    final here = await locator.locate(locale);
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

String _clock(BuildContext context, DateTime t) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(t.toLocal()),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

/// The message a traveller sends themselves when sharing by e-mail is not
/// possible: their position as a maps link, with its time and accuracy.
String sosMessage(
  AppLocalizations l,
  CheckInLocation? at,
  String Function(DateTime) clock,
) => at == null
    ? l.sosMessageNoPlace
    : l.sosMessage(
        'https://www.google.com/maps/search/?api=1&query='
        '${at.lat.toStringAsFixed(5)},${at.lng.toStringAsFixed(5)}',
        clock(at.at),
        at.accuracy.round(),
      );

// ------------------------------------------------------------- Quick help

class SosScreen extends StatefulWidget {
  const SosScreen({super.key, this.trial = false, this.now});

  /// A rehearsal from the setup page: nothing is sent.
  final bool trial;
  final DateTime Function()? now;

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  SosRun? _run;
  SosBook? _book;
  CheckInContact? _contact;
  final Future<Registry> _registry = Registry.load();

  @override
  void initState() {
    super.initState();
    // Lina says nothing while this page is open.
    unawaited(sharedGuideVoice.stop().catchError((Object _) {}));
    unawaited(_start());
  }

  Future<void> _start() async {
    final book = await SosBook.shared();
    final contact = (await CheckInBook.shared()).contact;
    if (!mounted) return;
    final locale = Localizations.localeOf(context);
    final run = SosRun(
      book: book,
      service: sosService,
      contact: contact,
      open: checkInOpen,
      locate: () => sosLocate(locale),
      zone: () => checkInZone(),
      trial: widget.trial,
      now: widget.now,
    )..addListener(_changed);
    setState(() {
      _book = book;
      _contact = contact;
      _run = run;
    });
    run.begin();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _run?.removeListener(_changed);
    _run?.dispose();
    super.dispose();
  }

  void _push(Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  Future<void> _sendMessage() async {
    final l = AppLocalizations.of(context);
    final at = await sosLocate(Localizations.localeOf(context));
    if (!mounted) return;
    await sosSharer(sosMessage(l, at, (t) => _clock(context, t)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final run = _run;
    final book = _book;
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(l.sosTitle),
        actions: [
          IconButton(
            key: const Key('sos-settings'),
            tooltip: l.sosSetupTitle,
            icon: const Icon(Icons.tune),
            onPressed: () => _push(const SosSetupScreen()),
          ),
        ],
      ),
      body: PageColumn(
        child: run == null || book == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                key: const Key('sos-list'),
                padding: kPagePadding,
                children: [
                  _StatusCard(
                    run: run,
                    book: book,
                    contact: _contact,
                    onSendMessage: _sendMessage,
                    onSetUp: () => _push(const SosSetupScreen()),
                  ),
                  const SizedBox(height: TbSpace.section),
                  FilledButton.tonalIcon(
                    key: const Key('sos-fake-call'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    icon: const Icon(Icons.phone_callback_outlined),
                    label: Text(l.sosFakeCall, textAlign: TextAlign.center),
                    onPressed: () => _push(
                      FakeCallScreen(
                        caller: book.caller.isEmpty
                            ? l.sosCallerDefault
                            : book.caller,
                      ),
                    ),
                  ),
                  const SizedBox(height: TbSpace.section),
                  _Emergency(registry: _registry),
                  const SizedBox(height: TbSpace.gap),
                  Text(
                    l.sosNeverDials,
                    key: const Key('sos-never-dials'),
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

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.run,
    required this.book,
    required this.contact,
    required this.onSendMessage,
    required this.onSetUp,
  });

  final SosRun run;
  final SosBook book;
  final CheckInContact? contact;
  final VoidCallback onSendMessage;
  final VoidCallback onSetUp;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final title = weighted(theme.textTheme.titleMedium, FontWeight.w600);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final name = contact?.name ?? '';
    final active = book.active;
    Widget wide(Widget b) => SizedBox(width: double.infinity, child: b);
    final buttonStyle = FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(52),
    );

    final (
      IconData icon,
      String headline,
      String? note,
      List<Widget> actions,
    ) = switch (run.state) {
      SosState.counting => (
        Icons.hourglass_top,
        l.sosCounting(name, run.secondsLeft),
        null,
        [
          wide(
            FilledButton(
              key: const Key('sos-cancel'),
              style: buttonStyle,
              onPressed: run.cancel,
              child: Text(l.sosCancel),
            ),
          ),
        ],
      ),
      SosState.starting => (Icons.sync, l.sosStarting, null, <Widget>[]),
      SosState.sharing when active != null => (
        Icons.share_location,
        l.sosSharing(active.contactName, _clock(context, active.endsAt)),
        active.sentAt == null
            ? l.sosNotSent(active.contactName)
            : l.sosSent(active.contactName, _clock(context, active.sentAt!)),
        [
          if (active.sentAt == null)
            wide(
              FilledButton.tonalIcon(
                key: const Key('sos-message'),
                style: buttonStyle,
                icon: const Icon(Icons.send_outlined),
                label: Text(l.sosSendMessage),
                onPressed: onSendMessage,
              ),
            ),
          wide(
            OutlinedButton(
              key: const Key('sos-stop'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: run.stop,
              child: Text(l.sosStop),
            ),
          ),
        ],
      ),
      SosState.queued => (
        Icons.cloud_off_outlined,
        l.sosQueued,
        null,
        [
          wide(
            FilledButton.tonalIcon(
              key: const Key('sos-message'),
              style: buttonStyle,
              icon: const Icon(Icons.send_outlined),
              label: Text(l.sosSendMessage),
              onPressed: onSendMessage,
            ),
          ),
          wide(
            OutlinedButton(
              key: const Key('sos-cancel'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              onPressed: run.cancel,
              child: Text(l.sosCancel),
            ),
          ),
        ],
      ),
      SosState.cancelled => (
        Icons.check_circle_outline,
        l.sosCancelled,
        null,
        <Widget>[],
      ),
      SosState.ended || SosState.sharing => (
        Icons.check_circle_outline,
        l.sosEnded,
        null,
        <Widget>[],
      ),
      SosState.trial => (
        Icons.school_outlined,
        l.sosTrialNote,
        null,
        <Widget>[],
      ),
      SosState.unavailable => (
        Icons.info_outline,
        contact == null
            ? l.sosNoContact
            : switch (run.trouble) {
                CheckInTrouble.notConfirmed => l.sosNotConfirmed(name),
                null || CheckInTrouble.off => l.sosShareOff,
                _ => l.sosShareFailed,
              },
        l.sosMessageNote,
        [
          wide(
            FilledButton.icon(
              key: const Key('sos-message'),
              style: buttonStyle,
              icon: const Icon(Icons.send_outlined),
              label: Text(l.sosSendMessage),
              onPressed: onSendMessage,
            ),
          ),
          if (contact == null)
            wide(
              TextButton(
                key: const Key('sos-set-up'),
                onPressed: onSetUp,
                child: Text(l.sosSetUp),
              ),
            ),
        ],
      ),
    };

    return Card(
      key: Key('sos-status-${run.state.name}'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: run.state == SosState.counting
                      ? SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            value: run.secondsLeft / sosCancelSeconds,
                          ),
                        )
                      : Icon(icon, color: scheme.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      headline,
                      key: const Key('sos-headline'),
                      style: title,
                    ),
                  ),
                ),
              ],
            ),
            if (note != null) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 36),
                child: Text(note, key: const Key('sos-note'), style: muted),
              ),
            ],
            for (final a in actions) ...[const SizedBox(height: 12), a],
          ],
        ),
      ),
    );
  }
}

/// The active trip's emergency numbers, one deliberate tap each.
class _Emergency extends StatelessWidget {
  const _Emergency({required this.registry});

  final Future<Registry> registry;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final destination = TripScope.maybeOf(context)?.active?.destination;
    return FutureBuilder<Registry>(
      future: registry,
      builder: (context, snap) {
        final country = destination == null
            ? null
            : snap.data?.country(destination);
        final em = country?.emergency;
        final labels = {
          'general': l.emergencyAllServices,
          'police': l.emergencyPolice,
          'ambulance': l.emergencyAmbulance,
          'fire': l.emergencyFire,
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                country == null
                    ? l.emergencyTitle
                    : l.helpEmergencyIn(
                        country.nameIn(Localizations.localeOf(context)),
                      ),
                style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
              ),
            ),
            const SizedBox(height: TbSpace.gap),
            if (em == null || !em.isKnown)
              Text(
                country == null ? l.helpNoTrip : l.emergencyUnknown,
                key: const Key('sos-emergency-none'),
                style: theme.textTheme.bodyMedium,
              )
            else
              for (final line in emergencyLines(em))
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: EmergencyCallButton(
                    key: Key('sos-call-${line.dial}'),
                    label: [for (final s in line.services) labels[s]!]
                        .join(kDotSeparator),
                    number: line.shown,
                    onPressed: () =>
                        dialNumber(context, line.dial, line.shown, launchUrl),
                  ),
                ),
          ],
        );
      },
    );
  }
}

// ------------------------------------------------------------- fake call

/// A realistic incoming call, drawn by TravelBuddy: the caller's name, and
/// Accept / Decline.  It vibrates while "ringing" (no sound), and after
/// Accept shows a running call with End.  Nothing is dialled or received.
class FakeCallScreen extends StatefulWidget {
  const FakeCallScreen({super.key, required this.caller});

  final String caller;

  @override
  State<FakeCallScreen> createState() => _FakeCallScreenState();
}

class _FakeCallScreenState extends State<FakeCallScreen> {
  Timer? _ring;
  Timer? _clock;
  int _seconds = 0;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _ring = Timer.periodic(
      const Duration(milliseconds: 1400),
      (_) => unawaited(HapticFeedback.vibrate()),
    );
  }

  void _accept() {
    _ring?.cancel();
    setState(() => _answered = true);
    _clock = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => _seconds++),
    );
  }

  void _close() => Navigator.of(context).pop();

  @override
  void dispose() {
    _ring?.cancel();
    _clock?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    const ink = Color(0xFFF7F3EE);
    final initial = widget.caller.characters.isEmpty
        ? '?'
        : widget.caller.characters.first.toUpperCase();
    final elapsed =
        '${_seconds ~/ 60}:${(_seconds % 60).toString().padLeft(2, '0')}';
    return PopScope(
      child: Scaffold(
        backgroundColor: const Color(0xFF15171C),
        // The whole screen, like the phone's own call screen (the body's
        // constraints are loose, so it is sized explicitly).
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2B3040), Color(0xFF111318)],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: box.maxHeight,
                    minWidth: box.maxWidth,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: TbSpace.page,
                      vertical: 32,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const SizedBox(height: 24),
                            CircleAvatar(
                              radius: 48,
                              backgroundColor: const Color(0xFF4A5166),
                              child: Text(
                                initial,
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  color: ink,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              widget.caller,
                              key: const Key('fake-caller'),
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineLarge?.copyWith(
                                color: ink,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _answered ? elapsed : l.fakeIncoming,
                              key: const Key('fake-state'),
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: ink.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 48),
                        _answered
                            ? _RoundButton(
                                key: const Key('fake-end'),
                                color: TbColors.emergency,
                                icon: Icons.call_end,
                                label: l.fakeEnd,
                                onPressed: _close,
                              )
                            : SizedBox(
                                width: double.infinity,
                                child: Wrap(
                                  // Spread across the width, like a phone's
                                  // call screen; one under the other when the
                                  // text is very large.
                                  alignment: WrapAlignment.spaceEvenly,
                                  spacing: 48,
                                  runSpacing: 24,
                                  children: [
                                    _RoundButton(
                                      key: const Key('fake-decline'),
                                      color: TbColors.emergency,
                                      icon: Icons.call_end,
                                      label: l.fakeDecline,
                                      onPressed: _close,
                                    ),
                                    _RoundButton(
                                      key: const Key('fake-accept'),
                                      color: const Color(0xFF2E9E5B),
                                      icon: Icons.call,
                                      label: l.fakeAccept,
                                      onPressed: _accept,
                                    ),
                                  ],
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: color,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: SizedBox.square(
                dimension: 72,
                child: Icon(icon, color: Colors.white, size: 32),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: const Color(0xFFF7F3EE),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------- setup

class SosSetupScreen extends StatefulWidget {
  const SosSetupScreen({super.key});

  @override
  State<SosSetupScreen> createState() => _SosSetupScreenState();
}

class _SosSetupScreenState extends State<SosSetupScreen> {
  SosBook? _book;
  CheckInBook? _checkIns;
  final _caller = TextEditingController();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final book = await SosBook.shared();
    final checkIns = await CheckInBook.shared();
    if (!mounted) return;
    book.addListener(_changed);
    checkIns.addListener(_changed);
    _caller.text = book.caller;
    setState(() {
      _book = book;
      _checkIns = checkIns;
    });
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _book?.removeListener(_changed);
    _checkIns?.removeListener(_changed);
    _caller.dispose();
    super.dispose();
  }

  void _push(Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final book = _book;
    final contact = _checkIns?.contact;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.gap),
      child: Semantics(
        header: true,
        child: Text(
          text,
          style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
        ),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.sosSetupTitle)),
      body: PageColumn(
        child: book == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                key: const Key('sos-setup-list'),
                padding: kPagePadding,
                children: [
                  Text(l.sosIntro, key: const Key('sos-intro'), style: muted),
                  const SizedBox(height: TbSpace.section),

                  heading(l.sosHowTitle),
                  TbRowGroup(
                    children: [
                      TbRow(
                        key: const Key('sos-how-icon'),
                        icon: Icons.touch_app_outlined,
                        title: l.sosHowIcon,
                      ),
                      TbRow(
                        key: const Key('sos-how-help'),
                        icon: Icons.health_and_safety_outlined,
                        title: l.sosHowHelp,
                      ),
                    ],
                  ),
                  const SizedBox(height: TbSpace.section),

                  heading(l.sosWhoTitle),
                  if (contact == null)
                    TbNotice(
                      key: const Key('sos-contact-none'),
                      tone: TbNoticeTone.info,
                      message: l.sosNoContactSetup,
                      actionLabel: l.sosSetUp,
                      actionKey: const Key('sos-contact-add'),
                      onAction: () => _push(const CheckInScreen()),
                    )
                  else
                    TbRowGroup(
                      children: [
                        TbRow(
                          key: const Key('sos-contact'),
                          icon: Icons.person_outline,
                          title: contact.name,
                          subtitle: contact.email,
                          onTap: () => _push(const CheckInScreen()),
                        ),
                      ],
                    ),
                  if (!checkInOpen) ...[
                    const SizedBox(height: TbSpace.gap),
                    Text(
                      l.sosShareOffSetup,
                      key: const Key('sos-share-off'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: TbSpace.section),

                  heading(l.sosShareFor),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final m in sosMinutes)
                        ChoiceChip(
                          key: Key('sos-minutes-$m'),
                          label: Text(l.sosMinutes(m)),
                          selected: book.minutes == m,
                          onSelected: (_) => unawaited(book.setMinutes(m)),
                        ),
                    ],
                  ),
                  const SizedBox(height: TbSpace.section),

                  heading(l.sosCallerTitle),
                  TextField(
                    key: const Key('sos-caller'),
                    controller: _caller,
                    maxLength: 40,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: l.sosCallerDefault,
                      helperText: l.sosCallerHint,
                    ),
                    onChanged: (v) => unawaited(book.setCaller(v)),
                  ),
                  const SizedBox(height: TbSpace.gap),
                  FilledButton.tonalIcon(
                    key: const Key('sos-try-call'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    icon: const Icon(Icons.phone_callback_outlined),
                    label: Text(l.sosTryCall, textAlign: TextAlign.center),
                    onPressed: () => _push(
                      FakeCallScreen(
                        caller: book.caller.isEmpty
                            ? l.sosCallerDefault
                            : book.caller,
                      ),
                    ),
                  ),
                  const SizedBox(height: TbSpace.gap),
                  OutlinedButton.icon(
                    key: const Key('sos-try'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    icon: const Icon(Icons.visibility_outlined),
                    label: Text(l.sosTry, textAlign: TextAlign.center),
                    onPressed: () => _push(const SosScreen(trial: true)),
                  ),
                  const SizedBox(height: TbSpace.section),
                ],
              ),
      ),
    );
  }
}
