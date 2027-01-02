/// GRP-01: a trip shared across phones.
///
/// A trip is shared by an invitation the other traveller accepts.  What is
/// shared: the trip's details (title, destination, place, dates), its plan,
/// its budget, the names of its travellers and its shared costs.  Never the
/// wallet, medicines, child cards, check-ins or conversations.
///
/// Each shared part is an item with a version on the server.  The phone
/// keeps the last version it synced of every item; whatever differs from it
/// on the phone is a change to send, so edits made offline are sent when
/// the phone is back online.  A change made on an older version than the
/// server's comes back as a conflict, and the traveller chooses: keep mine,
/// or use theirs.  Nobody's edit is overwritten without a choice.
library;

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../conversation/worker_client.dart';
import 'models.dart';
import 'trip_book.dart';

typedef ItemMap = Map<String, Map<String, Object?>>;

Object? _sorted(Object? v) => switch (v) {
  final Map<Object?, Object?> m => {
    for (final k in (m.keys.map((e) => '$e').toList()..sort()))
      k: _sorted(m[k]),
  },
  final List<Object?> l => [for (final x in l) _sorted(x)],
  _ => v,
};

/// Two items are the same when their JSON is, whatever the order of keys.
bool sameItem(Object? a, Object? b) =>
    jsonEncode(_sorted(a)) == jsonEncode(_sorted(b));

/// What [t] shares, item by item.  [selfName] names the phone's owner, who
/// is "You" on their own phone and has no stored name.
ItemMap tripItems(Trip t, TripBook book, {String? selfName}) {
  final out = <String, Map<String, Object?>>{
    'trip': {
      'title': t.title,
      'destination': t.destination,
      if (t.place != null) 'place': t.place,
      if (t.start != null) 'start': '${t.start}',
      if (t.end != null) 'end': '${t.end}',
    },
  };
  if (t.plan case final p?) out['plan'] = p.toJson();
  if (t.budget case final b?) out['budget'] = b.toJson();
  if (t.costs case final c?) {
    out['costs'] = {'currency': c.currency};
    for (final e in c.expenses) {
      out['expense:${e.id}'] = e.toJson()..remove('id');
    }
  }
  for (final id in t.travelerIds) {
    final v = book.traveler(id);
    if (v == null) continue;
    final name = v.name ?? (v.isSelf ? selfName : null);
    out['traveler:$id'] = {
      'name': ?name,
      'label': ?v.label,
      if (v.stepFree) 'stepFree': true,
      'childAge': ?v.childAge,
      if (v.ageNotedOn != null) 'ageNotedOn': '${v.ageNotedOn}',
    };
  }
  return out;
}

CalendarDate? _date(Object? v) {
  if (v is! String) return null;
  try {
    return CalendarDate.parse(v);
  } on FormatException {
    return null;
  }
}

