/// A stand-in for TravelBuddy's shared-trip server (GRP-01), with the same
/// rules as worker/src/group.js: versions per item, a change on an older
/// version is a conflict, invitations expire after 7 days, leaving ends
/// access.  Phones reach it through [WorkerClient]'s send.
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
}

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
    if (!enabled && (kind == 'share' || kind == 'join' || kind == 'invite')) {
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
      case 'leave':
        g.members.remove(memberId);
        g.left.add({'id': memberId, 'name': me.$1, 'at': now});
        if (g.members.isEmpty) groups.remove(b['groupId']);
        return _ok({'left': true, 'deleted': g.members.isEmpty});
    }
    return _no(404, 'not-found');
  }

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
