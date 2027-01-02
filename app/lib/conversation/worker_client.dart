/// The app's side of the TravelBuddy server (worker/, WP-03): register this
/// phone, read whether live conversation is on, and ask for a pass for one
/// conversation with Lina (WP-11).  The API key never reaches the phone.
library;

import 'dart:convert';
import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';

/// The TravelBuddy server (docs/RELEASE_SETUP.md D).
const travelBuddyServer = 'https://travelbuddy.dhar-abhishek-email.workers.dev';

/// Sends one HTTP request; replaceable in tests.  Returns the status and body.
typedef HttpSend = Future<(int, String)> Function(
  String method,
  Uri uri,
  Map<String, String> headers,
  String? body,
);

Future<(int, String)> _dartIoSend(
  String method,
  Uri uri,
  Map<String, String> headers,
  String? body,
) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  try {
    final req = await client.openUrl(method, uri);
    headers.forEach(req.headers.set);
    if (body != null) req.write(body);
    final res = await req.close().timeout(const Duration(seconds: 20));
    final text = await res.transform(utf8.decoder).join();
    return (res.statusCode, text);
  } finally {
    client.close(force: true);
  }
}

/// Why the server said no, in words the screen and Lina can use.
enum LiveRefusal {
  /// Live conversation is switched off on the server.
  off,

  /// The server is not set up yet (no key or counter).
  notConfigured,

  /// Today's limit for everyone, this phone or this network is used up.
  dailyLimit,
  phoneLimit,
  networkLimit,

  /// The server or the model service is busy or unreachable: try later.
  busy,

  /// The phone has no connection, or the server could not be reached.
  offline,

  /// Something the app sent was refused (a bug, never the traveler's fault).
  rejected,
}

class WorkerRefused implements Exception {
  const WorkerRefused(this.reason, [this.detail]);
  final LiveRefusal reason;
  final String? detail;
  @override
  String toString() =>
      'WorkerRefused($reason${detail == null ? '' : ': $detail'})';
}

/// What the server reports at start.
class LiveConfig {
  const LiveConfig({
    required this.enabled,
    required this.model,
    this.faceEnabled = false,
    this.placesEnabled = false,
    this.routesEnabled = false,
    this.travelEnabled = false,
    this.bookingEnabled = false,
    this.staysEnabled = false,
    this.checkInEnabled = false,
    this.groupsEnabled = false,
  });
  final bool enabled;
  final String model;

  /// Lina's video face (a test, WP-28) is switched on on the server.
  final bool faceEnabled;

  /// Google photos of the places Lina recommends (Places API, billed after
  /// its free allowance) are switched on on the server.
  final bool placesEnabled;

  /// Route lines for the in-app map (Routes API) are switched on.
  final bool routesEnabled;

  /// Flight search through the server's travel provider (WP-39).
  final bool travelEnabled;

  /// Booking in the app (the provider's test mode only, for now).
  final bool bookingEnabled;

  /// Hotel search through the server's travel provider (its own switch).
  final bool staysEnabled;

  /// New check-ins can be set (SOL-01): the server can e-mail a contact.
  final bool checkInEnabled;

  /// Trips can be newly shared or joined (GRP-01).  Trips already shared
  /// sync either way.
  final bool groupsEnabled;
}

/// A credit Google requires beside each place photo.
typedef PhotoCredit = ({String name, Uri? link});

/// A place as Google knows it: name, address, position, Maps link, photos.
class PlaceInfo {
  const PlaceInfo({
    required this.name,
    this.address,
    this.lat,
    this.lng,
    this.mapsLink,
    this.photos = const [],
  });
  final String name;
  final String? address;
  final double? lat;
  final double? lng;
  final Uri? mapsLink;

  /// Short-lived Google photo addresses with their authors; shown, never
  /// stored.
  final List<({Uri image, List<PhotoCredit> credits})> photos;
}

/// A route's line (Google's encoded polyline), time and distance.
class RouteInfo {
  const RouteInfo({
    required this.polyline,
    required this.seconds,
    required this.meters,
  });
  final String polyline;
  final int seconds;
  final int meters;
}

/// One video-face session's pass (Simli): single use, to be used at once.
class FaceTicket {
  const FaceTicket({
    required this.sessionToken,
    required this.seconds,
    required this.left,
  });
  final String sessionToken;

