/// GRP-04: group decisions.
///
/// A member of a shared trip asks the group a question with two to six
/// options (Lina can draft them, with opening hours and walking times in a
/// note).  Each member has one vote and can change it until the vote is
/// counted.  Members may declare needs for group choices (step-free access,
/// vegetarian, vegan, halal, gluten-free); an option marked as not meeting a
/// need a member declared is ruled out, with the reason, and votes for it
/// do not count.  The result is worked out once, on TravelBuddy's server,
/// so every phone and Lina show the same count: the most votes among the
/// options not ruled out, or a tie.
library;

import 'package:material_ui/material_ui.dart';

import 'shared_trip.dart';

/// A need a member may declare for group choices, as the server names it.
enum GroupNeed {
  stepFree,
  vegetarian,
  vegan,
  halal,
  glutenFree;

  static GroupNeed? byWire(Object? v) {
    for (final n in values) {
      if (n.name == v) return n;
    }
    return null;
  }
}

List<GroupNeed> _needs(Object? v) => [
  for (final n in (v as List?) ?? const []) ?GroupNeed.byWire(n),
];

/// Who, by name.
typedef GroupPerson = ({String id, String name});

List<GroupPerson> _people(Object? v) => [
  for (final p in (v as List?) ?? const [])
    if (p is Map && p['id'] is String && p['name'] is String)
      (id: p['id']! as String, name: p['name']! as String),
];

/// One member's declared needs.
class MemberNeeds {
  const MemberNeeds(this.memberId, this.name, this.needs);
  final String memberId;
  final String name;
  final List<GroupNeed> needs;
}

/// Why an option is ruled out: [name] declared [need].
class RuledOut {
  const RuledOut(this.memberId, this.name, this.need);
  final String memberId;
  final String name;
  final GroupNeed need;
}

class VoteOption {
  const VoteOption({
    required this.label,
    this.note,
    this.fails = const [],
    this.ruledOut = const [],
    this.votes = const [],
  });

  final String label;

  /// Opening hours, walking time: what Lina or the member wrote.
  final String? note;

  /// The needs this option does not meet, as whoever asked marked them.
  final List<GroupNeed> fails;
  final List<RuledOut> ruledOut;
  final List<GroupPerson> votes;

  bool get isRuledOut => ruledOut.isNotEmpty;

  Map<String, Object?> toJson() => {
    'label': label,
    if (note != null) 'note': note,
    'fails': [for (final n in fails) n.name],
  };
}

class GroupPoll {
  const GroupPoll({
    required this.id,
    required this.question,
    required this.by,
    required this.byName,
    required this.at,
    required this.options,
    required this.closed,
    required this.counted,
    required this.waiting,
    this.closesAt,
    this.closedAt,
    this.closedBy,
    this.closedByName,
    this.winner,
    this.tied = const [],
  });

  final String id;
  final String question;
  final String by;
  final String byName;
  final DateTime at;
  final DateTime? closesAt;
  final bool closed;
  final DateTime? closedAt;

  /// Who counted it; null when it closed on its time.
  final String? closedBy;
  final String? closedByName;
  final List<VoteOption> options;

  /// Votes that count (not for an option ruled out).
  final int counted;

  /// The option with the most counted votes, when only one has the most.
  final int? winner;

  /// The options level on the most votes.
  final List<int> tied;

  /// Members whose vote does not count yet.
  final List<GroupPerson> waiting;

  /// The option [memberId] voted for, if any.
  int? choiceOf(String memberId) {
    for (final (i, o) in options.indexed) {
      if (o.votes.any((v) => v.id == memberId)) return i;
    }
    return null;
  }

