/// A stand-in for TravelBuddy's shared-trip server (GRP-01), with the same
/// rules as worker/src/group.js: versions per item, a change on an older
/// version is a conflict, invitations expire after 7 days, leaving ends
/// access; positions end on their time (at most 12 hours), the meeting
/// point 3 hours after its time (a day without one); one vote at a time,
/// counted among the options no member's declared need rules out, kept a
/// day after it is counted (GRP-04).  Phones reach it through
/// [WorkerClient]'s send.
library;

import 'dart:convert';
import 'dart:math';

import 'package:travelbuddy/conversation/worker_client.dart';

class FakeItem {
  FakeItem(this.data, this.v, this.by, this.at, this.seq);
  Map<String, Object?>? data;
  int v;
  String by;
  int at;
  int seq;
}

class FakeGroup {
  int seq = 0;
  final Map<String, (String name, String secret, int seen)> members = {};
  final List<Map<String, Object?>> left = [];
  final Map<String, FakeItem> items = {};
  String? invite;
  int inviteExpires = 0;

  /// GRP-03: positions (member id -> lat, lng, acc, at, until) and the
  /// meeting point.
  final Map<String, Map<String, Object?>> positions = {};
  Map<String, Object?>? point;
  int pointEnds = 0;

  /// GRP-04: members' needs for group choices, and the vote.
  final Map<String, List<String>> needs = {};
  Map<String, Object?>? poll;
}

const groupNeeds = ['stepFree', 'vegetarian', 'vegan', 'halal', 'glutenFree'];

class FakeGroupServer {
  FakeGroupServer({this.enabled = true});

  bool enabled;

  /// No connection: every call fails as offline.
  bool offline = false;
  int now = DateTime.utc(2027, 1, 2, 9).millisecondsSinceEpoch;
  final Map<String, FakeGroup> groups = {};
  final List<String> calls = [];
  final _rng = Random(7);
  int _installs = 0;

  String _id(int n) {
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-';
    return String.fromCharCodes([
      for (var i = 0; i < n; i++) chars.codeUnitAt(_rng.nextInt(64)),
    ]);
  }

  (int, String) _ok(Map<String, Object?> body) => (200, jsonEncode(body));
  (int, String) _no(int status, String error) =>
      (status, jsonEncode({'error': error, 'message': error}));

  bool _same(Object? a, Object? b) => jsonEncode(a) == jsonEncode(b);

  Map<String, Object?> _view(FakeGroup g, int since) => {
    'seq': g.seq,
    'expiresAt': DateTime.fromMillisecondsSinceEpoch(
      now + 90 * 86400000,
      isUtc: true,
    ).toIso8601String(),
    'members': [
      for (final e in g.members.entries)
        {'id': e.key, 'name': e.value.$1, 'seenAt': e.value.$3},
    ],
    'left': g.left,
    'items': {
      for (final e in g.items.entries)
        if (e.value.seq > since)
          e.key: {
            'data': e.value.data,
            'v': e.value.v,
            'by': e.value.by,
            'at': e.value.at,
          },
    },
  };