  /// The face service ends the session after this many seconds.
  final int seconds;

  /// Sessions this phone has left today.
  final int left;
}

/// One conversation's pass: single use, to be used at once.
class LiveTicket {
  const LiveTicket({
    required this.token,
    required this.model,
    required this.expires,
    required this.startBy,
    required this.left,
    required this.missing,
  });
  final String token;
  final String model;
  final DateTime expires;
  final DateTime startBy;

  /// Conversations this phone has left today.
  final int left;

  /// Action names the server does not know (an app newer than the server).
  final List<String> missing;
}

class WorkerClient {
  WorkerClient(this.base, {HttpSend? send}) : _send = send ?? _dartIoSend;

  /// The server's address, for example `https://travelbuddy.ACCOUNT.workers.dev`.
  final Uri base;
  final HttpSend _send;

  static const installKey = 'worker.install.v1';

  Future<Map<String, Object?>> _call(
    String method,
    String path, {
    Map<String, Object?>? body,
    String? bearer,
  }) async {
    final (int, String) res;
    try {
      res = await _send(method, base.resolve(path), {
        'accept': 'application/json',
        if (body != null) 'content-type': 'application/json',
        'authorization': ?(bearer == null ? null : 'Bearer $bearer'),
      }, body == null ? null : jsonEncode(body));
    } on SocketException {
      throw const WorkerRefused(LiveRefusal.offline);
    } on HttpException {
      throw const WorkerRefused(LiveRefusal.offline);
    } on Exception catch (e) {
      throw WorkerRefused(LiveRefusal.offline, '$e');
    }
    final (status, text) = res;
    Map<String, Object?> json;
    try {
      json = (jsonDecode(text) as Map).cast<String, Object?>();
    } on Object {
      json = const {};
    }
    if (status == 200) return json;
    final error = json['error'];
    throw WorkerRefused(switch (error) {
      'live-off' ||
      'face-off' ||
      'places-off' ||
      'routes-off' => LiveRefusal.off,
      'not-configured' => LiveRefusal.notConfigured,
      'daily-cap' => LiveRefusal.dailyLimit,
      'install-cap' => LiveRefusal.phoneLimit,
      'address-cap' => LiveRefusal.networkLimit,
      'counter-unavailable' ||
      'model-unavailable' ||
      'face-unavailable' ||
      'maps-unavailable' => LiveRefusal.busy,
      'travel-off' || 'booking-off' || 'stays-off' => LiveRefusal.off,
      'no-install' => LiveRefusal.rejected,
      _ => status >= 500 ? LiveRefusal.busy : LiveRefusal.rejected,
    }, error is String ? error : 'HTTP $status');
  }

  Future<LiveConfig> config() async {
    final json = await _call('GET', '/v1/config');
    final live = (json['live'] as Map?)?.cast<String, Object?>() ?? const {};
    final face = (json['face'] as Map?)?.cast<String, Object?>() ?? const {};
    bool on(String k) => (json[k] as Map?)?['enabled'] == true;
    return LiveConfig(
      enabled: live['enabled'] == true,
      model: live['model'] is String ? live['model']! as String : '',
      faceEnabled: face['enabled'] == true,
      placesEnabled: on('places'),
      routesEnabled: on('routes'),
      travelEnabled: on('travel'),
      bookingEnabled:
          on('travel') && (json['travel'] as Map?)?['booking'] == true,
      staysEnabled: on('travel') && (json['travel'] as Map?)?['stays'] == true,
      checkInEnabled: on('checkin'),
      groupsEnabled: on('groups'),
    );
  }

  Future<String> _install(SharedPreferences prefs, {bool fresh = false}) async {
    final kept = prefs.getString(installKey);
    if (kept != null && !fresh) return kept;
    final json = await _call('POST', '/v1/install');
    final token = json['token'];
    if (token is! String || token.isEmpty) {
      throw const WorkerRefused(LiveRefusal.busy, 'no install token');
    }
    await prefs.setString(installKey, token);
    return token;
  }

  /// A POST as this install.  An install token the server no longer accepts
  /// (expired, or the server's key changed) is replaced once, then the
  /// request is tried again.
  Future<Map<String, Object?>> _authed(
    String path,
    Map<String, Object?> body,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    var install = await _install(prefs);
    try {
      return await _call('POST', path, body: body, bearer: install);
    } on WorkerRefused catch (e) {
      if (e.detail != 'no-install') rethrow;
      install = await _install(prefs, fresh: true);
      return _call('POST', path, body: body, bearer: install);
    }
  }