/// [base] with every item of [items] applied; an item the phone cannot read
/// keeps what the phone had.
Trip tripFromItems(Trip base, ItemMap items, TripBook book) {
  final core = items['trip'] ?? const {};
  final start = _date(core['start']);
  final end = _date(core['end']);
  final dates = start != null && end != null && !(end < start);
  T? read<T>(String key, T Function(Map<String, Object?>) parse, T? old) {
    final data = items[key];
    if (data == null) return null;
    try {
      return parse(data);
    } on Object {
      return old;
    }
  }

  final expenses = <TripExpense>[];
  final order = [
    for (final e in base.costs?.expenses ?? const <TripExpense>[]) e.id,
  ];
  final ids =
      [
        for (final k in items.keys)
          if (k.startsWith('expense:')) k.substring(8),
      ]..sort((a, b) {
        final ia = order.indexOf(a);
        final ib = order.indexOf(b);
        if (ia >= 0 && ib >= 0) return ia.compareTo(ib);
        if (ia >= 0) return -1;
        if (ib >= 0) return 1;
        return a.compareTo(b);
      });
  for (final id in ids) {
    try {
      expenses.add(TripExpense.fromJson({...items['expense:$id']!, 'id': id}));
    } on Object {
      final old = base.costs?.expenses.where((e) => e.id == id).firstOrNull;
      if (old != null) expenses.add(old);
    }
  }
  final currency = items['costs']?['currency'];
  final costs = currency is String && currency.length == 3
      ? TripCosts(currency: currency, expenses: expenses)
      : (expenses.isEmpty ? null : base.costs);

  final travelers = [
    for (final id in base.travelerIds)
      if (items.containsKey('traveler:$id')) id,
    for (final k in items.keys)
      if (k.startsWith('traveler:') &&
          !base.travelerIds.contains(k.substring(9)))
        k.substring(9),
  ];
  return base.copyWith(
    title: (core['title'] as String?)?.trim().isNotEmpty == true
        ? core['title']! as String
        : null,
    destination: switch (core['destination']) {
      final String d when d.length == 2 => d,
      _ => null,
    },
    place: () => core['place'] as String?,
    start: () => dates ? start : null,
    end: () => dates ? end : null,
    plan: () => read('plan', TripPlan.fromJson, base.plan),
    budget: () => read('budget', TripBudget.fromJson, base.budget),
    costs: () => costs,
    travelerIds: travelers.isEmpty ? base.travelerIds : travelers,
  );
}

/// The travellers of [items], as the phone stores them (the owner's own
/// record is never changed from another phone).
List<Traveler> travelersFromItems(ItemMap items, TripBook book) => [
  for (final MapEntry(:key, :value) in items.entries)
    if (key.startsWith('traveler:') &&
        book.traveler(key.substring(9))?.isSelf != true)
      Traveler(
        id: key.substring(9),
        name: switch (value['name']) {
          final String n when n.trim().isNotEmpty => n.trim(),
          _ => '?',
        },
        label: value['label'] as String?,
        stepFree: value['stepFree'] == true,
        childAge: switch (value['childAge']) {
          final int a when a >= 0 && a <= 17 => a,
          _ => null,
        },
        ageNotedOn: _date(value['ageNotedOn']),
      ),
];

/// One item as last synced: its version, its data, who changed it and when.
class SyncedItem {
  const SyncedItem({required this.v, this.data, this.by, this.at});
  final int v;
  final Map<String, Object?>? data;
  final String? by;
  final DateTime? at;

  Map<String, Object?> toJson() => {
    'v': v,
    'data': data,
    'by': by,
    'at': at?.millisecondsSinceEpoch,
  };

  factory SyncedItem.fromJson(Map<String, Object?> j) => SyncedItem(
    v: j['v']! as int,
    data: (j['data'] as Map?)?.cast<String, Object?>(),
    by: j['by'] as String?,
    at: switch (j['at']) {
      final int ms => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
      _ => null,
    },
  );
}

/// Two edits of the same item: the traveller's and another member's.
class GroupConflict {
  const GroupConflict({
    required this.key,
    required this.mine,
    required this.theirs,
    required this.theirsV,
    this.by,
    this.at,
  });
  final String key;
  final Map<String, Object?>? mine;
  final Map<String, Object?>? theirs;
  final int theirsV;
  final String? by;
  final DateTime? at;

  Map<String, Object?> toJson() => {
    'key': key,
    'mine': mine,
    'theirs': theirs,
    'theirsV': theirsV,
    'by': by,
    'at': at?.millisecondsSinceEpoch,
  };

  factory GroupConflict.fromJson(Map<String, Object?> j) => GroupConflict(
    key: j['key']! as String,
    mine: (j['mine'] as Map?)?.cast<String, Object?>(),
    theirs: (j['theirs'] as Map?)?.cast<String, Object?>(),
    theirsV: j['theirsV']! as int,
    by: j['by'] as String?,
    at: switch (j['at']) {
      final int ms => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
      _ => null,
    },
  );
}

