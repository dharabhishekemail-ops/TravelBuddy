/// Check-in timer (SOL-01, decision 11).  The traveler says "check in by
/// 23:00"; if they have not answered 15 minutes after it, the TravelBuddy
/// server e-mails their safety contact once, with the last known location,
/// its time and accuracy, and the plan.  The server does it, so it works when
/// the phone is off, lost or out of signal.  The contact confirms their
/// address once, from an e-mail, before any check-in can name them.
///
/// Only e-mail is built.  SMS and a notification to the contact's own app are
/// shown as "not available yet" (acceptance: the screen says which channels
/// are set up and whether each was sent).  The switch is the server's
/// `checkin.enabled`; without it the page says the alerts are not on.
library;

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../conversation/worker_client.dart';
import '../core/stored_changes.dart';

/// Who is told, and the traveler's name as the contact knows it.
class CheckInContact {
  const CheckInContact({
    required this.name,
    required this.email,
    required this.travelerName,
  });

  final String name;
  final String email;
  final String travelerName;

  Map<String, Object?> toJson() => {
    'name': name,
    'email': email,
    'travelerName': travelerName,
  };

  static CheckInContact? fromJson(Object? json) {
    if (json is! Map) return null;
    final name = json['name'];
    final email = json['email'];
    final traveler = json['travelerName'];
    if (name is! String || email is! String || traveler is! String) {
      return null;
    }
    return CheckInContact(name: name, email: email, travelerName: traveler);
  }
}

/// What the server knows of a contact's address.
enum ContactState {
  /// Nobody asked them yet, or they have not pressed Confirm.
  waiting,

  /// They pressed Confirm: check-ins may name them.
  confirmed,

  /// They pressed Stop: nothing will be sent to them again.
  stopped,
}

/// A check-in the server is timing: its handle, and what the phone shows.
class ActiveCheckIn {
  const ActiveCheckIn({
    required this.id,
    required this.secret,
    required this.dueAt,
    required this.graceMinutes,
    required this.contact,
    required this.startedAt,
    this.plan = '',
    this.shareLocation = false,
    this.lastHeard,
    this.alertedAt,
    this.emailFailed = false,
  });

  final String id;
  final String secret;
  final DateTime dueAt;
  final int graceMinutes;
  final CheckInContact contact;
  final DateTime startedAt;
  final String plan;
  final bool shareLocation;

  /// When the server last heard from this phone.
  final DateTime? lastHeard;

  /// When the contact was e-mailed (the check-in was missed).
  final DateTime? alertedAt;

  /// The check-in was missed but the e-mail could not be sent.
  final bool emailFailed;

  /// When the contact is e-mailed if the traveler does not answer.
  DateTime get alertAt => dueAt.add(Duration(minutes: graceMinutes));

  bool get missed => alertedAt != null || emailFailed;

  ActiveCheckIn copyWith({
    DateTime? dueAt,
    DateTime? lastHeard,
    DateTime? alertedAt,
    bool? emailFailed,
  }) => ActiveCheckIn(
    id: id,
    secret: secret,
    dueAt: dueAt ?? this.dueAt,
    graceMinutes: graceMinutes,
    contact: contact,
    startedAt: startedAt,
    plan: plan,
    shareLocation: shareLocation,
    lastHeard: lastHeard ?? this.lastHeard,
    alertedAt: alertedAt ?? this.alertedAt,
    emailFailed: emailFailed ?? this.emailFailed,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'secret': secret,
    'dueAt': dueAt.toUtc().toIso8601String(),
    'graceMinutes': graceMinutes,
    'contact': contact.toJson(),
    'startedAt': startedAt.toUtc().toIso8601String(),
    'plan': plan,
    'shareLocation': shareLocation,
    'lastHeard': lastHeard?.toUtc().toIso8601String(),
    'alertedAt': alertedAt?.toUtc().toIso8601String(),
    'emailFailed': emailFailed,
  };