  Future<(int, String)> send(
    String method,
    Uri uri,
    Map<String, String> headers,
    String? body,
  ) async {
    if (offline) throw const SocketExceptionLike();
    calls.add(uri.path);
    if (uri.path == '/v1/install') {
      _installs++;
      return _ok({'token': 'install-$_installs'});
    }
    if (uri.path == '/v1/config') {
      return _ok({
        'groups': {'enabled': enabled},
      });
    }
    final b = (jsonDecode(body ?? '{}') as Map).cast<String, Object?>();
    final kind = uri.path.replaceFirst('/v1/group/', '');
    if (!enabled &&
        (kind == 'share' ||
            kind == 'join' ||
            kind == 'invite' ||
            (kind == 'where' && b['position'] != null) ||
            (kind == 'point' && b['point'] != null) ||
            (kind == 'vote' && b['op'] == 'open'))) {
      return _no(503, 'group-off');
    }
    switch (kind) {
      case 'share':
        final g = FakeGroup();
        final groupId = _id(22);
        final memberId = _id(16);
        final secret = _id(43);
        g.members[memberId] = (b['name']! as String, secret, now);
        for (final e in (b['items']! as Map).entries) {
          g.seq++;
          g.items['${e.key}'] = FakeItem(
            (e.value as Map).cast(),
            1,
            memberId,
            now,
            g.seq,
          );
        }
        final code = _id(16);
        g.invite = code;
        g.inviteExpires = now + 7 * 86400000;
        groups[groupId] = g;
        return _ok({
          'groupId': groupId,
          'memberId': memberId,
          'secret': secret,
          'invite': 'TB1-$groupId-$code',
          'inviteExpiresAt': DateTime.fromMillisecondsSinceEpoch(
            g.inviteExpires,
            isUtc: true,
          ).toIso8601String(),
          ..._view(g, 0),
        });
      case 'join':
        final m = RegExp(r'^TB1-([A-Za-z0-9_-]{22})-([A-Za-z0-9_-]{16})$')
            .firstMatch('${b['invite']}'.trim());
        final g = m == null ? null : groups[m[1]];
        if (g == null || g.invite != m![2] || g.inviteExpires <= now) {
          return _no(404, 'group-invite-invalid');
        }
        final memberId = _id(16);
        final secret = _id(43);
        g.members[memberId] = (b['name']! as String, secret, now);
        return _ok({
          'groupId': m[1],
          'memberId': memberId,
          'secret': secret,
          ..._view(g, 0),
        });
    }
    final g = groups[b['groupId']];
    final me = g?.members[b['memberId']];
    if (g == null || me == null || me.$2 != b['secret']) {
      return _no(404, 'group-gone');
    }
    final memberId = b['memberId']! as String;
    switch (kind) {
      case 'invite':
        final code = _id(16);
        g.invite = code;
        g.inviteExpires = now + 7 * 86400000;
        return _ok({
          'invite': 'TB1-${b['groupId']}-$code',
          'inviteExpiresAt': DateTime.fromMillisecondsSinceEpoch(
            g.inviteExpires,
            isUtc: true,
          ).toIso8601String(),
        });
      case 'sync':
        g.members[memberId] = (me.$1, me.$2, now);
        final applied = <Map<String, Object?>>[];
        final conflicts = <Map<String, Object?>>[];
        for (final c in (b['changes']! as List).cast<Map<Object?, Object?>>()) {
          final key = c['key']! as String;
          final data = (c['data'] as Map?)?.cast<String, Object?>();
          final cur = g.items[key];
          final v = cur?.v ?? 0;
          if (c['base'] == v || _same(cur?.data, data)) {
            if (!_same(cur?.data, data)) {
              g.seq++;
              g.items[key] = FakeItem(data, v + 1, memberId, now, g.seq);
            }
            applied.add({'key': key, 'v': g.items[key]?.v ?? 0});
          } else {
            conflicts.add({
              'key': key,
              'theirs': {
                'data': cur?.data,
                'v': v,
                'by': cur?.by,
                'at': cur?.at,
              },
            });
          }
        }
        return _ok({
          'applied': applied,
          'conflicts': conflicts,
          ..._view(g, b['since'] as int? ?? 0),
        });
      case 'where':
        _prune(g);
        if (b['stop'] == true) {
          g.positions.remove(memberId);
        } else if (b['position'] case final Map<Object?, Object?> p) {
          final until = DateTime.parse(p['until']! as String)
              .millisecondsSinceEpoch;
          g.positions[memberId] = {
            'lat': p['lat'],
            'lng': p['lng'],
            'acc': p['acc'] ?? 0,
            'at': now,
            'until': min(until, now + 12 * 3600000),
          };
        }
        return _ok(_whereView(g));
      case 'point':
        _prune(g);
        if (b['point'] case final Map<Object?, Object?> p) {
          final meetAt = p['meetAt'] == null
              ? null
              : DateTime.parse(p['meetAt']! as String).millisecondsSinceEpoch;
          g.point = {
            'lat': p['lat'],
            'lng': p['lng'],
            'label': '${p['label']}'.trim(),
            'meetAt': meetAt,
            'by': memberId,
            'byName': me.$1,
            'at': now,
          };
          g.pointEnds = meetAt == null ? now + 86400000 : meetAt + 3 * 3600000;
        } else {
          g.point = null;
        }
        return _ok(_whereView(g));
      case 'vote':
        return _vote(g, memberId, me.$1, b);
      case 'leave':
        g.members.remove(memberId);
        g.positions.remove(memberId);
        g.needs.remove(memberId);
        (g.poll?['ballots'] as Map?)?.remove(memberId);
        g.left.add({'id': memberId, 'name': me.$1, 'at': now});
        if (g.members.isEmpty) groups.remove(b['groupId']);
        return _ok({'left': true, 'deleted': g.members.isEmpty});
    }
    return _no(404, 'not-found');
  }