class GroupMember {
  const GroupMember({required this.id, required this.name, this.seenAt});
  final String id;
  final String name;
  final DateTime? seenAt;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'seenAt': seenAt?.millisecondsSinceEpoch,
  };

  factory GroupMember.fromJson(Map<String, Object?> j) => GroupMember(
    id: j['id']! as String,
    name: j['name']! as String,
    seenAt: switch (j['seenAt']) {
      final int ms => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
      _ => null,
    },
  );
}

/// This phone's membership of one shared trip.
class GroupLink {
  const GroupLink({
    required this.tripId,
    required this.groupId,
    required this.memberId,
    required this.secret,
    required this.myName,
    this.seq = 0,
    this.synced = const {},
    this.members = const [],
    this.left = const [],
    this.conflicts = const {},
    this.invite,
    this.inviteExpires,
    this.lastSync,
    this.expiresAt,
    this.gone = false,
  });

  final String tripId;
  final String groupId;
  final String memberId;
  final String secret;
  final String myName;
  final int seq;
  final Map<String, SyncedItem> synced;
  final List<GroupMember> members;

  /// Members who left, latest last.
  final List<GroupMember> left;
  final Map<String, GroupConflict> conflicts;
  final String? invite;
  final DateTime? inviteExpires;
  final DateTime? lastSync;

  /// When the server deletes the shared trip.
  final DateTime? expiresAt;

  /// The phone is no longer a member (it left, or the trip expired): the
  /// trip stays on the phone only.
  final bool gone;

  /// A member's name; null for this phone's owner.
  String? nameOf(String? id) {
    if (id == null || id == memberId) return null;
    return members.where((m) => m.id == id).firstOrNull?.name ??
        left.where((m) => m.id == id).firstOrNull?.name ??
        '?';
  }

  GroupLink copyWith({
    int? seq,
    Map<String, SyncedItem>? synced,
    List<GroupMember>? members,
    List<GroupMember>? left,
    Map<String, GroupConflict>? conflicts,
    String? Function()? invite,
    DateTime? Function()? inviteExpires,
    DateTime? lastSync,
    DateTime? expiresAt,
    bool? gone,
  }) => GroupLink(
    tripId: tripId,
    groupId: groupId,
    memberId: memberId,
    secret: secret,
    myName: myName,
    seq: seq ?? this.seq,
    synced: synced ?? this.synced,
    members: members ?? this.members,
    left: left ?? this.left,
    conflicts: conflicts ?? this.conflicts,
    invite: invite == null ? this.invite : invite(),
    inviteExpires: inviteExpires == null ? this.inviteExpires : inviteExpires(),
    lastSync: lastSync ?? this.lastSync,
    expiresAt: expiresAt ?? this.expiresAt,
    gone: gone ?? this.gone,
  );

  Map<String, Object?> toJson() => {
    'tripId': tripId,
    'groupId': groupId,
    'memberId': memberId,
    'secret': secret,
    'myName': myName,
    'seq': seq,
    'synced': {for (final e in synced.entries) e.key: e.value.toJson()},
    'members': [for (final m in members) m.toJson()],
    'left': [for (final m in left) m.toJson()],
    'conflicts': {for (final e in conflicts.entries) e.key: e.value.toJson()},
    'invite': invite,
    'inviteExpires': inviteExpires?.millisecondsSinceEpoch,
    'lastSync': lastSync?.millisecondsSinceEpoch,
    'expiresAt': expiresAt?.millisecondsSinceEpoch,
    'gone': gone,
  };

  static DateTime? _ms(Object? v) =>
      v is int ? DateTime.fromMillisecondsSinceEpoch(v, isUtc: true) : null;