  static ActiveCheckIn? fromJson(Object? json) {
    if (json is! Map) return null;
    DateTime? time(Object? v) =>
        v is String ? DateTime.tryParse(v)?.toUtc() : null;
    final id = json['id'];
    final secret = json['secret'];
    final due = time(json['dueAt']);
    final started = time(json['startedAt']);
    final grace = json['graceMinutes'];
    final contact = CheckInContact.fromJson(json['contact']);
    if (id is! String ||
        secret is! String ||
        due == null ||
        started == null ||
        grace is! int ||
        contact == null) {
      return null;
    }
    return ActiveCheckIn(
      id: id,
      secret: secret,
      dueAt: due,
      graceMinutes: grace,
      contact: contact,
      startedAt: started,
      plan: json['plan'] is String ? json['plan']! as String : '',
      shareLocation: json['shareLocation'] == true,
      lastHeard: time(json['lastHeard']),
      alertedAt: time(json['alertedAt']),
      emailFailed: json['emailFailed'] == true,
    );
  }
}

/// A position for the contact: only sent when the traveler chose to share.
typedef CheckInLocation = ({
  double lat,
  double lng,
  double accuracy,
  DateTime at,
});

/// What the server says about a running check-in.
class CheckInStatus {
  const CheckInStatus({
    required this.dueAt,
    required this.alerted,
    this.sentAt,
    this.emailFailed = false,
  });
  final DateTime dueAt;

  /// The check-in was missed: the server tried to e-mail the contact.
  final bool alerted;
  final DateTime? sentAt;
  final bool emailFailed;

  static CheckInStatus fromJson(Map<String, Object?> json) {
    DateTime? time(Object? v) =>
        v is String ? DateTime.tryParse(v)?.toUtc() : null;
    return CheckInStatus(
      dueAt: time(json['dueAt']) ?? DateTime.now().toUtc(),
      alerted: json['state'] == 'alerted',
      sentAt: time(json['sentAt']),
      emailFailed: json['emailFailed'] == true,
    );
  }
}

/// Why the server said no.
enum CheckInTrouble {
  /// Check-in alerts are not switched on.
  off,

  /// The contact has not confirmed their address (or pressed Stop).
  notConfirmed,

  /// The server no longer has this check-in (it ended, or a day passed).
  gone,

  /// It was already missed: the contact was told.
  alerted,

  /// Today's check-ins or contact requests from this phone are used up.
  limit,

  /// No connection.
  offline,

  /// The server is busy: try again.
  busy,

  /// Something the app sent was refused.
  rejected,
}

class CheckInRefused implements Exception {
  const CheckInRefused(this.trouble);
  final CheckInTrouble trouble;
  @override
  String toString() => 'CheckInRefused($trouble)';
}

/// The check-in server; tests use a fake.
abstract class CheckInService {
  /// E-mails [contact] a confirmation link, unless they confirmed already.
  /// Returns their state and whether an e-mail went out.
  Future<(ContactState, bool sent)> askContact(CheckInContact contact);

  Future<ContactState> contactState(String email);

  Future<ActiveCheckIn> start({
    required CheckInContact contact,
    required DateTime dueAt,
    required int graceMinutes,
    required String plan,
    required String zone,
    required bool shareLocation,
    CheckInLocation? location,
  });

  /// Tells the server this phone is still in touch (and where, if shared).
  Future<CheckInStatus> ping(ActiveCheckIn c, {CheckInLocation? location});

  Future<CheckInStatus> extend(ActiveCheckIn c, DateTime dueAt);

  /// Ends it: nothing is sent, and the server deletes it.
  Future<void> end(ActiveCheckIn c);

  Future<CheckInStatus> status(ActiveCheckIn c);
}

/// What a server refusal means, for check-ins and the discreet SOS alike.
CheckInTrouble checkInTroubleOf(WorkerRefused e) => switch (e.detail) {
  'checkin-off' => CheckInTrouble.off,
  'contact-not-confirmed' => CheckInTrouble.notConfirmed,
  'checkin-gone' => CheckInTrouble.gone,
  'checkin-alerted' => CheckInTrouble.alerted,
  'install-cap' => CheckInTrouble.limit,
  _ => switch (e.reason) {
    LiveRefusal.offline => CheckInTrouble.offline,
    LiveRefusal.busy || LiveRefusal.notConfigured => CheckInTrouble.busy,
    LiveRefusal.off => CheckInTrouble.off,
    _ => CheckInTrouble.rejected,
  },
};

