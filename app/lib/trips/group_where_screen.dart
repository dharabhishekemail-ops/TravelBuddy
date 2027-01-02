/// GRP-03: the page "Where everyone is" of a shared trip: the meeting point
/// with its time, each member's position as last sent (or that they do not
/// show it), estimated walks, and this phone's own choice to show where it
/// is, for a time, while the app is open.
library;

import 'dart:async';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../location/directions.dart';
import '../location/here.dart';
import '../theme/tb_field.dart';
import '../theme/tb_layout.dart';
import '../theme/tb_theme.dart' show weighted;
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';
import 'group_where.dart';
import 'shared_trip.dart';
import 'shared_trip_screen.dart' show groupTroubleText;

/// Miles in the few countries that give walking distances in them.
bool usesMiles(Locale locale) =>
    const {'US', 'GB', 'LR', 'MM'}.contains(locale.countryCode);

/// A distance as a traveller reads it: metres under a kilometre (to 10 m),
/// then kilometres; miles where they are used.
String distanceText(AppLocalizations l, Locale locale, double meters) {
  String n(double v, int digits) {
    try {
      return (NumberFormat.decimalPattern(
        locale.toLanguageTag(),
      )..maximumFractionDigits = digits).format(v);
    } on Object {
      return v.toStringAsFixed(digits);
    }
  }

  if (usesMiles(locale)) {
    final mi = meters / 1609.344;
    return l.distMiles(n(mi < 0.1 ? 0.1 : mi, mi < 10 ? 1 : 0));
  }
  if (meters < 1000) {
    return l.distMeters(n(((meters / 10).round() * 10).toDouble(), 0));
  }
  final km = meters / 1000;
  return l.distKm(n(km, km < 10 ? 1 : 0));
}

/// Joins a short phrase with non-breaking spaces ("4:43 PM").
String keepTogether(String s) => s.replaceAll(' ', '\u00A0');

/// The rule the server applies to a meeting point's label.
bool pointLabelOk(String label) {
  final t = label.trim();
  return t.isNotEmpty &&
      t.length <= 80 &&
      !RegExp(r'[\u0000-\u001f\u007f]').hasMatch(t);
}

/// The next time of day [t] from [now]: today, or tomorrow if it has passed.
DateTime nextAt(TimeOfDay t, DateTime now) {
  final local = now.toLocal();
  var at = DateTime(local.year, local.month, local.day, t.hour, t.minute);
  if (!at.isAfter(local)) at = at.add(const Duration(days: 1));
  return at;
}

class GroupWhereScreen extends StatefulWidget {
  const GroupWhereScreen({super.key, required this.tripId, this.now});

  final String tripId;

  /// The clock; tests replace it.
  final DateTime Function()? now;

  @override
  State<GroupWhereScreen> createState() => _GroupWhereScreenState();
}

class _GroupWhereScreenState extends State<GroupWhereScreen> {
  GroupTrouble? _trouble;
  HereProblem? _here;
  bool _busy = false;
  Duration _for = whereChoices.first;
  Timer? _poll;

