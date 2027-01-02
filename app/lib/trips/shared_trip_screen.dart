/// GRP-01: the pages for sharing a trip and joining one.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../guide/guide_profile.dart';
import '../l10n/app_localizations.dart';
import '../theme/tb_field.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted;
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import 'group_vote.dart';
import 'group_vote_screen.dart';
import 'group_where.dart';
import 'group_where_screen.dart';
import 'models.dart';
import 'shared_trip.dart';
import 'trip_book.dart';

/// Shares the invitation with the phone's share sheet; tests replace it.
Future<void> Function(String text) shareInvitation = (text) async {
  await SharePlus.instance.share(ShareParams(text: text));
};

/// The invitation inside whatever was pasted (often the whole message).
String? findInvitation(String text) =>
    RegExp(r'TB1-[A-Za-z0-9_-]{22}-[A-Za-z0-9_-]{16}')
        .firstMatch(text)
        ?.group(0);

/// The rule the server applies to a member's name.
bool groupNameOk(String name) {
  final n = name.trim();
  return n.isNotEmpty &&
      n.length <= 40 &&
      RegExp(r"^[\p{L}\p{M}\p{N}' .-]+$", unicode: true).hasMatch(n);
}

String groupTroubleText(AppLocalizations l, GroupTrouble t) => switch (t) {
  GroupTrouble.off => l.groupOff,
  GroupTrouble.offline => l.groupOffline,
  GroupTrouble.gone => l.groupGone,
  GroupTrouble.invite => l.groupInviteInvalid,
  GroupTrouble.full => l.groupFull,
  GroupTrouble.tooLarge => l.groupTooLarge,
  GroupTrouble.limit => l.groupLimit,
  GroupTrouble.busy => l.groupBusy,
  GroupTrouble.rejected => l.groupFailed,
  GroupTrouble.voteChanged => l.voteChanged,
};

/// What the traveller sees of one shared trip on the trip card: who it is
/// shared with, or that a choice is waiting.
String? sharedSummary(AppLocalizations l, GroupLink? link) {
  if (link == null || link.gone) return null;
  if (link.conflicts.isNotEmpty) return l.groupConflictsTitle;
  final others = [
    for (final m in link.members)
      if (m.id != link.memberId) m.name,
  ];
  return others.isEmpty ? null : l.tripSharedWith(others.join(', '));
}

String _clock(BuildContext context, DateTime t, {DateTime? now}) {
  final ml = MaterialLocalizations.of(context);
  final local = t.toLocal();
  final clock = ml.formatTimeOfDay(
    TimeOfDay.fromDateTime(local),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );
  final today = (now ?? DateTime.now()).toLocal();
  final sameDay =
      local.year == today.year &&
      local.month == today.month &&
      local.day == today.day;
  return sameDay ? clock : '${ml.formatShortMonthDay(local)}, $clock';
}

String _day(BuildContext context, DateTime t) =>
    MaterialLocalizations.of(context).formatMediumDate(t.toLocal());

Widget _heading(ThemeData theme, String text) => Padding(
  padding: const EdgeInsets.only(bottom: TbSpace.gap),
  child: Text(
    text,
    style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
  ),
);

/// The page for sharing one trip: before, what is shared and the name the
/// others see; after, the invitation, who shares it, choices waiting, the
/// sync state and stopping.
class SharedTripScreen extends StatefulWidget {
  const SharedTripScreen({super.key, required this.tripId, this.now});

  final String tripId;

  /// The clock; tests replace it.
  final DateTime Function()? now;

  @override
  State<SharedTripScreen> createState() => _SharedTripScreenState();
}

class _SharedTripScreenState extends State<SharedTripScreen> {
  final _name = TextEditingController();
  GroupBook? _groups;
  GroupTrouble? _trouble;
  bool _busy = false;
  bool _showErrors = false;

