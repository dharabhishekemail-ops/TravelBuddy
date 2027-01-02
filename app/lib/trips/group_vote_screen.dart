/// GRP-04: the page "Group decisions" of a shared trip: the question the
/// group is voting on, each option with who voted for it, options left out
/// because they do not meet a member's declared need (and why), the count,
/// and this phone's own needs for group choices; and the page that asks the
/// group a new question.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted;
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import 'group_vote.dart';
import 'group_where_screen.dart' show keepTogether;
import 'shared_trip.dart';
import 'shared_trip_screen.dart' show groupTroubleText;

/// A need as a chip and a reason show it.
String needText(AppLocalizations l, GroupNeed n) => switch (n) {
  GroupNeed.stepFree => l.needStepFree,
  GroupNeed.vegetarian => l.needVegetarian,
  GroupNeed.vegan => l.needVegan,
  GroupNeed.halal => l.needHalal,
  GroupNeed.glutenFree => l.needGlutenFree,
};

/// The result in one line, as the page and the sharing row say it.
String voteResultText(AppLocalizations l, GroupPoll p) {
  if (p.winner case final w?) return l.voteDecided(p.options[w].label);
  if (p.tied.isNotEmpty) {
    return l.voteTie(p.tied.map((i) => p.options[i].label).join(' · '));
  }
  return l.voteNoVotes;
}

class GroupVoteScreen extends StatefulWidget {
  const GroupVoteScreen({super.key, required this.tripId});

  final String tripId;

  @override
  State<GroupVoteScreen> createState() => _GroupVoteScreenState();
}