  DateTime _now() => (widget.now ?? groupWhere?.clock ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    groupWhere?.addListener(_changed);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(_refresh());
      // While the page is open it follows the others.
      _poll = Timer.periodic(const Duration(seconds: 30), (_) => _refresh());
    });
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _poll?.cancel();
    groupWhere?.removeListener(_changed);
    super.dispose();
  }

  Future<void> _refresh() async {
    final s = groupWhere;
    if (s == null || _busy) return;
    try {
      await s.refresh(widget.tripId, Localizations.localeOf(context));
      if (mounted && _trouble != null) setState(() => _trouble = null);
    } on GroupRefused catch (e) {
      if (mounted) setState(() => _trouble = e.trouble);
    }
  }

  Future<void> _run(Future<void> Function() work) async {
    if (groupWhere == null) return;
    setState(() {
      _busy = true;
      _trouble = null;
      _here = null;
    });
    try {
      await work();
    } on GroupRefused catch (e) {
      if (mounted) setState(() => _trouble = e.trouble);
    } on HereUnavailable catch (e) {
      if (mounted) setState(() => _here = e.problem);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _clockText(DateTime t) {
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

  /// A time that never breaks before AM / PM at large text.
  String _clock(DateTime t) => keepTogether(_clockText(t));

  Future<void> _setPoint(AppLocalizations l, GroupMeetingPoint? current) async {
    final result = await showDialog<(String, DateTime?)>(
      context: context,
      builder: (_) => _PointDialog(
        label: current?.label ?? '',
        meetAt: current?.meetAt?.isAfter(_now()) ?? false
            ? current!.meetAt
            : null,
        now: _now,
        clock: _clock,
      ),
    );
    if (result == null || !mounted) return;
    final locale = Localizations.localeOf(context);
    await _run(
      () => groupWhere!.setPoint(widget.tripId, result.$1, result.$2, locale),
    );
  }

  Future<void> _walkTo(double lat, double lng) => openRoute(
    TravelRoute(to: '$lat,$lng', mode: TravelMode.walking),
    Theme.of(context).platform,
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context);
    final small = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final service = groupWhere;
    final link = service?.sync.groups.link(widget.tripId);
    final where = service?.last(widget.tripId);
    final until = service?.sharingUntil(widget.tripId);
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
          key: const Key('where-trouble'),
          tone: t == GroupTrouble.offline
              ? TbNoticeTone.info
              : TbNoticeTone.error,
          icon: t == GroupTrouble.offline ? Icons.cloud_off : null,
          message: groupTroubleText(l, t),
        ),
        const SizedBox(height: TbSpace.section),
      ]);
    }
    if (_here case final p?) {
      children.addAll([
        TbNotice(
          key: const Key('where-here-problem'),
          tone: TbNoticeTone.error,
          icon: Icons.location_off_outlined,
          message: switch (p) {
            HereProblem.off => l.hereOff,
            HereProblem.denied => l.hereDenied,
            HereProblem.failed => l.hereFailed,
          },
          actionLabel: p == HereProblem.failed ? null : l.hereOpenSettings,
          onAction: p == HereProblem.failed
              ? null
              : () => locator.openSettings(p),
        ),
        const SizedBox(height: TbSpace.section),
      ]);
    }

    if (service == null || link == null || link.gone) {
      children.add(
        TbNotice(
          key: const Key('where-gone'),
          tone: TbNoticeTone.info,
          icon: Icons.link_off,
          message: l.groupGone,
        ),
      );
    } else {
      final point = where?.point;
      final mine = where?.of(link.memberId);
      children.addAll([
        heading(l.groupPointTitle),
        _pointCard(l, theme, point, link),
        const SizedBox(height: TbSpace.section),
        heading(l.groupEveryone),
        TbRowGroup(
          children: [
            for (final m in link.members)
              _member(l, locale, m, link, where, point, mine),
          ],
        ),
        const SizedBox(height: TbSpace.gap),
        Text(l.groupWalkNote, key: const Key('where-walk-note'), style: small),
        const SizedBox(height: TbSpace.section),
        heading(l.groupYourLocation),
        _mineCard(l, theme, until),
      ]);
    }
    children.add(const SizedBox(height: TbSpace.section));
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.groupWhereTitle)),
      body: PageColumn(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            key: const Key('where-list'),
            padding: kPagePadding,
            physics: const AlwaysScrollableScrollPhysics(),
            children: children,
          ),
        ),
      ),
    );
  }

  Widget _pointCard(
    AppLocalizations l,
    ThemeData theme,
    GroupMeetingPoint? point,
    GroupLink link,
  ) {
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final busy = _busy || !groupsOpen;
    if (point == null) {
      return Card(
        key: const Key('where-point-none'),
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(TbSpace.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.groupPointNone, style: muted),
              const SizedBox(height: TbSpace.gap),
              FilledButton.tonalIcon(
                key: const Key('where-point-set'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.flag_outlined),
                label: Text(l.groupPointSetHere, textAlign: TextAlign.center),
                onPressed: busy ? null : () => _setPoint(l, null),
              ),
            ],
          ),
        ),
      );
    }
    final mineSet = point.by == link.memberId;
    return Card(
      key: const Key('where-point'),
      margin: EdgeInsets.zero,
      color: scheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          TbSpace.card,
          TbSpace.card,
          TbSpace.card,
          TbSpace.card - 4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(Icons.flag, color: scheme.onPrimaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        point.label,
                        key: const Key('where-point-label-text'),
                        style: weighted(
                          theme.textTheme.titleMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                          FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        point.meetAt == null
                            ? l.groupPointNoTime
                            : l.groupPointAt(_clock(point.meetAt!)),
                        key: const Key('where-point-time-text'),
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        mineSet
                            ? l.groupPointByYou(_clock(point.at))
                            : l.groupPointBy(point.byName, _clock(point.at)),
                        key: const Key('where-point-by'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: TbSpace.gap),
            FilledButton.icon(
              key: const Key('where-point-walk'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.directions_walk),
              label: Text(l.groupPointWalk),
              onPressed: () => _walkTo(point.lat, point.lng),
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TextButton.icon(
                  key: const Key('where-point-move'),
                  style: TextButton.styleFrom(
                    foregroundColor: scheme.onPrimaryContainer,
                    minimumSize: const Size(48, 48),
                  ),
                  icon: const Icon(Icons.my_location),
                  label: Text(l.groupPointMoveHere),
                  onPressed: busy ? null : () => _setPoint(l, point),
                ),
                TextButton.icon(
                  key: const Key('where-point-clear'),
                  style: TextButton.styleFrom(
                    foregroundColor: scheme.onPrimaryContainer,
                    minimumSize: const Size(48, 48),
                  ),
                  icon: const Icon(Icons.close),
                  label: Text(l.groupPointClear),
                  onPressed: _busy
                      ? null
                      : () => _run(() => groupWhere!.clearPoint(widget.tripId)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _member(
    AppLocalizations l,
    Locale locale,
    GroupMember m,
    GroupLink link,
    GroupWhere? where,
    GroupMeetingPoint? point,
    GroupPosition? mine,
  ) {
    final me = m.id == link.memberId;
    final p = where?.of(m.id);
    final parts = <String>[];
    if (p == null) {
      parts.add(me ? l.groupYouNotShowing : l.groupNotShowing);
    } else {
      // Where the walk goes: to the meeting point, else (for the others)
      // from this phone's own position.
      final (toLat, toLng, toPoint) = point != null
          ? (point.lat, point.lng, true)
          : (!me && mine != null)
          ? (mine.lat, mine.lng, false)
          : (null, null, false);
      if (toLat != null && toLng != null) {
        final meters = metersBetween(p.lat, p.lng, toLat, toLng);
        final minutes = walkMinutes(meters);
        parts.add(
          minutes > maxWalkMinutes
              ? l.groupAway(distanceText(l, locale, meters))
              : toPoint
              ? l.groupWalkToPoint(minutes)
              : l.groupWalkFromYou(minutes),
        );
      }
      final age = _now().toUtc().difference(p.at);
      parts.add(
        age >= whereFresh
            ? l.groupLastSeen(_clock(p.at))
            : age.inMinutes < 1
            ? l.groupUpdatedNow
            : l.groupUpdatedAgo(age.inMinutes),
      );
    }
    // An old position looks old: never as if the member were there now.
    final stale = p != null && _now().toUtc().difference(p.at) >= whereFresh;
    final scheme = Theme.of(context).colorScheme;
    final row = TbRow(
      key: Key('where-member-${m.id}'),
      icon: p == null
          ? Icons.location_off_outlined
          : stale
          ? Icons.history
          : me
          ? Icons.my_location
          : Icons.person_pin_circle_outlined,
      iconColor: p == null
          ? null
          : stale
          ? scheme.onSurfaceVariant
          : scheme.primary,
      title: me ? l.groupMe(m.name) : m.name,
      subtitle: parts.join(' · '),
      onTap: p == null || me ? null : () => _walkTo(p.lat, p.lng),
    );
    return p == null || me
        ? row
        : Semantics(hint: l.groupOnMap(m.name), child: row);
  }

  Widget _mineCard(AppLocalizations l, ThemeData theme, DateTime? until) {
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    if (until != null) {
      return Card(
        key: const Key('where-showing'),
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(TbSpace.card),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.share_location, color: scheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.groupShowingUntil(_clock(until)),
                      key: const Key('where-showing-until'),
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: TbSpace.gap),
              Text(l.groupShowingNote, style: muted),
              const SizedBox(height: TbSpace.gap),
              OutlinedButton.icon(
                key: const Key('where-stop'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.location_disabled),
                label: Text(l.groupStopShowing),
                onPressed: _busy
                    ? null
                    : () => _run(() => groupWhere!.stop(widget.tripId)),
              ),
            ],
          ),
        ),
      );
    }
    return Card(
      key: const Key('where-not-showing'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TbSpace.card),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.groupShowIntro, style: muted),
            const SizedBox(height: TbSpace.section),
            Wrap(
              spacing: TbSpace.gap,
              runSpacing: TbSpace.gap,
              children: [
                for (final d in whereChoices)
                  ChoiceChip(
                    key: Key('where-for-${d.inHours}'),
                    label: Text(l.groupShowHours(d.inHours)),
                    selected: _for == d,
                    onSelected: (_) => setState(() => _for = d),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            FilledButton.icon(
              key: const Key('where-show'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              icon: _busy
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.share_location),
              label: Text(l.groupShowButton),
              onPressed: _busy || !groupsOpen
                  ? null
                  : () {
                      final locale = Localizations.localeOf(context);
                      _run(
                        () => groupWhere!.start(widget.tripId, _for, locale),
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}

/// The meeting point's name and time; it owns its text field.
class _PointDialog extends StatefulWidget {
  const _PointDialog({
    required this.label,
    required this.meetAt,
    required this.now,
    required this.clock,
  });

  final String label;
  final DateTime? meetAt;
  final DateTime Function() now;
  final String Function(DateTime) clock;

  @override
  State<_PointDialog> createState() => _PointDialogState();
}

class _PointDialogState extends State<_PointDialog> {
  late final _label = TextEditingController(text: widget.label);
  late DateTime? _meetAt = widget.meetAt;
  bool _showErrors = false;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(l.groupPointDialogTitle),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.groupPointHereNote,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: TbSpace.section),
          TbLabelled(
            label: l.groupPointLabel,
            base: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: l.groupPointLabelHint,
              errorText: _showErrors && !pointLabelOk(_label.text)
                  ? l.groupPointLabelInvalid
                  : null,
            ),
            field: (d) => TextField(
              key: const Key('where-point-label'),
              controller: _label,
              maxLength: 80,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) => setState(() {}),
              decoration: d,
            ),
          ),
          const SizedBox(height: TbSpace.gap),
          Text(l.groupPointTime, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Wrap(
            spacing: TbSpace.gap,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              OutlinedButton.icon(
                key: const Key('where-point-time'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 48),
                ),
                icon: const Icon(Icons.schedule),
                label: Text(
                  _meetAt == null
                      ? l.groupPointPickTime
                      : l.groupPointAt(widget.clock(_meetAt!)),
                ),
                onPressed: () async {
                  final t = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.fromDateTime(
                      (_meetAt ?? widget.now().add(const Duration(minutes: 30)))
                          .toLocal(),
                    ),
                  );
                  if (t != null && mounted) {
                    setState(() => _meetAt = nextAt(t, widget.now()));
                  }
                },
              ),
              if (_meetAt != null)
                TextButton(
                  key: const Key('where-point-time-remove'),
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: () => setState(() => _meetAt = null),
                  child: Text(l.groupPointRemoveTime),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          key: const Key('where-point-cancel'),
          onPressed: () => Navigator.pop(context),
          child: Text(l.actionCancel),
        ),
        FilledButton(
          key: const Key('where-point-save'),
          onPressed: () {
            if (!pointLabelOk(_label.text)) {
              setState(() => _showErrors = true);
              return;
            }
            Navigator.pop(context, (_label.text.trim(), _meetAt));
          },
          child: Text(l.groupPointSave),
        ),
      ],
    );
  }
}
