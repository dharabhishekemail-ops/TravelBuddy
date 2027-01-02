/// GRP-03: where everyone is, and a meeting point.
///
/// Each member of a shared trip chooses to show the others where they are,
/// for a time they choose (at most 12 hours), and can stop at any time.  The
/// position is sent only while TravelBuddy is open on their phone (never in
/// the background), so a member whose phone is closed shows as last seen
/// at the time of the last position, never as present.  Any member can set
/// a meeting point where they stand, with a short label and, if they want,
/// a time; everyone sees it with an estimated walking time for each member
/// who shows their position.  Positions and the point live only on
/// TravelBuddy's server and only as long as their time: they go when it
/// ends, when the member stops or leaves, or with the shared trip.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../location/here.dart';
import 'shared_trip.dart';

/// A member's position as the group sees it.
class GroupPosition {
  const GroupPosition({
    required this.memberId,
    required this.name,
    required this.lat,
    required this.lng,
    required this.accuracy,
    required this.at,
    required this.until,
  });

  final String memberId;
  final String name;
  final double lat;
  final double lng;
  final int accuracy;

  /// When the phone took it: how old the position is.
  final DateTime at;

  /// When it stops being shown.
  final DateTime until;
}

/// The group's meeting point.
class GroupMeetingPoint {
  const GroupMeetingPoint({
    required this.lat,
    required this.lng,
    required this.label,
    required this.meetAt,
    required this.by,
    required this.byName,
    required this.at,
  });

  final double lat;
  final double lng;
  final String label;

  /// When to meet there; null when no time was set.
  final DateTime? meetAt;

  /// Who set it (member id and name) and when.
  final String? by;
  final String byName;
  final DateTime at;
}

/// What the server last said: positions still within their time and the
/// meeting point.
class GroupWhere {
  const GroupWhere({
    required this.positions,
    required this.point,
    required this.fetched,
  });

  final List<GroupPosition> positions;
  final GroupMeetingPoint? point;
  final DateTime fetched;

  GroupPosition? of(String memberId) =>
      positions.where((p) => p.memberId == memberId).firstOrNull;

  static DateTime? _time(Object? v) =>
      v is String ? DateTime.tryParse(v)?.toUtc() : null;

  static double? _num(Object? v) => v is num ? v.toDouble() : null;

  factory GroupWhere.fromJson(Map<String, Object?> j, DateTime now) {
    final positions = <GroupPosition>[];
    for (final p in (j['positions'] as List?) ?? const []) {
      if (p is! Map) continue;
      final lat = _num(p['lat']);
      final lng = _num(p['lng']);
      final at = _time(p['at']);
      final until = _time(p['until']);
      if (p['id'] is! String || p['name'] is! String) continue;
      if (lat == null || lng == null || at == null || until == null) continue;
      positions.add(
        GroupPosition(
          memberId: p['id']! as String,
          name: p['name']! as String,
          lat: lat,
          lng: lng,
          accuracy: (_num(p['acc']) ?? 0).round(),
          at: at,
          until: until,
        ),
      );
    }
    GroupMeetingPoint? point;
    if (j['point'] case final Map<Object?, Object?> p) {
      final lat = _num(p['lat']);
      final lng = _num(p['lng']);
      final label = p['label'];
      if (lat != null && lng != null && label is String && label.isNotEmpty) {
        point = GroupMeetingPoint(
          lat: lat,
          lng: lng,
          label: label,
          meetAt: _time(p['meetAt']),
          by: p['by'] as String?,
          byName: (p['byName'] as String?) ?? '?',
          at: _time(p['at']) ?? now,
        );
      }
    }
    return GroupWhere(positions: positions, point: point, fetched: now);
  }
}

/// Straight-line distance in metres (haversine, mean Earth radius).
double metersBetween(double lat1, double lng1, double lat2, double lng2) {
  const r = 6371008.8;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLng = rad(lng2 - lng1);
  final a =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(lat1)) *
          math.cos(rad(lat2)) *
          math.pow(math.sin(dLng / 2), 2);
  return 2 * r * math.asin(math.min(1, math.sqrt(a)));
}

/// An estimated walk in whole minutes: streets are about a third longer
/// than a straight line, and people walk about 4.8 km/h (80 m a minute).
/// Never less than a minute.  An estimate, and the page says so; the maps
/// app gives the real route.
int walkMinutes(double meters) => math.max(1, (meters * 1.3 / 80).ceil());

/// Beyond this, a walk is not a sensible way to regroup: the page gives the
/// distance only.
const maxWalkMinutes = 120;

/// How long a member may choose to show where they are.
const whereChoices = [
  Duration(hours: 1),
  Duration(hours: 3),
  Duration(hours: 8),
];

/// How often the phone sends its position while showing it and open.
const whereEvery = Duration(minutes: 1);

/// A position older than this is "last seen", not current.
const whereFresh = Duration(minutes: 5);