/// The app's check-in server: set at start while the server has it on.
CheckInService? checkInService;

/// [CheckInService] through the TravelBuddy server.
class ServerCheckIn implements CheckInService {
  ServerCheckIn(this.worker, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final WorkerClient worker;
  final DateTime Function() _now;

  Future<Map<String, Object?>> _post(
    String path,
    Map<String, Object?> body,
  ) async {
    try {
      return await worker.post('/v1/checkin/$path', body);
    } on WorkerRefused catch (e) {
      throw CheckInRefused(checkInTroubleOf(e));
    }
  }

  static ContactState _state(Map<String, Object?> json) =>
      json['stopped'] == true
      ? ContactState.stopped
      : json['confirmed'] == true
      ? ContactState.confirmed
      : ContactState.waiting;

  static Map<String, Object?> _handle(ActiveCheckIn c) => {
    'id': c.id,
    'secret': c.secret,
  };

  static Map<String, Object?>? _location(CheckInLocation? l) => l == null
      ? null
      : {
          'lat': double.parse(l.lat.toStringAsFixed(5)),
          'lng': double.parse(l.lng.toStringAsFixed(5)),
          'accuracy': l.accuracy,
          'at': l.at.toUtc().toIso8601String(),
        };

  @override
  Future<(ContactState, bool)> askContact(CheckInContact contact) async {
    final json = await _post('contact', {
      'email': contact.email,
      'contactName': contact.name,
      'travelerName': contact.travelerName,
    });
    return (_state(json), json['sent'] == true);
  }

  @override
  Future<ContactState> contactState(String email) async =>
      _state(await _post('contact/status', {'email': email}));

  @override
  Future<ActiveCheckIn> start({
    required CheckInContact contact,
    required DateTime dueAt,
    required int graceMinutes,
    required String plan,
    required String zone,
    required bool shareLocation,
    CheckInLocation? location,
  }) async {
    final json = await _post('start', {
      'email': contact.email,
      'contactName': contact.name,
      'travelerName': contact.travelerName,
      'dueAt': dueAt.toUtc().toIso8601String(),
      'graceMinutes': graceMinutes,
      'plan': plan,
      'zone': zone,
      'location': ?_location(shareLocation ? location : null),
    });
    final id = json['id'];
    final secret = json['secret'];
    if (id is! String || secret is! String) {
      throw const CheckInRefused(CheckInTrouble.busy);
    }
    final now = _now().toUtc();
    return ActiveCheckIn(
      id: id,
      secret: secret,
      dueAt: DateTime.tryParse('${json['dueAt']}')?.toUtc() ?? dueAt.toUtc(),
      graceMinutes: graceMinutes,
      contact: contact,
      startedAt: now,
      plan: plan,
      shareLocation: shareLocation,
      lastHeard: now,
    );
  }

  @override
  Future<CheckInStatus> ping(ActiveCheckIn c, {CheckInLocation? location}) =>
      _post('ping', {
        ..._handle(c),
        'location': ?_location(c.shareLocation ? location : null),
      }).then(CheckInStatus.fromJson);

  @override
  Future<CheckInStatus> extend(ActiveCheckIn c, DateTime dueAt) => _post(
    'extend',
    {..._handle(c), 'dueAt': dueAt.toUtc().toIso8601String()},
  ).then(CheckInStatus.fromJson);

  @override
  Future<void> end(ActiveCheckIn c) => _post('end', _handle(c));

  @override
  Future<CheckInStatus> status(ActiveCheckIn c) =>
      _post('status', _handle(c)).then(CheckInStatus.fromJson);
}

/// The earliest and latest check-in the server accepts.
const checkInMinLead = Duration(minutes: 5);
const checkInMaxLead = Duration(hours: 24);

/// The grace periods offered, in minutes.
const checkInGraceChoices = [10, 15, 30];

/// Names as the server accepts them: letters, marks, spaces, ' . - only
/// (nothing that could carry a link to someone who never agreed).
bool checkInNameOk(String v) {
  final t = v.trim();
  return t.isNotEmpty &&
      t.length <= 60 &&
      RegExp(r"^[\p{L}\p{M}' .-]+$", unicode: true).hasMatch(t);
}

bool checkInEmailOk(String v) =>
    RegExp(r'^[^\s@]{1,64}@[^\s@]{1,190}\.[^\s@]{2,24}$').hasMatch(v.trim());

/// The phone's copy of the running check-in and the last contact used.  Kept
/// on the phone only (the server keeps its own, and deletes it when the
/// check-in ends).
class CheckInBook extends ChangeNotifier {
  CheckInBook._(this._prefs, this._active, this._contact);

