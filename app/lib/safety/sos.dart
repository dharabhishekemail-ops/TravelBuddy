/// Discreet SOS (WSF-01).  A trigger the traveller sets up in advance (the
/// app icon's Quick help shortcut, or a long press on Help) opens a quiet page
/// that, after a few seconds in which it can be cancelled silently, shares the
/// traveller's position with their confirmed safety contact for 15, 30 or 60
/// minutes.  The contact gets one e-mail with a link to a page showing the
/// last position the phone sent (while TravelBuddy is open: no background
/// location).  The page also offers a realistic fake incoming call and the
/// emergency numbers one deliberate tap away.  Nothing dials by itself.
///
/// Sharing uses the check-in server and its confirmed contact (SOL-01), so it
/// is on exactly when check-in alerts are.  Without it the page offers to send
/// the position through the traveller's own messaging app.
library;

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../conversation/worker_client.dart';
import '../core/stored_changes.dart';
import 'checkin.dart';

/// How long a share may last, in minutes (the server accepts only these).
const sosMinutes = [15, 30, 60];

/// The seconds in which a trigger can be cancelled before anything is sent.
const sosCancelSeconds = 5;

/// A share the server is running: its handle and until when.
class ActiveSos {
  const ActiveSos({
    required this.id,
    required this.secret,
    required this.endsAt,
    required this.contactName,
    this.sentAt,
  });

  final String id;
  final String secret;
  final DateTime endsAt;
  final String contactName;

  /// When the contact's e-mail went out; null when it could not be sent.
  final DateTime? sentAt;

  bool endedBy(DateTime now) => !now.isBefore(endsAt);

  Map<String, Object?> toJson() => {
    'id': id,
    'secret': secret,
    'endsAt': endsAt.toUtc().toIso8601String(),
    'contactName': contactName,
    'sentAt': sentAt?.toUtc().toIso8601String(),
  };

  static ActiveSos? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'];
    final secret = json['secret'];
    final ends = DateTime.tryParse('${json['endsAt']}');
    final name = json['contactName'];
    if (id is! String || secret is! String || ends == null || name is! String) {
      return null;
    }
    return ActiveSos(
      id: id,
      secret: secret,
      endsAt: ends.toUtc(),
      contactName: name,
      sentAt: DateTime.tryParse('${json['sentAt']}')?.toUtc(),
    );
  }
}

/// The SOS server; tests use a fake.
abstract class SosService {
  Future<ActiveSos> start({
    required CheckInContact contact,
    required int minutes,
    required String zone,
    CheckInLocation? location,
  });

  Future<void> ping(ActiveSos s, {CheckInLocation? location});

  /// Ends it: the contact's page says sharing has ended; nothing is sent.
  Future<void> end(ActiveSos s);
}

/// The app's SOS server: set at start.
SosService? sosService;

/// [SosService] through the TravelBuddy server.
class ServerSos implements SosService {
  ServerSos(this.worker);

  final WorkerClient worker;

  Future<Map<String, Object?>> _post(
    String path,
    Map<String, Object?> body,
  ) async {
    try {
      return await worker.post('/v1/sos/$path', body);
    } on WorkerRefused catch (e) {
      throw CheckInRefused(checkInTroubleOf(e));
    }
  }

  static Map<String, Object?>? _location(CheckInLocation? l) => l == null
      ? null
      : {
          'lat': double.parse(l.lat.toStringAsFixed(5)),
          'lng': double.parse(l.lng.toStringAsFixed(5)),
          'accuracy': l.accuracy,
          'at': l.at.toUtc().toIso8601String(),
        };

  @override
  Future<ActiveSos> start({
    required CheckInContact contact,
    required int minutes,
    required String zone,
    CheckInLocation? location,
  }) async {
    final json = await _post('start', {
      'email': contact.email,
      'contactName': contact.name,
      'travelerName': contact.travelerName,
      'minutes': minutes,
      'zone': zone,
      'location': ?_location(location),
    });
    final id = json['id'];
    final secret = json['secret'];
    final ends = DateTime.tryParse('${json['endsAt']}');
    if (id is! String || secret is! String || ends == null) {
      throw const CheckInRefused(CheckInTrouble.busy);
    }
    return ActiveSos(
      id: id,
      secret: secret,
      endsAt: ends.toUtc(),
      contactName: contact.name,
      sentAt: DateTime.tryParse('${json['sentAt']}')?.toUtc(),
    );
  }