  factory GroupLink.fromJson(Map<String, Object?> j) => GroupLink(
    tripId: j['tripId']! as String,
    groupId: j['groupId']! as String,
    memberId: j['memberId']! as String,
    secret: j['secret']! as String,
    myName: j['myName']! as String,
    seq: (j['seq'] as int?) ?? 0,
    synced: {
      for (final e in ((j['synced'] as Map?) ?? const {}).entries)
        '${e.key}': SyncedItem.fromJson((e.value as Map).cast()),
    },
    members: [
      for (final m in (j['members'] as List?) ?? const [])
        GroupMember.fromJson((m as Map).cast()),
    ],
    left: [
      for (final m in (j['left'] as List?) ?? const [])
        GroupMember.fromJson((m as Map).cast()),
    ],
    conflicts: {
      for (final e in ((j['conflicts'] as Map?) ?? const {}).entries)
        '${e.key}': GroupConflict.fromJson((e.value as Map).cast()),
    },
    invite: j['invite'] as String?,
    inviteExpires: _ms(j['inviteExpires']),
    lastSync: _ms(j['lastSync']),
    expiresAt: _ms(j['expiresAt']),
    gone: j['gone'] == true,
  );
}

/// The phone's shared trips, one link per trip, in the phone's preferences.
class GroupBook extends ChangeNotifier {
  GroupBook._(this._prefs, this._links);

  static const prefix = 'group.';
  final SharedPreferences _prefs;
  final Map<String, GroupLink> _links;

  static Future<GroupBook>? _shared;
  static Future<GroupBook> shared() => _shared ??= load();

  @visibleForTesting
  static void resetShared() => _shared = null;

  static Future<GroupBook> load() async {
    final prefs = await SharedPreferences.getInstance();
    final links = <String, GroupLink>{};
    for (final k in prefs.getKeys()) {
      if (!k.startsWith(prefix)) continue;
      try {
        final l = GroupLink.fromJson(
          (jsonDecode(prefs.getString(k) ?? 'null') as Map).cast(),
        );
        links[l.tripId] = l;
      } on Object {
        // An unreadable link is dropped: the trip itself is on the phone.
      }
    }
    return GroupBook._(prefs, links);
  }

  List<GroupLink> get links => List.unmodifiable(_links.values);
  GroupLink? link(String tripId) => _links[tripId];

  Future<void> keep(GroupLink l) async {
    _links[l.tripId] = l;
    await _prefs.setString('$prefix${l.tripId}', jsonEncode(l.toJson()));
    notifyListeners();
  }

  Future<void> remove(String tripId) async {
    _links.remove(tripId);
    await _prefs.remove('$prefix$tripId');
    await _prefs.remove('$wherePrefix$tripId');
    notifyListeners();
  }

  /// GRP-03: until when this phone shows the group where it is (null: not
  /// showing, or the time has passed).
  static const wherePrefix = 'groupwhere.';

  DateTime? whereUntil(String tripId, DateTime now) {
    final ms = _prefs.getInt('$wherePrefix$tripId');
    if (ms == null) return null;
    final t = DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
    return t.isAfter(now) ? t : null;
  }

  Future<void> setWhereUntil(String tripId, DateTime? until) async {
    if (until == null) {
      await _prefs.remove('$wherePrefix$tripId');
    } else {
      await _prefs.setInt(
        '$wherePrefix$tripId',
        until.toUtc().millisecondsSinceEpoch,
      );
    }
    notifyListeners();
  }
}

enum GroupTrouble {
  off,
  offline,
  gone,
  invite,
  full,
  tooLarge,
  limit,
  busy,
  rejected,

  /// GRP-04: the vote changed on the server first (counted, replaced, or the
  /// option ruled out): the latest is read again.
  voteChanged,
}

class GroupRefused implements Exception {
  const GroupRefused(this.trouble);
  final GroupTrouble trouble;
  @override
  String toString() => 'GroupRefused($trouble)';
}

/// The result of one sync, for the page to say.
typedef SyncResult = ({int sent, int received, int conflicts});