  DateTime _now() => (widget.now ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    unawaited(
      GroupBook.shared().then((g) {
        if (!mounted) return;
        setState(() => _groups = g);
        g.addListener(_changed);
        // Opening the page fetches the others' changes.
        if (g.link(widget.tripId) case final l? when !l.gone) {
          unawaited(_run(() => groupSync!.sync(widget.tripId), quiet: true));
        }
      }),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_name.text.isEmpty) {
      final callMe = GuideProfileScope.maybeOf(context)?.callMe;
      if (callMe != null && groupNameOk(callMe)) _name.text = callMe;
    }
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _groups?.removeListener(_changed);
    _name.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() work, {bool quiet = false}) async {
    if (groupSync == null) return;
    setState(() {
      _busy = !quiet;
      _trouble = null;
    });
    try {
      await work();
    } on GroupRefused catch (e) {
      // Offline on opening the page says nothing: the count of waiting
      // changes already shows it.
      if (mounted && !(quiet && e.trouble == GroupTrouble.offline)) {
        setState(() => _trouble = e.trouble);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _share() async {
    if (!groupNameOk(_name.text)) {
      setState(() => _showErrors = true);
      return;
    }
    await _run(() => groupSync!.share(widget.tripId, _name.text.trim()));
  }

  Future<void> _leave(AppLocalizations l) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.groupLeaveTitle),
        content: Text(l.groupLeaveBody),
        actions: [
          TextButton(
            key: const Key('group-leave-cancel'),
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('group-leave-yes'),
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.groupLeaveYes),
          ),
        ],
      ),
    );
    if (yes != true || !mounted) return;
    await _run(() => groupSync!.leave(widget.tripId));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final book = TripScope.of(context);
    final trip = book.trip(widget.tripId);
    final groups = _groups;
    final link = groups?.link(widget.tripId);
    final children = <Widget>[];
    if (groups == null || trip == null) {
      children.add(const Center(child: CircularProgressIndicator()));
    } else if (link == null) {
      children.addAll(_before(l, theme, muted));
    } else if (link.gone) {
      children.addAll([
        TbNotice(
          key: const Key('group-gone'),
          tone: TbNoticeTone.info,
          icon: Icons.link_off,
          message: l.groupGone,
        ),
        const SizedBox(height: TbSpace.section),
        OutlinedButton.icon(
          key: const Key('group-forget'),
          icon: const Icon(Icons.close),
          label: Text(l.groupLeave),
          onPressed: _busy
              ? null
              : () => _run(() => groupSync!.leave(widget.tripId)),
        ),
      ]);
    } else {
      children.addAll(_after(l, theme, muted, trip, link));
    }
    final trouble = _trouble;
    if (trouble != null && !(link?.gone ?? false)) {
      children.insertAll(0, [
        TbNotice(
          key: const Key('group-trouble'),
          tone: trouble == GroupTrouble.offline
              ? TbNoticeTone.info
              : TbNoticeTone.error,
          icon: trouble == GroupTrouble.offline ? Icons.cloud_off : null,
          message: groupTroubleText(l, trouble),
        ),
        const SizedBox(height: TbSpace.section),
      ]);
    }
    children.add(const SizedBox(height: TbSpace.section));
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.groupTitle)),
      body: PageColumn(
        child: ListView(padding: kPagePadding, children: children),
      ),
    );
  }

  // Sentences, not labels: body weight, so the card reads calmly.
  Widget _whatShared(AppLocalizations l, ThemeData theme) => TbRowGroup(
    children: [
      TbRow(
        key: const Key('group-shared'),
        icon: Icons.group_outlined,
        title: l.groupShared,
        titleStyle: theme.textTheme.bodyLarge,
      ),
      TbRow(
        key: const Key('group-not-shared'),
        icon: Icons.lock_outline,
        title: l.groupNotShared,
        titleStyle: theme.textTheme.bodyLarge,
      ),
    ],
  );

  List<Widget> _before(AppLocalizations l, ThemeData theme, TextStyle? muted) {
    final open = groupsOpen && groupSync != null;
    return [
      Text(l.groupIntro, key: const Key('group-intro'), style: muted),
      const SizedBox(height: TbSpace.section),
      _heading(theme, l.groupWhatShared),
      _whatShared(l, theme),
      const SizedBox(height: TbSpace.gap),
      Text(
        l.groupKeptBefore,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: TbSpace.section),
      if (!open)
        TbNotice(
          key: const Key('group-off'),
          tone: TbNoticeTone.info,
          icon: Icons.schedule_outlined,
          message: l.groupOff,
        )
      else ...[
        TbLabelled(
          label: l.groupYourName,
          base: InputDecoration(
            border: const OutlineInputBorder(),
            errorText: _showErrors && !groupNameOk(_name.text)
                ? l.groupNameInvalid
                : null,
          ),
          field: (d) => TextField(
            key: const Key('group-name'),
            controller: _name,
            textCapitalization: TextCapitalization.words,
            maxLength: 40,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _share(),
            decoration: d,
          ),
        ),
        const SizedBox(height: TbSpace.gap),
        FilledButton.icon(
          key: const Key('group-share'),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          icon: _busy
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.group_add_outlined),
          label: Text(l.groupShareButton),
          onPressed: _busy ? null : _share,
        ),
      ],
    ];
  }

  String _part(AppLocalizations l, String key) => switch (key) {
    'trip' => l.groupPartTrip,
    'plan' => l.groupPartPlan,
    'budget' => l.groupPartBudget,
    'costs' => l.groupPartCosts,
    _ when key.startsWith('traveler:') => l.groupPartTraveler,
    _ => l.groupPartExpense,
  };

  /// A short, language-neutral line for one version of a part.
  String _value(AppLocalizations l, String key, Map<String, Object?>? d) {
    if (d == null) return l.groupDeleted;
    String? s(String k) => d[k] is String ? d[k]! as String : null;
    if (key == 'trip') {
      String? day(String k) {
        final v = s(k);
        if (v == null) return null;
        try {
          final d = CalendarDate.parse(v);
          return MaterialLocalizations.of(context)
              .formatMediumDate(DateTime(d.year, d.month, d.day));
        } on FormatException {
          return v;
        }
      }

      final dates = [?day('start'), ?day('end')].join(' – ');
      return [
        ?s('title'),
        ?s('place'),
        if (dates.isNotEmpty) dates,
      ].join(' · ');
    }
    if (key.startsWith('expense:')) {
      return [
        ?s('title'),
        '${d['amount'] ?? ''} ${s('currency') ?? ''}',
      ].join(' · ').trim();
    }
    if (key.startsWith('traveler:')) {
      return [?s('name'), ?s('label')].join(' · ');
    }
    if (key == 'plan') return s('summary') ?? '…';
    return s('currency') ?? '…';
  }

  Widget _conflict(
    AppLocalizations l,
    ThemeData theme,
    GroupLink link,
    GroupConflict c,
  ) {
    final scheme = theme.colorScheme;
    final who = link.nameOf(c.by) ?? l.travelerYou;
    return Card(
      key: Key('group-conflict-${c.key}'),
      margin: const EdgeInsets.only(bottom: TbSpace.gap),
      color: scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _part(l, c.key),
              style: weighted(
                theme.textTheme.titleSmall?.copyWith(
                  color: scheme.onTertiaryContainer,
                ),
                FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l.groupConflictBody(who),
              style: TextStyle(color: scheme.onTertiaryContainer),
            ),
            const SizedBox(height: TbSpace.gap),
            Text(
              l.groupMine(_value(l, c.key, c.mine)),
              key: Key('group-conflict-mine-${c.key}'),
              style: TextStyle(color: scheme.onTertiaryContainer),
            ),
            const SizedBox(height: 2),
            Text(
              l.groupTheirs(_value(l, c.key, c.theirs)),
              key: Key('group-conflict-theirs-${c.key}'),
              style: TextStyle(color: scheme.onTertiaryContainer),
            ),
            const SizedBox(height: TbSpace.gap),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: TbSpace.gap,
              runSpacing: TbSpace.gap,
              children: [
                OutlinedButton(
                  key: Key('group-use-theirs-${c.key}'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.onTertiaryContainer,
                    side: BorderSide(color: scheme.onTertiaryContainer),
                  ),
                  onPressed: _busy
                      ? null
                      : () => _run(
                          () => groupSync!.resolve(
                            widget.tripId,
                            c.key,
                            keepMine: false,
                          ),
                        ),
                  child: Text(l.groupUseTheirs),
                ),
                FilledButton(
                  key: Key('group-keep-mine-${c.key}'),
                  onPressed: _busy
                      ? null
                      : () => _run(
                          () => groupSync!.resolve(
                            widget.tripId,
                            c.key,
                            keepMine: true,
                          ),
                        ),
                  child: Text(l.groupKeepMine),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _after(
    AppLocalizations l,
    ThemeData theme,
    TextStyle? muted,
    Trip trip,
    GroupLink link,
  ) {
    final scheme = theme.colorScheme;
    final small = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final pending = groupSync?.pending(widget.tripId) ?? 0;
    final invite = link.invite;
    final inviteOk =
        invite != null &&
        (link.inviteExpires == null || link.inviteExpires!.isAfter(_now()));
    final lastItem = link.synced.values
        .where((i) => i.at != null)
        .fold<SyncedItem?>(
          null,
          (a, b) => a == null || b.at!.isAfter(a.at!) ? b : a,
        );
    return [
      if (link.conflicts.isNotEmpty) ...[
        _heading(theme, l.groupConflictsTitle),
        for (final c in link.conflicts.values) _conflict(l, theme, link, c),
        const SizedBox(height: TbSpace.section),
      ],
      // Where things stand, and the way to sync now.
      Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            TbSpace.card,
            TbSpace.card,
            TbSpace.card,
            TbSpace.card - 4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    pending > 0
                        ? Icons.cloud_upload_outlined
                        : Icons.cloud_done,
                    color: pending > 0 ? scheme.tertiary : scheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      pending > 0
                          ? l.groupPending(pending)
                          : l.groupUpToDate(
                              _clock(
                                context,
                                link.lastSync ?? _now(),
                                now: _now(),
                              ),
                            ),
                      key: const Key('group-state'),
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
              if (lastItem != null) ...[
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 36),
                  child: Text(
                    l.groupLastChange(
                      link.nameOf(lastItem.by) ?? l.travelerYou,
                      _clock(context, lastItem.at!, now: _now()),
                    ),
                    key: const Key('group-last-change'),
                    style: small,
                  ),
                ),
              ],
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  key: const Key('group-sync'),
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  icon: const Icon(Icons.sync),
                  label: Text(l.groupSyncNow),
                  onPressed: _busy
                      ? null
                      : () => _run(() => groupSync!.sync(widget.tripId)),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: TbSpace.gap),
      // GRP-03: where everyone is, and the meeting point.
      if (groupWhere != null)
        ListenableBuilder(
          listenable: groupWhere!,
          builder: (context, _) {
            final w = groupWhere!.last(widget.tripId);
            final showing = w?.positions.length ?? 0;
            final point = w?.point;
            return TbRowGroup(
              children: [
                TbRow(
                  key: const Key('group-where'),
                  icon: Icons.share_location,
                  title: l.groupWhereTitle,
                  subtitle: [
                    if (point != null) point.label,
                    showing > 0
                        ? l.groupWhereShowing(showing)
                        : point == null
                        ? l.groupWhereRowNote
                        : null,
                  ].nonNulls.join(' · '),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => GroupWhereScreen(
                        tripId: widget.tripId,
                        now: widget.now,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      // GRP-04: the group's vote.
      if (groupVote != null) ...[
        const SizedBox(height: TbSpace.gap),
        ListenableBuilder(
          listenable: groupVote!,
          builder: (context, _) {
            final p = groupVote!.last(widget.tripId)?.poll;
            return TbRowGroup(
              children: [
                TbRow(
                  key: const Key('group-vote'),
                  icon: Icons.how_to_vote_outlined,
                  title: l.voteTitle,
                  subtitle: p == null
                      ? l.voteRowNote
                      : '${p.question} · ${p.closed ? voteResultText(l, p) : l.voteProgress(link.members.length - p.waiting.length, link.members.length)}',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => GroupVoteScreen(tripId: widget.tripId),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
      const SizedBox(height: TbSpace.section),
      _heading(theme, l.groupMembers),
      TbRowGroup(
        children: [
          for (final m in link.members)
            TbRow(
              key: Key('group-member-${m.id}'),
              icon: m.id == link.memberId ? Icons.person : Icons.person_outline,
              title: m.id == link.memberId ? l.groupMe(m.name) : m.name,
            ),
        ],
      ),
      if (link.left.isNotEmpty) ...[
        const SizedBox(height: TbSpace.gap),
        Text(
          l.groupLeft(link.left.map((m) => m.name).join(', ')),
          key: const Key('group-left'),
          style: small,
        ),
      ],
      const SizedBox(height: TbSpace.section),
      _heading(theme, l.groupInvite),
      if (inviteOk) ...[
        Container(
          key: const Key('group-invite'),
          padding: const EdgeInsets.symmetric(
            horizontal: TbSpace.card,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          // The app's own font (a monospace one is not on every phone).
          child: SelectableText(
            invite,
            style: weighted(
              theme.textTheme.bodyLarge?.copyWith(letterSpacing: 0.4),
              FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: TbSpace.gap),
        Text(
          l.groupInviteNote(_day(context, link.inviteExpires ?? _now())),
          style: small,
        ),
        const SizedBox(height: TbSpace.gap),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                key: const Key('group-invite-send'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.ios_share),
                label: Text(l.groupInviteSend, textAlign: TextAlign.center),
                onPressed: () =>
                    shareInvitation(l.groupInviteMessage(trip.title, invite)),
              ),
            ),
            const SizedBox(width: TbSpace.gap),
            OutlinedButton.icon(
              key: const Key('group-invite-copy'),
              style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
              icon: const Icon(Icons.copy),
              label: Text(l.groupInviteCopy),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                await Clipboard.setData(ClipboardData(text: invite));
                messenger.showSnackBar(
                  SnackBar(content: Text(l.groupInviteCopied)),
                );
              },
            ),
          ],
        ),
      ],
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          key: const Key('group-invite-new'),
          style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
          icon: const Icon(Icons.refresh),
          label: Text(l.groupInviteNew),
          onPressed: _busy || !groupsOpen
              ? null
              : () => _run(() => groupSync!.newInvite(widget.tripId)),
        ),
      ),
      if (inviteOk) Text(l.groupInviteNewNote, style: small),
      const SizedBox(height: TbSpace.section),
      _heading(theme, l.groupWhatShared),
      _whatShared(l, theme),
      const SizedBox(height: TbSpace.gap),
      Text(
        link.expiresAt == null
            ? l.groupKeptBefore
            : l.groupKept(_day(context, link.expiresAt!)),
        key: const Key('group-kept'),
        style: small,
      ),
      const SizedBox(height: TbSpace.section),
      OutlinedButton.icon(
        key: const Key('group-leave'),
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.error,
          minimumSize: const Size.fromHeight(48),
        ),
        icon: const Icon(Icons.link_off),
        label: Text(l.groupLeave),
        onPressed: _busy ? null : () => _leave(l),
      ),
    ];
  }
}

/// Join a trip someone shared: paste their invitation (the whole message
/// is fine), give the name the others will see.
class JoinTripScreen extends StatefulWidget {
  const JoinTripScreen({super.key});

  @override
  State<JoinTripScreen> createState() => _JoinTripScreenState();
}

class _JoinTripScreenState extends State<JoinTripScreen> {
  final _code = TextEditingController();
  final _name = TextEditingController();
  GroupTrouble? _trouble;
  bool _busy = false;
  bool _showErrors = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_name.text.isEmpty) {
      final callMe = GuideProfileScope.maybeOf(context)?.callMe;
      if (callMe != null && groupNameOk(callMe)) _name.text = callMe;
    }
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    super.dispose();
  }

  Future<void> _join(AppLocalizations l) async {
    final code = findInvitation(_code.text);
    if (code == null || !groupNameOk(_name.text)) {
      setState(() => _showErrors = true);
      return;
    }
    final sync = groupSync;
    if (sync == null) {
      setState(() => _trouble = GroupTrouble.off);
      return;
    }
    setState(() {
      _busy = true;
      _trouble = null;
    });
    try {
      final trip = await sync.join(code, _name.text.trim());
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop(trip.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l.groupJoined(trip.title))),
      );
    } on GroupRefused catch (e) {
      if (mounted) setState(() => _trouble = e.trouble);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final open = groupsOpen && groupSync != null;
    final trouble = _trouble;
    final codeBad = _showErrors && findInvitation(_code.text) == null;
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.tripJoin)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(l.groupJoinIntro, key: const Key('join-intro'), style: muted),
            const SizedBox(height: TbSpace.section),
            if (!open)
              TbNotice(
                key: const Key('join-off'),
                tone: TbNoticeTone.info,
                icon: Icons.schedule_outlined,
                message: l.groupOff,
              )
            else ...[
              TbLabelled(
                label: l.groupJoinCode,
                base: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'TB1-…',
                  errorText: codeBad ? l.groupJoinBadCode : null,
                  suffixIcon: IconButton(
                    key: const Key('join-paste'),
                    tooltip: MaterialLocalizations.of(context).pasteButtonLabel,
                    icon: const Icon(Icons.content_paste),
                    onPressed: () async {
                      final data = await Clipboard.getData(
                        Clipboard.kTextPlain,
                      );
                      if (data?.text case final t?) {
                        setState(() => _code.text = findInvitation(t) ?? t);
                      }
                    },
                  ),
                ),
                field: (d) => TextField(
                  key: const Key('join-code'),
                  controller: _code,
                  autocorrect: false,
                  enableSuggestions: false,
                  minLines: 1,
                  maxLines: 3,
                  onChanged: (_) => setState(() {}),
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              TbLabelled(
                label: l.groupYourName,
                base: InputDecoration(
                  border: const OutlineInputBorder(),
                  errorText: _showErrors && !groupNameOk(_name.text)
                      ? l.groupNameInvalid
                      : null,
                ),
                field: (d) => TextField(
                  key: const Key('join-name'),
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  maxLength: 40,
                  onChanged: (_) => setState(() {}),
                  onSubmitted: (_) => _join(l),
                  decoration: d,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
              FilledButton.icon(
                key: const Key('join-go'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                ),
                icon: _busy
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.login),
                label: Text(l.groupJoinButton),
                onPressed: _busy ? null : () => _join(l),
              ),
            ],
            if (trouble != null) ...[
              const SizedBox(height: TbSpace.gap),
              TbNotice(
                key: const Key('join-trouble'),
                tone: trouble == GroupTrouble.offline
                    ? TbNoticeTone.info
                    : TbNoticeTone.error,
                message: groupTroubleText(l, trouble),
              ),
            ],
            const SizedBox(height: TbSpace.section),
          ],
        ),
      ),
    );
  }
}