class _GroupVoteScreenState extends State<GroupVoteScreen> {
  GroupTrouble? _trouble;
  bool _busy = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    groupVote?.addListener(_changed);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_refresh());
      // While the page is open it follows the others' votes.
      _timer = Timer.periodic(const Duration(seconds: 20), (_) => _refresh());
    });
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _timer?.cancel();
    groupVote?.removeListener(_changed);
    super.dispose();
  }

  Future<void> _refresh() async {
    final s = groupVote;
    if (s == null || _busy) return;
    try {
      await s.refresh(widget.tripId);
      if (mounted && _trouble != null) setState(() => _trouble = null);
    } on GroupRefused catch (e) {
      if (mounted) setState(() => _trouble = e.trouble);
    }
  }

  Future<void> _run(Future<void> Function(GroupVoteService s) work) async {
    final s = groupVote;
    if (s == null) return;
    setState(() {
      _busy = true;
      _trouble = null;
    });
    try {
      await work(s);
    } on GroupRefused catch (e) {
      if (mounted) setState(() => _trouble = e.trouble);
      // Someone else changed it: show them the latest.
      if (e.trouble == GroupTrouble.voteChanged) {
        try {
          await s.refresh(widget.tripId);
        } on GroupRefused {
          // The notice already says what went wrong.
        }
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _clock(DateTime t) {
    final ml = MaterialLocalizations.of(context);
    final local = t.toLocal();
    final clock = ml.formatTimeOfDay(
      TimeOfDay.fromDateTime(local),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    final today = (groupVote?.clock ?? DateTime.now)().toLocal();
    final sameDay =
        local.year == today.year &&
        local.month == today.month &&
        local.day == today.day;
    return keepTogether(
      sameDay ? clock : '${ml.formatShortMonthDay(local)}, $clock',
    );
  }

  Future<void> _ask(GroupVote? vote) async {
    final sent = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => NewVoteScreen(
          tripId: widget.tripId,
          needs: {for (final m in vote?.needs ?? const []) ...m.needs},
        ),
      ),
    );
    if (sent == true && mounted) setState(() => _trouble = null);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final service = groupVote;
    final link = service?.sync.groups.link(widget.tripId);
    final vote = service?.last(widget.tripId);
    final children = <Widget>[];
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.gap),
      child: Text(
        text,
        style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
      ),
    );

    if (_trouble case final t?) {
      children.addAll([
        TbNotice(
          key: const Key('vote-trouble'),
          tone: t == GroupTrouble.offline || t == GroupTrouble.voteChanged
              ? TbNoticeTone.info
              : TbNoticeTone.error,
          icon: t == GroupTrouble.offline ? Icons.cloud_off : null,
          message: t == GroupTrouble.voteChanged
              ? l.voteChanged
              : groupTroubleText(l, t),
        ),
        const SizedBox(height: TbSpace.section),
      ]);
    }
    if (service == null || link == null || link.gone) {
      children.add(
        TbNotice(
          key: const Key('vote-gone'),
          tone: TbNoticeTone.info,
          icon: Icons.link_off,
          message: l.groupGone,
        ),
      );
    } else {
      final poll = vote?.poll;
      children.addAll([
        if (poll == null)
          _none(l, theme, vote)
        else
          ..._poll(l, theme, poll, link, vote!),
        const SizedBox(height: TbSpace.section),
        heading(l.voteNeedsTitle),
        _needs(l, theme, link, vote),
      ]);
    }
    children.add(const SizedBox(height: TbSpace.section));
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.voteTitle)),
      body: PageColumn(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            key: const Key('vote-list'),
            padding: kPagePadding,
            physics: const AlwaysScrollableScrollPhysics(),
            children: children,
          ),
        ),
      ),
    );
  }

  Widget _none(AppLocalizations l, ThemeData theme, GroupVote? vote) => Card(
    key: const Key('vote-none'),
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(TbSpace.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.how_to_vote_outlined,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: TbSpace.gap),
              Expanded(
                child: Text(
                  l.voteNone,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: TbSpace.gap),
          FilledButton.icon(
            key: const Key('vote-ask'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            icon: const Icon(Icons.add_comment_outlined),
            label: Text(l.voteAsk, textAlign: TextAlign.center),
            onPressed: _busy || !groupsOpen ? null : () => _ask(vote),
          ),
        ],
      ),
    ),
  );

  List<Widget> _poll(
    AppLocalizations l,
    ThemeData theme,
    GroupPoll p,
    GroupLink link,
    GroupVote vote,
  ) {
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final me = link.memberId;
    final mine = p.choiceOf(me);
    final asked = p.by == me ? l.voteAskedByYou : l.voteAskedBy(p.byName);
    final when = p.closed
        ? (p.closedByName == null
              ? l.voteClosedAt(_clock(p.closedAt ?? p.at))
              : l.voteCountedBy(
                  p.closedBy == me
                      ? l.groupMe(p.closedByName!)
                      : p.closedByName!,
                  _clock(p.closedAt ?? p.at),
                ))
        : (p.closesAt == null
              ? l.voteOpenUntilCounted
              : l.voteClosesAt(_clock(p.closesAt!)));
    final members = link.members.length;
    final voted = members - p.waiting.length;
    return [
      Card(
        key: const Key('vote-poll'),
        margin: EdgeInsets.zero,
        color: p.closed ? scheme.primaryContainer : null,
        child: Padding(
          padding: const EdgeInsets.all(TbSpace.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                p.question,
                key: const Key('vote-question'),
                style: weighted(
                  theme.textTheme.titleLarge,
                  FontWeight.w600,
                ).copyWith(color: p.closed ? scheme.onPrimaryContainer : null),
              ),
              const SizedBox(height: 4),
              Text(
                '$asked · $when',
                key: const Key('vote-when'),
                style: p.closed
                    ? theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onPrimaryContainer,
                      )
                    : muted,
              ),
              const SizedBox(height: TbSpace.gap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    p.closed
                        ? (p.winner == null
                              ? Icons.balance
                              : Icons.emoji_events_outlined)
                        : Icons.how_to_vote_outlined,
                    color: p.closed
                        ? scheme.onPrimaryContainer
                        : scheme.primary,
                  ),
                  const SizedBox(width: TbSpace.gap),
                  Expanded(
                    child: Text(
                      p.closed
                          ? voteResultText(l, p)
                          : l.voteProgress(voted, members),
                      key: const Key('vote-result'),
                      style:
                          weighted(
                            theme.textTheme.titleMedium,
                            FontWeight.w600,
                          ).copyWith(
                            color: p.closed ? scheme.onPrimaryContainer : null,
                          ),
                    ),
                  ),
                ],
              ),
              if (!p.closed && p.waiting.isNotEmpty) ...[
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 36),
                  child: Text(
                    l.voteWaitingFor(
                      p.waiting
                          .map((w) => w.id == me ? l.groupMe(w.name) : w.name)
                          .join(', '),
                    ),
                    key: const Key('vote-waiting'),
                    style: muted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      const SizedBox(height: TbSpace.section),
      for (final (i, o) in p.options.indexed) ...[
        _OptionTile(
          key: Key('vote-option-$i'),
          option: o,
          mine: mine == i,
          winner: p.closed && p.winner == i,
          enabled: !p.closed && !o.isRuledOut && !_busy && mine != i,
          votesText: l.voteVotes(o.votes.length),
          voters: o.votes
              .map((v) => v.id == me ? l.groupMe(v.name) : v.name)
              .join(', '),
          ruledOut: o.isRuledOut
              ? l.voteRuledOut(
                  o.ruledOut
                      .map(
                        (r) => l.voteNeedReason(
                          r.memberId == me ? l.groupMe(r.name) : r.name,
                          needText(l, r.need),
                        ),
                      )
                      .join(' · '),
                )
              : null,
          yourVote: l.voteYourChoice,
          onTap: () => _run((s) => s.cast(widget.tripId, p.id, i)),
        ),
        const SizedBox(height: TbSpace.gap),
      ],
      const SizedBox(height: TbSpace.gap),
      if (!p.closed) ...[
        FilledButton.tonalIcon(
          key: const Key('vote-count'),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          icon: const Icon(Icons.done_all),
          label: Text(l.voteCount, textAlign: TextAlign.center),
          onPressed: _busy
              ? null
              : () => _run((s) => s.count(widget.tripId, p.id)),
        ),
        if (mine != null) ...[
          const SizedBox(height: TbSpace.gap),
          TextButton.icon(
            key: const Key('vote-withdraw'),
            style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
            icon: const Icon(Icons.undo),
            label: Text(l.voteWithdraw, textAlign: TextAlign.center),
            onPressed: _busy
                ? null
                : () => _run((s) => s.cast(widget.tripId, p.id, null)),
          ),
        ],
      ],
      if (p.closed || p.by == me) ...[
        const SizedBox(height: TbSpace.gap),
        OutlinedButton.icon(
          key: const Key('vote-ask'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
          ),
          icon: const Icon(Icons.add_comment_outlined),
          label: Text(l.voteAskNew, textAlign: TextAlign.center),
          onPressed: _busy || !groupsOpen ? null : () => _ask(vote),
        ),
      ],
    ];
  }

  Widget _needs(
    AppLocalizations l,
    ThemeData theme,
    GroupLink link,
    GroupVote? vote,
  ) {
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final mine = vote?.needsOf(link.memberId) ?? const <GroupNeed>[];
    final others = [
      for (final m in vote?.needs ?? const <MemberNeeds>[])
        if (m.memberId != link.memberId && m.needs.isNotEmpty) m,
    ];
    return Card(
      key: const Key('vote-needs'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.voteNeedsNote, style: muted),
            const SizedBox(height: TbSpace.gap),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final n in GroupNeed.values)
                  FilterChip(
                    key: Key('vote-need-${n.name}'),
                    label: Text(needText(l, n)),
                    selected: mine.contains(n),
                    onSelected: _busy || vote == null
                        ? null
                        : (on) => _run(
                            (s) => s.setNeeds(widget.tripId, [
                              for (final x in GroupNeed.values)
                                if (x == n ? on : mine.contains(x)) x,
                            ]),
                          ),
                  ),
              ],
            ),
            if (others.isNotEmpty) ...[
              const SizedBox(height: TbSpace.card),
              TbRowGroup(
                children: [
                  for (final m in others)
                    TbRow(
                      key: Key('vote-needs-${m.memberId}'),
                      icon: Icons.person_outline,
                      title: m.name,
                      subtitle: m.needs.map((n) => needText(l, n)).join(' · '),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// One option: its name and note, who voted for it, and why it is left out.
class _OptionTile extends StatelessWidget {
  const _OptionTile({
    super.key,
    required this.option,
    required this.mine,
    required this.winner,
    required this.enabled,
    required this.votesText,
    required this.voters,
    required this.ruledOut,
    required this.yourVote,
    required this.onTap,
  });

  final VoteOption option;
  final bool mine;
  final bool winner;
  final bool enabled;
  final String votesText;
  final String voters;
  final String? ruledOut;
  final String yourVote;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final out = ruledOut != null;
    final fg = out ? scheme.onSurfaceVariant : scheme.onSurface;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final selected = mine || winner;
    return Semantics(
      selected: mine,
      button: enabled,
      child: Material(
        color: selected
            ? scheme.secondaryContainer
            : scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(
            color: selected ? scheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.all(TbSpace.card),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    out
                        ? Icons.block
                        : winner
                        ? Icons.emoji_events
                        : mine
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: out ? scheme.onSurfaceVariant : scheme.primary,
                  ),
                ),
                const SizedBox(width: TbSpace.gap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        option.label,
                        style:
                            weighted(
                              theme.textTheme.titleMedium,
                              FontWeight.w600,
                            ).copyWith(
                              color: fg,
                              decoration: out
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                      ),
                      if (option.note case final n?) ...[
                        const SizedBox(height: 2),
                        Text(n, style: muted),
                      ],
                      const SizedBox(height: 6),
                      if (out)
                        Text(
                          ruledOut!,
                          key: const Key('vote-ruled-out'),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.error,
                          ),
                        )
                      else
                        Text(
                          [
                            votesText,
                            if (voters.isNotEmpty) voters,
                            if (mine) yourVote,
                          ].join(' · '),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: selected
                                ? scheme.onSecondaryContainer
                                : scheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                if (!out) ...[
                  const SizedBox(width: TbSpace.gap),
                  Text(
                    '${option.votes.length}',
                    style: weighted(
                      theme.textTheme.headlineSmall,
                      FontWeight.w600,
                    ).copyWith(color: selected ? scheme.primary : fg),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Asks the group a question: 2-6 options, each marked for the needs it does
/// not meet (only needs some member declared are offered), and how long
/// votes are taken.
class NewVoteScreen extends StatefulWidget {
  const NewVoteScreen({super.key, required this.tripId, this.needs = const {}});

  final String tripId;

  /// Needs members of the group declared.
  final Set<GroupNeed> needs;

  @override
  State<NewVoteScreen> createState() => _NewVoteScreenState();
}

class _NewVoteScreenState extends State<NewVoteScreen> {
  final _question = TextEditingController();
  final List<TextEditingController> _options = [
    TextEditingController(),
    TextEditingController(),
  ];
  final List<Set<GroupNeed>> _fails = [{}, {}];
  Duration? _open = voteChoices[1];
  bool _tried = false;
  bool _busy = false;
  GroupTrouble? _trouble;

  @override
  void dispose() {
    _question.dispose();
    for (final c in _options) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _questionOk => voteTextOk(_question.text, 120);

  bool get _optionsOk {
    final labels = [
      for (final c in _options)
        if (c.text.trim().isNotEmpty) c.text.trim(),
    ];
    return labels.length >= 2 &&
        labels.every((t) => voteTextOk(t, 80)) &&
        labels.map((t) => t.toLowerCase()).toSet().length == labels.length;
  }

  Future<void> _send() async {
    setState(() => _tried = true);
    final s = groupVote;
    if (s == null || !_questionOk || !_optionsOk) return;
    setState(() {
      _busy = true;
      _trouble = null;
    });
    try {
      await s.ask(widget.tripId, _question.text, [
        for (final (i, c) in _options.indexed)
          if (c.text.trim().isNotEmpty)
            VoteOption(label: c.text.trim(), fails: _fails[i].toList()),
      ], open: _open);
      if (mounted) Navigator.of(context).pop(true);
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
    final needs = [
      for (final n in GroupNeed.values)
        if (widget.needs.contains(n)) n,
    ];
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.gap),
      child: Text(
        text,
        style: weighted(theme.textTheme.titleMedium, FontWeight.w600),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.voteNewTitle)),
      body: PageColumn(
        child: ListView(
          key: const Key('vote-new-list'),
          padding: kPagePadding,
          children: [
            if (_trouble case final t?) ...[
              TbNotice(
                key: const Key('vote-new-trouble'),
                tone: TbNoticeTone.error,
                message: t == GroupTrouble.voteChanged
                    ? l.voteStillOpen
                    : groupTroubleText(l, t),
              ),
              const SizedBox(height: TbSpace.section),
            ],
            TextField(
              key: const Key('vote-new-question'),
              controller: _question,
              maxLength: 120,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.voteNewQuestion,
                hintText: l.voteNewQuestionHint,
                errorText: _tried && !_questionOk
                    ? l.voteNewNeedQuestion
                    : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: TbSpace.section),
            heading(l.voteNewOptions),
            for (final (i, c) in _options.indexed) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      key: Key('vote-new-option-$i'),
                      controller: c,
                      maxLength: 80,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: l.voteNewOption(i + 1),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (_options.length > 2)
                    IconButton(
                      key: Key('vote-new-remove-$i'),
                      tooltip: l.voteNewRemove,
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(() {
                        _options.removeAt(i).dispose();
                        _fails.removeAt(i);
                      }),
                    ),
                ],
              ),
              if (needs.isNotEmpty) ...[
                Text(l.voteNewDoesNotSuit, style: muted),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final n in needs)
                      FilterChip(
                        key: Key('vote-new-fails-$i-${n.name}'),
                        label: Text(needText(l, n)),
                        selected: _fails[i].contains(n),
                        onSelected: (on) => setState(
                          () => on ? _fails[i].add(n) : _fails[i].remove(n),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: TbSpace.card),
            ],
            if (_tried && !_optionsOk) ...[
              Text(
                l.voteNewNeedOptions,
                key: const Key('vote-new-options-invalid'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
              const SizedBox(height: TbSpace.gap),
            ],
            if (_options.length < 6)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  key: const Key('vote-new-add'),
                  icon: const Icon(Icons.add),
                  label: Text(l.voteNewAdd),
                  onPressed: () => setState(() {
                    _options.add(TextEditingController());
                    _fails.add({});
                  }),
                ),
              ),
            const SizedBox(height: TbSpace.section),
            heading(l.voteNewOpenFor),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (i, d) in voteChoices.indexed)
                  ChoiceChip(
                    key: Key('vote-new-for-$i'),
                    label: Text(switch (d) {
                      null => l.voteForCounted,
                      final d when d.inHours < 1 => l.voteForMinutes(
                        d.inMinutes,
                      ),
                      final d => l.voteForHours(d.inHours),
                    }),
                    selected: _open == d,
                    onSelected: (_) => setState(() => _open = d),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            FilledButton.icon(
              key: const Key('vote-new-send'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.send),
              label: Text(l.voteNewSend, textAlign: TextAlign.center),
              onPressed: _busy || !groupsOpen ? null : _send,
            ),
            const SizedBox(height: TbSpace.section),
          ],
        ),
      ),
    );
  }
}