/// Positions and the meeting point of shared trips, through the server.
class GroupWhereService extends ChangeNotifier {
  GroupWhereService({required this.sync, DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final GroupSync sync;
  final DateTime Function() _now;
  final Map<String, GroupWhere> _last = {};

  /// Stops not yet heard by the server (made offline): sent again at the
  /// next refresh or tick.
  final Set<String> _stopPending = {};

  /// The service's clock, which the page uses too.
  DateTime Function() get clock => _now;

  /// The last answer for a trip, if any.
  GroupWhere? last(String tripId) => _last[tripId];

  /// Until when this phone shows the group where it is.
  DateTime? sharingUntil(String tripId) =>
      sync.groups.whereUntil(tripId, _now().toUtc());

  GroupWhere _keep(String tripId, Map<String, Object?> j) {
    final w = GroupWhere.fromJson(j, _now().toUtc());
    _last[tripId] = w;
    notifyListeners();
    return w;
  }

  Map<String, Object?> _position(Here h, DateTime until) => {
    'lat': h.latitude,
    'lng': h.longitude,
    'acc': h.accuracyMeters.isFinite ? h.accuracyMeters : 0,
    'until': until.toUtc().toIso8601String(),
  };

  /// Reads the group's positions and point; while this phone shows its
  /// position, a fresh one goes with the request.  A position that cannot
  /// be found now does not stop the reading.
  Future<GroupWhere> refresh(String tripId, Locale locale) async {
    final until = sharingUntil(tripId);
    Here? here;
    if (until != null) {
      try {
        here = await locator.locate(locale);
      } on HereUnavailable catch (e) {
        here = null;
        if (e.problem != HereProblem.failed) {
          // Location switched off or no longer allowed: stop showing it,
          // rather than ask the traveller again every minute.
          await sync.groups.setWhereUntil(tripId, null);
          _stopPending.add(tripId);
        }
      }
    }
    final stop = _stopPending.contains(tripId);
    final w = _keep(
      tripId,
      await sync.memberCall('where', tripId, {
        if (stop)
          'stop': true
        else if (here != null && until != null)
          'position': _position(here, until),
      }),
    );
    if (stop) _stopPending.remove(tripId);
    return w;
  }

  /// Starts showing the group where this phone is, for [d].  Throws
  /// [HereUnavailable] when the position cannot be found (nothing is sent).
  Future<GroupWhere> start(String tripId, Duration d, Locale locale) async {
    final here = await locator.locate(locale);
    final until = _now().toUtc().add(d);
    final w = _keep(
      tripId,
      await sync.memberCall('where', tripId, {
        'position': _position(here, until),
      }),
    );
    await sync.groups.setWhereUntil(tripId, until);
    return w;
  }

  /// Stops at once: the server deletes the position.  Offline, the phone
  /// stops sending and the position ends by its time.
  Future<GroupWhere> stop(String tripId) async {
    await sync.groups.setWhereUntil(tripId, null);
    _stopPending.add(tripId);
    notifyListeners();
    final w = _keep(
      tripId,
      await sync.memberCall('where', tripId, {'stop': true}),
    );
    _stopPending.remove(tripId);
    return w;
  }

  /// Sets the meeting point where this phone is, with [label] and an
  /// optional time.  Throws [HereUnavailable] when there is no position.
  Future<GroupWhere> setPoint(
    String tripId,
    String label,
    DateTime? meetAt,
    Locale locale,
  ) async {
    final here = await locator.locate(locale);
    return _keep(
      tripId,
      await sync.memberCall('point', tripId, {
        'point': {
          'lat': here.latitude,
          'lng': here.longitude,
          'label': label.trim(),
          'meetAt': meetAt?.toUtc().toIso8601String(),
        },
      }),
    );
  }

  Future<GroupWhere> clearPoint(String tripId) async =>
      _keep(tripId, await sync.memberCall('point', tripId, {'point': null}));

  /// The trips this phone is showing its position to now.
  List<String> get sharingTrips => [
    for (final l in sync.groups.links)
      if (!l.gone && sharingUntil(l.tripId) != null) l.tripId,
  ];

  /// Sends a fresh position to every trip this phone is showing it to.
  /// Whether the keeper has anything to send.
  bool get hasWork => _stopPending.isNotEmpty || sharingTrips.isNotEmpty;

  /// Sends a fresh position to every trip this phone is showing it to, and
  /// any stop the server has not heard yet.
  Future<void> tick(Locale locale) async {
    for (final tripId in {..._stopPending, ...sharingTrips}) {
      try {
        await refresh(tripId, locale);
      } on GroupRefused catch (e) {
        // Gone: nothing left to stop.  Offline: tried again next time; the
        // others see the last position with its age.
        if (e.trouble == GroupTrouble.gone) _stopPending.remove(tripId);
      } on Object {
        // Tried again next time.
      }
    }
  }
}

/// The app's service, set in main; null when sharing is not set up.
GroupWhereService? groupWhere;

/// Sends this phone's position every minute while it shows it to a group
/// and the app is open; nothing in the background.
class WhereKeeper with WidgetsBindingObserver {
  WhereKeeper(this.service, this.locale) {
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(whereEvery, (_) => _run());
  }

  final GroupWhereService service;
  final Locale Function() locale;
  Timer? _timer;
  bool _resumed = true;

  void _run() {
    if (!_resumed || !service.hasWork) return;
    unawaited(service.tick(locale()));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumed = state == AppLifecycleState.resumed;
    if (_resumed) _run();
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
  }
}