  /// A POST as this install to one of the server's feature routes (the
  /// travel supply); refusals carry the server's error code as detail.
  Future<Map<String, Object?>> post(String path, Map<String, Object?> body) =>
      _authed(path, body);

  /// A pass for one session of Lina's video face (WP-28 test).
  Future<FaceTicket> faceTicket() async {
    final json = await _authed('/v1/face/token', const {});
    final token = json['sessionToken'];
    if (token is! String || token.isEmpty) {
      throw const WorkerRefused(LiveRefusal.busy, 'no face token');
    }
    return FaceTicket(
      sessionToken: token,
      seconds: json['seconds'] is int ? json['seconds']! as int : 0,
      left: json['left'] is int ? json['left']! as int : 0,
    );
  }

  /// A pass for one conversation.  [actions] are the names of the actions
  /// this app has (ActionRegistry.specs); the server supplies their text.
  /// With [interpret] the session interprets between the two languages (BCP
  /// 47 tags, the traveler's first) and calls no action.
  Future<LiveTicket> liveTicket({
    required List<String> actions,
    String? language,
    String? voice,
    (String, String)? interpret,
  }) async {
    final json = await _authed('/v1/live/token', <String, Object?>{
      if (interpret == null)
        'actions': actions
      else ...{
        'mode': 'interpret',
        'languages': [interpret.$1, interpret.$2],
      },
      'language': ?language,
      'voice': ?voice,
    });
    final token = json['token'];
    if (token is! String || token.isEmpty) {
      throw const WorkerRefused(LiveRefusal.busy, 'no live token');
    }
    DateTime time(Object? v) =>
        DateTime.tryParse(v is String ? v : '')?.toUtc() ??
        DateTime.now().toUtc();
    return LiveTicket(
      token: token,
      model: json['model'] is String ? json['model']! as String : '',
      expires: time(json['expireTime']),
      startBy: time(json['newSessionExpireTime']),
      left: json['left'] is int ? json['left']! as int : 0,
      missing: [
        for (final m in (json['missing'] as List?) ?? const [])
          if (m is String) m,
      ],
    );
  }

  /// The place Google finds for [query], or null when it finds none.
  Future<PlaceInfo?> place(String query, {String? language}) async {
    final json = await _authed('/v1/place', {
      'query': query,
      'language': ?language,
    });
    if (json['found'] != true) return null;
    final loc = (json['location'] as Map?)?.cast<String, Object?>();
    Uri? https(Object? v) {
      final u = v is String ? Uri.tryParse(v) : null;
      return u != null && u.scheme == 'https' ? u : null;
    }

    return PlaceInfo(
      name: json['name'] is String ? json['name']! as String : query,
      address: json['address'] is String ? json['address']! as String : null,
      lat: (loc?['lat'] as num?)?.toDouble(),
      lng: (loc?['lng'] as num?)?.toDouble(),
      mapsLink: https(json['mapsUri']),
      photos: [
        for (final p in (json['photos'] as List?) ?? const [])
          if (p is Map && https(p['uri']) != null)
            (
              image: https(p['uri'])!,
              credits: [
                for (final c in (p['credits'] as List?) ?? const [])
                  if (c is Map && c['name'] is String)
                    (name: c['name']! as String, link: https(c['uri'])),
              ],
            ),
      ],
    );
  }

  /// The route between two places (names, or positions as (lat, lng)), or
  /// null when Google finds none.
  Future<RouteInfo?> route({
    required Object origin,
    required Object destination,
    required String mode,
    String? language,
  }) async {
    Object end(Object v) =>
        v is (double, double) ? {'lat': v.$1, 'lng': v.$2} : '$v';
    final json = await _authed('/v1/route', {
      'origin': end(origin),
      'destination': end(destination),
      'mode': mode,
      'language': ?language,
    });
    final line = json['polyline'];
    if (json['found'] != true || line is! String || line.isEmpty) return null;
    return RouteInfo(
      polyline: line,
      seconds: json['seconds'] is int ? json['seconds']! as int : 0,
      meters: json['meters'] is int ? json['meters']! as int : 0,
    );
  }
}