  @override
  Future<void> ping(ActiveSos s, {CheckInLocation? location}) => _post('ping', {
    'id': s.id,
    'secret': s.secret,
    'location': ?_location(location),
  });

  @override
  Future<void> end(ActiveSos s) =>
      _post('end', {'id': s.id, 'secret': s.secret});
}

/// The phone's SOS settings and the running share.  On the phone only.
class SosBook extends ChangeNotifier {
  SosBook._(this._prefs, this._active, this._minutes, this._caller, this._q);

  static const activeKey = 'sos.active';
  static const minutesKey = 'sos.minutes';
  static const callerKey = 'sos.caller';
  static const queuedKey = 'sos.queued';

  static Future<SosBook>? _shared;

  static Future<SosBook> shared() => _shared ??= load();

  @visibleForTesting
  static void resetShared() => _shared = null;

  static Future<SosBook> load() async {
    final prefs = await SharedPreferences.getInstance();
    ActiveSos? active;
    try {
      active = ActiveSos.fromJson(jsonDecode(prefs.getString(activeKey) ?? ''));
    } on FormatException {
      // None, or damaged: nothing running.
    }
    final minutes = prefs.getInt(minutesKey);
    return SosBook._(
      prefs,
      active,
      sosMinutes.contains(minutes) ? minutes! : 30,
      prefs.getString(callerKey) ?? '',
      DateTime.tryParse(prefs.getString(queuedKey) ?? '')?.toUtc(),
    );
  }

  final SharedPreferences _prefs;
  ActiveSos? _active;
  int _minutes;
  String _caller;
  DateTime? _q;

  ActiveSos? get active => _active;
  int get minutes => _minutes;

  /// The name the fake call shows; empty means the default.
  String get caller => _caller;

  /// When a trigger was queued for lack of a connection; null when none.
  DateTime? get queuedAt => _q;

  Future<void> keep(ActiveSos? s) async {
    if (s == null) {
      await removeStored(_prefs, activeKey);
    } else {
      await storeString(_prefs, activeKey, jsonEncode(s.toJson()));
    }
    _active = s;
    notifyListeners();
  }

  Future<void> setMinutes(int m) async {
    if (!sosMinutes.contains(m)) throw ArgumentError.value(m, 'minutes');
    await _prefs.setInt(minutesKey, m);
    _minutes = m;
    notifyListeners();
  }

  Future<void> setCaller(String name) async {
    final t = name.trim();
    await storeString(_prefs, callerKey, t);
    _caller = t;
    notifyListeners();
  }

  /// Keeps a trigger made offline, to share as soon as there is a connection.
  Future<void> queue(DateTime? at) async {
    if (at == null) {
      await removeStored(_prefs, queuedKey);
    } else {
      await storeString(_prefs, queuedKey, at.toUtc().toIso8601String());
    }
    _q = at?.toUtc();
    notifyListeners();
  }

  /// PRV-02: a running share is ended on the server first, then everything
  /// is deleted.
  Future<void> eraseAll({SosService? service}) async {
    final s = _active;
    if (s != null && service != null) {
      try {
        await service.end(s);
      } on CheckInRefused {
        // Gone already, or offline: it ends on its own time.
      }
    }
    for (final k in [activeKey, minutesKey, callerKey, queuedKey]) {
      await removeStored(_prefs, k);
    }
    _active = null;
    _minutes = 30;
    _caller = '';
    _q = null;
    notifyListeners();
  }
}

/// What a trigger did, for the page.
enum SosState {
  /// Counting down: nothing sent yet, and it can be cancelled silently.
  counting,

  /// Sending to the server.
  starting,

  /// The server is sharing.
  sharing,

  /// No connection: queued, shared as soon as there is one.
  queued,

  /// No confirmed contact, or sharing is off: offer the message instead.
  unavailable,

  /// Cancelled before anything was sent.
  cancelled,

  /// Stopped by the traveller, or its time ran out.
  ended,

  /// A rehearsal: nothing is ever sent.
  trial,
}