  static const activeKey = 'checkin.active';
  static const contactKey = 'checkin.contact';

  static Future<CheckInBook>? _shared;

  /// The app's book, loaded once.
  static Future<CheckInBook> shared() => _shared ??= load();

  @visibleForTesting
  static void resetShared() => _shared = null;

  static Future<CheckInBook> load() async {
    final prefs = await SharedPreferences.getInstance();
    ActiveCheckIn? active;
    CheckInContact? contact;
    try {
      active = ActiveCheckIn.fromJson(
        jsonDecode(prefs.getString(activeKey) ?? 'null'),
      );
      contact = CheckInContact.fromJson(
        jsonDecode(prefs.getString(contactKey) ?? 'null'),
      );
    } on FormatException {
      // A damaged record is dropped rather than shown wrong.
    }
    return CheckInBook._(prefs, active, contact);
  }

  final SharedPreferences _prefs;
  ActiveCheckIn? _active;
  CheckInContact? _contact;

  ActiveCheckIn? get active => _active;
  CheckInContact? get contact => _contact;

  Future<void> keepContact(CheckInContact c) async {
    await storeString(_prefs, contactKey, jsonEncode(c.toJson()));
    _contact = c;
    notifyListeners();
  }

  Future<void> keep(ActiveCheckIn? c) async {
    if (c == null) {
      await removeStored(_prefs, activeKey);
    } else {
      await storeString(_prefs, activeKey, jsonEncode(c.toJson()));
    }
    _active = c;
    notifyListeners();
  }

  /// Applies what the server said to the phone's copy.
  Future<void> heard(CheckInStatus s, DateTime now) async {
    final c = _active;
    if (c == null) return;
    await keep(
      c.copyWith(
        dueAt: s.dueAt,
        lastHeard: now.toUtc(),
        alertedAt: s.sentAt,
        emailFailed: s.alerted && s.sentAt == null,
      ),
    );
  }

  /// PRV-02: a running check-in is ended on the server first (otherwise the
  /// contact would be e-mailed about a phone that deleted it), then both
  /// records are deleted.  Ending is best effort: offline, the server's
  /// check-in still runs and is deleted a day after its alert.
  Future<void> eraseAll({CheckInService? service}) async {
    final c = _active;
    if (c != null && service != null) {
      try {
        await service.end(c);
      } on CheckInRefused {
        // Gone already, or offline: nothing more the phone can do.
      }
    }
    await removeStored(_prefs, activeKey);
    await removeStored(_prefs, contactKey);
    _active = null;
    _contact = null;
    notifyListeners();
  }
}

/// Keeps the server in touch while the app is open: at start, whenever the
/// app comes back to the front, and every ten minutes in the front.  Each
/// ping carries the position when the traveler chose to share it.
class CheckInKeeper with WidgetsBindingObserver {
  CheckInKeeper({
    required this.book,
    required this.service,
    this.locate,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  final CheckInBook book;
  final CheckInService service;
  final Future<CheckInLocation?> Function()? locate;
  final DateTime Function() _now;
  Timer? _timer;

  void attach() {
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(
      const Duration(minutes: 10),
      (_) => unawaited(ping()),
    );
    unawaited(ping());
  }

  void detach() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(ping());
  }

  /// One ping, if a check-in is running and not yet missed.
  Future<void> ping() async {
    final c = book.active;
    if (c == null) return;
    try {
      final status = c.missed
          ? await service.status(c)
          : await service.ping(
              c,
              location: c.shareLocation ? await locate?.call() : null,
            );
      await book.heard(status, _now());
    } on CheckInRefused catch (e) {
      // The server ended it (it deleted a missed check-in after a day).
      if (e.trouble == CheckInTrouble.gone) await book.keep(null);
    } on StorageRefused {
      // The phone's copy stays as it was; the server has the truth.
    }
  }
}