  (int, String) _vote(
    FakeGroup g,
    String memberId,
    String name,
    Map<String, Object?> b,
  ) {
    _prune(g);
    final op = b['op'] as String? ?? 'read';
    if (op == 'needs') {
      final n = [
        for (final x in groupNeeds)
          if ((b['needs']! as List).contains(x)) x,
      ];
      if (n.isEmpty) {
        g.needs.remove(memberId);
      } else {
        g.needs[memberId] = n;
      }
    } else if (op == 'open') {
      final cur = _pollView(g);
      if (cur != null && cur['closed'] != true && cur['by'] != memberId) {
        return _no(409, 'group-vote-changed');
      }
      final p = (b['poll']! as Map).cast<String, Object?>();
      g.poll = {
        'id': _id(8),
        'question': '${p['question']}'.trim(),
        'options': [
          for (final o in p['options']! as List)
            {
              'label': '${(o as Map)['label']}'.trim(),
              'note': o['note'],
              'fails': [
                for (final x in groupNeeds)
                  if (((o['fails'] as List?) ?? const []).contains(x)) x,
              ],
            },
        ],
        'closesAt': p['closesAt'] == null
            ? null
            : DateTime.parse(p['closesAt']! as String).millisecondsSinceEpoch,
        'by': memberId,
        'byName': name,
        'at': now,
        'closedAt': null,
        'closedBy': null,
        'ballots': <String, int>{},
      };
    } else if (op == 'cast' || op == 'close') {
      final cur = _pollView(g);
      if (cur == null || cur['id'] != b['pollId'] || cur['closed'] == true) {
        return _no(409, 'group-vote-changed');
      }
      final ballots = g.poll!['ballots']! as Map<String, int>;
      if (op == 'close') {
        g.poll!['closedAt'] = now;
        g.poll!['closedBy'] = memberId;
      } else if (b['option'] == null) {
        ballots.remove(memberId);
      } else {
        final i = b['option']! as int;
        final options = cur['options']! as List;
        if (i >= options.length ||
            ((options[i] as Map)['ruledOut']! as List).isNotEmpty) {
          return _no(409, 'group-vote-changed');
        }
        ballots[memberId] = i;
      }
    }
    return _ok(_voteView(g));
  }

  int _pollEnds(Map<String, Object?> p) =>
      ((p['closedAt'] ?? p['closesAt'] ?? (p['at']! as int) + 2 * 86400000)
          as int) +
      86400000;

  List<Map<String, Object?>> _needsView(FakeGroup g) => [
    for (final e in g.needs.entries)
      if (g.members[e.key] case final m?)
        {'id': e.key, 'name': m.$1, 'needs': e.value},
  ];

  Map<String, Object?> _voteView(FakeGroup g) => {
    'needs': _needsView(g),
    'poll': _pollView(g),
  };

