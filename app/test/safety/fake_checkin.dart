import 'package:travelbuddy/safety/checkin.dart';

/// The clock of the check-in tests.
final checkInTestNow = DateTime.utc(2027, 1, 2, 18);
DateTime get _now => checkInTestNow;

/// Stands in for the check-in server (SOL-01): records what the app sent,
/// answers as the real server would, and can refuse the next call.
class FakeCheckIn implements CheckInService {
  ContactState state = ContactState.waiting;
  final asked = <CheckInContact>[];
  Map<String, Object?>? started;
  CheckInLocation? startLocation;
  final pings = <CheckInLocation?>[];
  final extended = <DateTime>[];
  int ended = 0;
  int statusCalls = 0;
  CheckInTrouble? failNext;
  DateTime? due;
  bool alerted = false;
  DateTime? sentAt;

  void _maybeFail() {
    final t = failNext;
    if (t != null) {
      failNext = null;
      throw CheckInRefused(t);
    }
  }

  CheckInStatus get _status => CheckInStatus(
    dueAt: due ?? _now,
    alerted: alerted,
    sentAt: sentAt,
    emailFailed: alerted && sentAt == null,
  );

  @override
  Future<(ContactState, bool)> askContact(CheckInContact contact) async {
    _maybeFail();
    asked.add(contact);
    return (state, state == ContactState.waiting);
  }

  @override
  Future<ContactState> contactState(String email) async {
    _maybeFail();
    return state;
  }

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
    _maybeFail();
    started = {
      'email': contact.email,
      'name': contact.name,
      'traveler': contact.travelerName,
      'dueAt': dueAt,
      'grace': graceMinutes,
      'plan': plan,
      'zone': zone,
      'share': shareLocation,
    };
    startLocation = location;
    due = dueAt.toUtc();
    return ActiveCheckIn(
      id: 'AAAAAAAAAAAAAAAAAAAAAA',
      secret: 'S' * 43,
      dueAt: due!,
      graceMinutes: graceMinutes,
      contact: contact,
      startedAt: _now,
      plan: plan,
      shareLocation: shareLocation,
      lastHeard: _now,
    );
  }

  @override
  Future<CheckInStatus> ping(
    ActiveCheckIn c, {
    CheckInLocation? location,
  }) async {
    _maybeFail();
    pings.add(location);
    return _status;
  }

  @override
  Future<CheckInStatus> extend(ActiveCheckIn c, DateTime dueAt) async {
    _maybeFail();
    extended.add(dueAt);
    due = dueAt.toUtc();
    return _status;
  }

  @override
  Future<void> end(ActiveCheckIn c) async {
    _maybeFail();
    ended++;
  }

  @override
  Future<CheckInStatus> status(ActiveCheckIn c) async {
    _maybeFail();
    statusCalls++;
    return _status;
  }
}