/// One trigger, from countdown to the end of sharing.  The page draws it; the
/// keeper below keeps the position going while the app is open.
class SosRun extends ChangeNotifier {
  SosRun({
    required this.book,
    required this.service,
    required this.contact,
    required this.open,
    required this.locate,
    required this.zone,
    this.trial = false,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final SosBook book;
  final SosService? service;

  /// The confirmed safety contact, if the traveller set one.
  final CheckInContact? contact;

  /// The server has sharing on.
  final bool open;
  final Future<CheckInLocation?> Function() locate;
  final Future<String> Function() zone;
  final bool trial;
  final DateTime Function() _now;

  SosState _state = SosState.counting;
  SosState get state => _state;
  int _left = sosCancelSeconds;
  int get secondsLeft => _left;
  CheckInTrouble? trouble;
  Timer? _timer;

  bool get canShare => open && service != null && contact != null && !trial;

  void _set(SosState s) {
    _state = s;
    notifyListeners();
  }

  /// Starts the trigger: an SOS already running is simply shown.
  void begin() {
    final running = book.active;
    if (running != null && !running.endedBy(_now())) {
      _set(SosState.sharing);
      return;
    }
    if (trial) {
      _set(SosState.trial);
      return;
    }
    if (!canShare) {
      _set(SosState.unavailable);
      return;
    }
    _left = sosCancelSeconds;
    _set(SosState.counting);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _left--;
      if (_left <= 0) {
        t.cancel();
        unawaited(send());
      } else {
        notifyListeners();
      }
    });
  }

  /// Cancels a trigger before anything was sent, or a queued one: silently.
  Future<void> cancel() async {
    _timer?.cancel();
    await book.queue(null);
    _set(SosState.cancelled);
  }

  /// Sends it now (the countdown ran out, or a queued one met a connection).
  Future<void> send() async {
    final s = service;
    final c = contact;
    if (s == null || c == null) return _set(SosState.unavailable);
    _set(SosState.starting);
    try {
      final active = await s.start(
        contact: c,
        minutes: book.minutes,
        zone: await zone(),
        location: await locate(),
      );
      await book.queue(null);
      await book.keep(active);
      _set(SosState.sharing);
    } on CheckInRefused catch (e) {
      trouble = e.trouble;
      if (e.trouble == CheckInTrouble.offline) {
        await book.queue(_now());
        _set(SosState.queued);
      } else {
        await book.queue(null);
        _set(SosState.unavailable);
      }
    }
  }

  /// Stops sharing: the contact's page says it ended; nothing else is sent.
  Future<void> stop() async {
    final s = book.active;
    if (s != null) {
      try {
        await service?.end(s);
      } on CheckInRefused {
        // Offline or gone: it still ends on its own time.
      }
      await book.keep(null);
    }
    _set(SosState.ended);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// Keeps a running share's position going while the app is open (every 30
/// seconds and on coming back), ends it on its time, and sends a trigger that
/// was queued offline as soon as the server answers.
class SosKeeper with WidgetsBindingObserver {
  SosKeeper({
    required this.book,
    required this.service,
    required this.contact,
    required this.locate,
    required this.zone,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final SosBook book;
  final SosService service;
  final Future<CheckInContact?> Function() contact;
  final Future<CheckInLocation?> Function() locate;
  final Future<String> Function() zone;
  final DateTime Function() _now;
  Timer? _timer;

  void attach() {
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => unawaited(tick()),
    );
    unawaited(tick());
  }

  void detach() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(tick());
  }

  Future<void> tick() async {
    final s = book.active;
    try {
      if (s != null) {
        if (s.endedBy(_now())) {
          await book.keep(null);
          return;
        }
        await service.ping(s, location: await locate());
        return;
      }
      final queued = book.queuedAt;
      if (queued == null) return;
      // A trigger queued more than its share time ago is no longer wanted.
      if (_now().difference(queued) > Duration(minutes: book.minutes)) {
        await book.queue(null);
        return;
      }
      final c = await contact();
      if (c == null) return;
      final active = await service.start(
        contact: c,
        minutes: book.minutes,
        zone: await zone(),
        location: await locate(),
      );
      await book.queue(null);
      await book.keep(active);
    } on CheckInRefused catch (e) {
      if (e.trouble == CheckInTrouble.gone) await book.keep(null);
      if (s == null && e.trouble != CheckInTrouble.offline) {
        await book.queue(null);
      }
    } on StorageRefused {
      // The phone's copy stays; the server has the truth.
    }
  }
}