  Map<String, Object?>? _pollView(FakeGroup g) {
    final p = g.poll;
    if (p == null) return null;
    final needs = _needsView(g);
    final ballots = p['ballots']! as Map<String, int>;
    final closesAt = p['closesAt'] as int?;
    final closed =
        p['closedAt'] != null || (closesAt != null && closesAt <= now);
    final options = [
      for (final (i, o) in (p['options']! as List).indexed)
        {
          ...(o as Map).cast<String, Object?>(),
          'ruledOut': [
            for (final m in needs)
              for (final n in o['fails']! as List)
                if ((m['needs']! as List).contains(n))
                  {'id': m['id'], 'name': m['name'], 'need': n},
          ],
          'votes': [
            for (final e in ballots.entries)
              if (e.value == i && g.members[e.key] != null)
                {'id': e.key, 'name': g.members[e.key]!.$1},
          ],
        },
    ];
    final counts = [
      for (final o in options)
        (o['ruledOut']! as List).isNotEmpty ? 0 : (o['votes']! as List).length,
    ];
    final top = counts.fold(0, max);
    final leaders = top == 0
        ? <int>[]
        : [
            for (final (i, c) in counts.indexed)
              if (c == top) i,
          ];
    final voted = {
      for (final o in options)
        if ((o['ruledOut']! as List).isEmpty)
          for (final v in o['votes']! as List) (v as Map)['id'],
    };
    final closedBy = p['closedBy'] as String?;
    return {
      'id': p['id'],
      'question': p['question'],
      'by': p['by'],
      'byName': g.members[p['by']]?.$1 ?? p['byName'],
      'at': _iso(p['at']! as int),
      'closesAt': closesAt == null ? null : _iso(closesAt),
      'closed': closed,
      'closedAt': closed ? _iso((p['closedAt'] ?? closesAt)! as int) : null,
      'closedBy': closedBy,
      'closedByName': closedBy == null ? null : g.members[closedBy]?.$1,
      'options': options,
      'result': {
        'counted': counts.fold(0, (a, c) => a + c),
        'winner': leaders.length == 1 ? leaders.single : null,
        'tied': leaders.length > 1 ? leaders : <int>[],
        'waiting': [
          for (final e in g.members.entries)
            if (!voted.contains(e.key)) {'id': e.key, 'name': e.value.$1},
        ],
      },
    };
  }

  void _prune(FakeGroup g) {
    if (g.poll case final p? when _pollEnds(p) <= now) g.poll = null;
    g.positions.removeWhere((_, p) => (p['until']! as int) <= now);
    if (g.point != null && g.pointEnds <= now) g.point = null;
  }

  String _iso(int ms) =>
      DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true).toIso8601String();

  Map<String, Object?> _whereView(FakeGroup g) => {
    'positions': [
      for (final e in g.positions.entries)
        if (g.members[e.key] case final m?)
          {
            'id': e.key,
            'name': m.$1,
            'lat': e.value['lat'],
            'lng': e.value['lng'],
            'acc': e.value['acc'],
            'at': _iso(e.value['at']! as int),
            'until': _iso(e.value['until']! as int),
          },
    ],
    'point': switch (g.point) {
      null => null,
      final p => {
        ...p,
        'meetAt': p['meetAt'] == null ? null : _iso(p['meetAt']! as int),
        'at': _iso(p['at']! as int),
      },
    },
  };

  /// Another phone's call, straight to the server (a companion in a test).
  Future<Map<String, Object?>> call(
    String kind,
    Map<String, Object?> body,
  ) async {
    final (_, text) = await send(
      'POST',
      Uri.parse('https://travelbuddy.test/v1/group/$kind'),
      const {},
      jsonEncode(body),
    );
    return (jsonDecode(text) as Map).cast<String, Object?>();
  }

  WorkerClient client() =>
      WorkerClient(Uri.parse('https://travelbuddy.test'), send: send);
}

/// Thrown by the stand-in when it is offline, as the phone's HTTP would.
class SocketExceptionLike implements Exception {
  const SocketExceptionLike();
}