  static GroupPoll? fromJson(Object? v) {
    if (v is! Map) return null;
    final r = (v['result'] as Map?) ?? const {};
    DateTime? time(Object? t) =>
        t is String ? DateTime.tryParse(t)?.toUtc() : null;
    return GroupPoll(
      id: v['id']! as String,
      question: v['question']! as String,
      by: v['by']! as String,
      byName: (v['byName'] as String?) ?? '',
      at: time(v['at']) ?? DateTime.utc(2000),
      closesAt: time(v['closesAt']),
      closed: v['closed'] == true,
      closedAt: time(v['closedAt']),
      closedBy: v['closedBy'] as String?,
      closedByName: v['closedByName'] as String?,
      options: [
        for (final o in (v['options'] as List?) ?? const [])
          if (o is Map && o['label'] is String)
            VoteOption(
              label: o['label']! as String,
              note: o['note'] as String?,
              fails: _needs(o['fails']),
              ruledOut: [
                for (final x in (o['ruledOut'] as List?) ?? const [])
                  if (x is Map && GroupNeed.byWire(x['need']) != null)
                    RuledOut(
                      '${x['id']}',
                      '${x['name']}',
                      GroupNeed.byWire(x['need'])!,
                    ),
              ],
              votes: _people(o['votes']),
            ),
      ],
      counted: (r['counted'] as int?) ?? 0,
      winner: r['winner'] as int?,
      tied: [for (final i in (r['tied'] as List?) ?? const []) i as int],
      waiting: _people(r['waiting']),
    );
  }
}

/// The group's vote and the needs its members declared.
class GroupVote {
  const GroupVote({this.needs = const [], this.poll});
  final List<MemberNeeds> needs;
  final GroupPoll? poll;

  /// What [memberId] declared.
  List<GroupNeed> needsOf(String memberId) => [
    for (final m in needs)
      if (m.memberId == memberId) ...m.needs,
  ];

  factory GroupVote.fromJson(Map<String, Object?> j) => GroupVote(
    needs: [
      for (final m in (j['needs'] as List?) ?? const [])
        if (m is Map && m['id'] is String)
          MemberNeeds(m['id']! as String, '${m['name']}', _needs(m['needs'])),
    ],
    poll: GroupPoll.fromJson(j['poll']),
  );
}

/// How long a vote may stay open, as a member chooses; null: until someone
/// counts it.
const voteChoices = <Duration?>[
  Duration(minutes: 30),
  Duration(hours: 1),
  Duration(hours: 3),
  null,
];

/// The rules the server applies to what a member types.
bool voteTextOk(String s, int max) {
  final t = s.trim();
  return t.isNotEmpty &&
      t.length <= max &&
      !RegExp(r'[\u0000-\u001f\u007f]').hasMatch(t);
}

/// The group's vote and needs of shared trips, through the server.
class GroupVoteService extends ChangeNotifier {
  GroupVoteService({required this.sync, DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final GroupSync sync;
  final DateTime Function() _now;
  final Map<String, GroupVote> _last = {};

  DateTime Function() get clock => _now;

  /// The last answer for a trip, if any.
  GroupVote? last(String tripId) => _last[tripId];

  /// This phone's member id in the trip's group.
  String? me(String tripId) => sync.groups.link(tripId)?.memberId;

  Future<GroupVote> _call(String tripId, Map<String, Object?> body) async {
    final v = GroupVote.fromJson(await sync.memberCall('vote', tripId, body));
    _last[tripId] = v;
    notifyListeners();
    return v;
  }

  /// Reads the vote and needs.
  Future<GroupVote> refresh(String tripId) => _call(tripId, const {});

  /// Asks the group [question]; [open] (when not null) is how long votes
  /// are taken.
  Future<GroupVote> ask(
    String tripId,
    String question,
    List<VoteOption> options, {
    Duration? open,
  }) => _call(tripId, {
    'op': 'open',
    'poll': {
      'question': question.trim(),
      'options': [for (final o in options) o.toJson()],
      if (open != null) 'closesAt': _now().toUtc().add(open).toIso8601String(),
    },
  });

  /// Votes for option [option] (null withdraws the vote).
  Future<GroupVote> cast(String tripId, String pollId, int? option) =>
      _call(tripId, {'op': 'cast', 'pollId': pollId, 'option': option});

  /// Counts the votes now: nobody can vote after.
  Future<GroupVote> count(String tripId, String pollId) =>
      _call(tripId, {'op': 'close', 'pollId': pollId});

  /// Declares this member's needs for group choices.
  Future<GroupVote> setNeeds(String tripId, List<GroupNeed> needs) =>
      _call(tripId, {
        'op': 'needs',
        'needs': [
          for (final n in GroupNeed.values)
            if (needs.contains(n)) n.name,
        ],
      });
}

/// The app's service, set in main; null when sharing is not set up.
GroupVoteService? groupVote;