/// Shares, joins, syncs and leaves trips through TravelBuddy's server.
class GroupSync {
  GroupSync({
    required this.book,
    required this.groups,
    required this.worker,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final TripBook book;
  final GroupBook groups;
  final WorkerClient worker;
  final DateTime Function() _now;

  final Map<String, Future<SyncResult>> _running = {};

  Future<Map<String, Object?>> _post(
    String path,
    Map<String, Object?> body,
  ) async {
    try {
      return await worker.post('/v1/group/$path', body);
    } on WorkerRefused catch (e) {
      throw GroupRefused(switch (e.detail) {
        'group-off' => GroupTrouble.off,
        'group-gone' => GroupTrouble.gone,
        'group-invite-invalid' => GroupTrouble.invite,
        'group-full' => GroupTrouble.full,
        'group-too-large' => GroupTrouble.tooLarge,
        'group-vote-changed' => GroupTrouble.voteChanged,
        'install-cap' || 'address-cap' => GroupTrouble.limit,
        _ => switch (e.reason) {
          LiveRefusal.offline => GroupTrouble.offline,
          LiveRefusal.busy || LiveRefusal.notConfigured => GroupTrouble.busy,
          LiveRefusal.off => GroupTrouble.off,
          _ => GroupTrouble.rejected,
        },
      });
    }
  }

  Map<String, Object?> _access(GroupLink l) => {
    'groupId': l.groupId,
    'memberId': l.memberId,
    'secret': l.secret,
  };

  static DateTime? _time(Object? v) => switch (v) {
    final int ms => DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true),
    final String s => DateTime.tryParse(s)?.toUtc(),
    _ => null,
  };

  static List<GroupMember> _members(Object? v) => [
    for (final m in (v as List?) ?? const [])
      if (m is Map && m['id'] is String && m['name'] is String)
        GroupMember(
          id: m['id']! as String,
          name: m['name']! as String,
          seenAt: _time(m['seenAt'] ?? m['at']),
        ),
  ];

  static Map<String, SyncedItem> _items(Object? v) => {
    for (final e in ((v as Map?) ?? const {}).entries)
      if (e.value is Map)
        '${e.key}': SyncedItem(
          v: (e.value as Map)['v'] as int? ?? 0,
          data: ((e.value as Map)['data'] as Map?)?.cast<String, Object?>(),
          by: (e.value as Map)['by'] as String?,
          at: _time((e.value as Map)['at']),
        ),
  };

  /// Shares [tripId] as [name]; returns the link with its invitation.
  Future<GroupLink> share(String tripId, String name) async {
    final trip = book.trip(tripId);
    if (trip == null) throw ArgumentError.value(tripId, 'tripId');
    final me = await book.ensureSelf();
    // The owner is on the trip they share.
    if (!trip.travelerIds.contains(me.id)) {
      await book.updateTrip(
        trip.copyWith(travelerIds: [me.id, ...trip.travelerIds]),
      );
    }
    final items = tripItems(book.trip(tripId)!, book, selfName: name.trim());
    final r = await _post('share', {'name': name.trim(), 'items': items});
    final at = _now().toUtc();
    final link = GroupLink(
      tripId: tripId,
      groupId: r['groupId']! as String,
      memberId: r['memberId']! as String,
      secret: r['secret']! as String,
      myName: name.trim(),
      seq: r['seq']! as int,
      synced: _items(r['items']),
      members: _members(r['members']),
      invite: r['invite'] as String?,
      inviteExpires: _time(r['inviteExpiresAt']),
      lastSync: at,
      expiresAt: _time(r['expiresAt']),
    );
    await groups.keep(link);
    return link;
  }

  /// Joins the trip of [invite] as [name]: it becomes a trip on this phone,
  /// the active one.
  Future<Trip> join(String invite, String name) async {
    final r = await _post('join', {
      'invite': invite.trim(),
      'name': name.trim(),
    });
    final items = <String, Map<String, Object?>>{
      for (final e in _items(r['items']).entries)
        if (e.value.data != null) e.key: e.value.data!,
    };
    final core = items['trip'] ?? const {};
    await book.putSharedTravelers(travelersFromItems(items, book));
    final me = await book.ensureSelf();
    var trip = await book.createTrip(
      title: (core['title'] as String?) ?? '?',
      destination: switch (core['destination']) {
        final String d when d.length == 2 => d,
        _ => 'ZZ',
      },
      travelerIds: [
        for (final k in items.keys)
          if (k.startsWith('traveler:')) k.substring(9),
      ],
    );
    trip = tripFromItems(trip, items, book);
    // The joiner is on the trip too: sent as their first change.
    if (!trip.travelerIds.contains(me.id)) {
      trip = trip.copyWith(travelerIds: [...trip.travelerIds, me.id]);
    }
    trip = await book.updateTrip(trip);
    await groups.keep(
      GroupLink(
        tripId: trip.id,
        groupId: r['groupId']! as String,
        memberId: r['memberId']! as String,
        secret: r['secret']! as String,
        myName: name.trim(),
        seq: r['seq']! as int,
        synced: _items(r['items']),
        members: _members(r['members']),
        left: _members(r['left']),
        lastSync: _now().toUtc(),
        expiresAt: _time(r['expiresAt']),
      ),
    );
    // Titles the phone made unique and the joiner's own name go out now.
    unawaited(sync(trip.id).then((_) {}, onError: (Object _) {}));
    return trip;
  }

  /// A new invitation for [tripId]; the one before stops working.
  Future<GroupLink> newInvite(String tripId) async {
    final l = groups.link(tripId);
    if (l == null || l.gone) throw const GroupRefused(GroupTrouble.gone);
    try {
      final r = await _post('invite', _access(l));
      final next = l.copyWith(
        invite: () => r['invite'] as String?,
        inviteExpires: () => _time(r['inviteExpiresAt']),
      );
      await groups.keep(next);
      return next;
    } on GroupRefused catch (e) {
      if (e.trouble == GroupTrouble.gone) await _gone(l);
      rethrow;
    }
  }

  /// The changes this phone has not sent yet.
  int pending(String tripId) {
    final l = groups.link(tripId);
    final t = book.trip(tripId);
    if (l == null || t == null || l.gone) return 0;
    return _changes(l, tripItems(t, book, selfName: l.myName)).length;
  }

  List<Map<String, Object?>> _changes(GroupLink l, ItemMap local) => [
    for (final k in {...local.keys, ...l.synced.keys})
      if (!l.conflicts.containsKey(k) && !sameItem(local[k], l.synced[k]?.data))
        {'key': k, 'base': l.synced[k]?.v ?? 0, 'data': local[k]},
  ];

  /// Sends this phone's changes and takes the others'.  One at a time per
  /// trip; asked again while one runs, it runs once more after.
  Future<SyncResult> sync(String tripId) {
    final running = _running[tripId];
    if (running != null) {
      return running.then((_) => sync(tripId), onError: (_) => sync(tripId));
    }
    // A block, not an arrow: remove() returns this very future, and
    // whenComplete would wait for it (a sync waiting for itself forever).
    final f = _sync(tripId).whenComplete(() {
      _running.remove(tripId);
    });
    _running[tripId] = f;
    return f;
  }

  Future<SyncResult> _sync(String tripId) async {
    final l = groups.link(tripId);
    final trip = book.trip(tripId);
    if (l == null || l.gone) return (sent: 0, received: 0, conflicts: 0);
    if (trip == null) {
      // The trip was deleted on this phone: leave the shared trip.
      await leave(tripId);
      return (sent: 0, received: 0, conflicts: 0);
    }
    final sentItems = tripItems(trip, book, selfName: l.myName);
    final changes = _changes(l, sentItems);
    final Map<String, Object?> r;
    try {
      r = await _post('sync', {
        ..._access(l),
        'since': l.seq,
        'changes': changes,
      });
    } on GroupRefused catch (e) {
      if (e.trouble == GroupTrouble.gone) await _gone(l);
      rethrow;
    }
    final at = _now().toUtc();
    final synced = {...l.synced};
    final conflicts = {...l.conflicts};
    final appliedNow = <String, int>{};
    for (final a in (r['applied'] as List?) ?? const []) {
      final key = (a as Map)['key']! as String;
      final v = a['v']! as int;
      appliedNow[key] = v;
      synced[key] = SyncedItem(
        v: v,
        data: sentItems[key],
        by: l.memberId,
        at: at,
      );
    }
    var conflictCount = 0;
    for (final c in (r['conflicts'] as List?) ?? const []) {
      final key = (c as Map)['key']! as String;
      final theirs = (c['theirs'] as Map?)?.cast<String, Object?>();
      if (theirs == null) continue;
      conflictCount++;
      conflicts[key] = GroupConflict(
        key: key,
        mine: sentItems[key],
        theirs: (theirs['data'] as Map?)?.cast<String, Object?>(),
        theirsV: theirs['v'] as int? ?? 0,
        by: theirs['by'] as String?,
        at: _time(theirs['at']),
      );
    }
    // Others' changes: applied, unless this phone changed the same item
    // meanwhile (then it is a conflict, never an overwrite).
    final now = book.trip(tripId);
    final current = now == null
        ? sentItems
        : tripItems(now, book, selfName: l.myName);
    final incoming = <String, Map<String, Object?>?>{};
    var received = 0;
    for (final MapEntry(:key, :value) in _items(r['items']).entries) {
      if (appliedNow[key] == value.v) continue;
      if (conflicts.containsKey(key)) {
        final c = conflicts[key]!;
        if (value.v > c.theirsV) {
          conflicts[key] = GroupConflict(
            key: key,
            mine: c.mine,
            theirs: value.data,
            theirsV: value.v,
            by: value.by,
            at: value.at,
          );
        }
        continue;
      }
      if (!sameItem(current[key], sentItems[key])) {
        conflicts[key] = GroupConflict(
          key: key,
          mine: current[key],
          theirs: value.data,
          theirsV: value.v,
          by: value.by,
          at: value.at,
        );
        conflictCount++;
        continue;
      }
      synced[key] = value;
      if (!sameItem(current[key], value.data)) {
        incoming[key] = value.data;
        received++;
      }
    }
    if (incoming.isNotEmpty && now != null) {
      await _apply(now, current, incoming);
    }
    await groups.keep(
      l.copyWith(
        seq: r['seq'] as int? ?? l.seq,
        synced: synced,
        conflicts: conflicts,
        members: _members(r['members']),
        left: _members(r['left']),
        lastSync: at,
        expiresAt: _time(r['expiresAt']),
      ),
    );
    return (
      sent: appliedNow.length,
      received: received,
      conflicts: conflictCount,
    );
  }

  Future<void> _apply(
    Trip trip,
    ItemMap current,
    Map<String, Map<String, Object?>?> incoming,
  ) async {
    final merged = <String, Map<String, Object?>>{...current};
    for (final MapEntry(:key, :value) in incoming.entries) {
      if (value == null) {
        merged.remove(key);
      } else {
        merged[key] = value;
      }
    }
    await book.putSharedTravelers(travelersFromItems(merged, book));
    await book.updateTrip(tripFromItems(book.trip(trip.id)!, merged, book));
  }

  /// The traveller's choice on a conflict: keep mine (sent again on their
  /// version) or use theirs (applied here).
  Future<void> resolve(
    String tripId,
    String key, {
    required bool keepMine,
  }) async {
    final l = groups.link(tripId);
    final c = l?.conflicts[key];
    if (l == null || c == null) return;
    final synced = {
      ...l.synced,
      key: SyncedItem(v: c.theirsV, data: c.theirs, by: c.by, at: c.at),
    };
    final conflicts = {...l.conflicts}..remove(key);
    // What the traveller chose is what the phone shows, even if it moved on.
    final trip = book.trip(tripId);
    if (trip != null) {
      await _apply(trip, tripItems(trip, book, selfName: l.myName), {
        key: keepMine ? c.mine : c.theirs,
      });
    }
    await groups.keep(l.copyWith(synced: synced, conflicts: conflicts));
    if (keepMine) {
      try {
        await sync(tripId);
      } on GroupRefused {
        // Sent with the next sync.
      }
    }
  }

  /// Leaves the shared trip: access ends; the trip stays on this phone.
  /// Best effort on the server (offline, the link is dropped all the same;
  /// the server deletes the trip when it expires).
  Future<void> leave(String tripId) async {
    final l = groups.link(tripId);
    if (l == null) return;
    if (!l.gone) {
      try {
        await _post('leave', _access(l));
      } on GroupRefused {
        // Offline or gone: the phone forgets it anyway.
      }
    }
    await groups.remove(tripId);
  }

  /// A member's request about a shared trip other than syncing (GRP-03's
  /// positions and meeting point).  A trip this phone is no longer in is
  /// marked gone.
  Future<Map<String, Object?>> memberCall(
    String path,
    String tripId, [
    Map<String, Object?> extra = const {},
  ]) async {
    final l = groups.link(tripId);
    if (l == null || l.gone) throw const GroupRefused(GroupTrouble.gone);
    try {
      return await _post(path, {..._access(l), ...extra});
    } on GroupRefused catch (e) {
      if (e.trouble == GroupTrouble.gone) await _gone(l);
      rethrow;
    }
  }

  Future<void> _gone(GroupLink l) =>
      groups.keep(l.copyWith(gone: true, conflicts: const {}));

  /// Every shared trip at once (the app coming back, the keeper's timer).
  Future<void> syncAll() async {
    for (final l in groups.links) {
      if (l.gone) continue;
      try {
        await sync(l.tripId);
      } on Object {
        // Each trip on its own; tried again later.
      }
    }
  }

  /// Delete everything: leave every shared trip first, best effort.
  Future<void> leaveAll() async {
    for (final l in [...groups.links]) {
      await leave(l.tripId);
    }
  }
}

/// The server's sharing, set in main; null in tests that do not share.
GroupSync? groupSync;

/// Whether the server lets trips be shared now (remote config).
bool groupsOpen = false;

/// Syncs shared trips while the app is open: when it comes back, every two
/// minutes, and a few seconds after a change on the phone.
class GroupKeeper with WidgetsBindingObserver {
  GroupKeeper(this.sync, this.book) {
    WidgetsBinding.instance.addObserver(this);
    book.addListener(_changed);
    _timer = Timer.periodic(const Duration(minutes: 2), (_) => _run());
    _run();
  }

  final GroupSync sync;
  final TripBook book;
  Timer? _timer;
  Timer? _soon;
  bool _resumed = true;

  void _run() {
    if (!_resumed || sync.groups.links.every((l) => l.gone)) return;
    unawaited(sync.syncAll());
  }

  void _changed() {
    if (sync.groups.links.every((l) => l.gone)) return;
    _soon?.cancel();
    _soon = Timer(const Duration(seconds: 3), () {
      for (final l in sync.groups.links) {
        // A trip deleted here leaves its group (sync does it).
        if (!l.gone &&
            (book.trip(l.tripId) == null || sync.pending(l.tripId) > 0)) {
          unawaited(sync.sync(l.tripId).then((_) {}, onError: (Object _) {}));
        }
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == AppLifecycleState.resumed;
    if (_resumed) _run();
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    book.removeListener(_changed);
    _timer?.cancel();
    _soon?.cancel();
  }
}
