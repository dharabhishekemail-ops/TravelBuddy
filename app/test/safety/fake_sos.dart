/// A stand-in for the discreet SOS server (WSF-01): records what was sent.
library;

import 'package:travelbuddy/safety/checkin.dart';
import 'package:travelbuddy/safety/sos.dart';

final sosTestNow = DateTime.utc(2027, 1, 2, 13);

class FakeSosServer implements SosService {
  final started = <({String email, int minutes, CheckInLocation? at})>[];
  final pinged = <CheckInLocation?>[];
  final ended = <String>[];
  CheckInTrouble? failNext;
  bool emailFails = false;

  void _fail() {
    final f = failNext;
    if (f != null) {
      failNext = null;
      throw CheckInRefused(f);
    }
  }

  @override
  Future<ActiveSos> start({
    required CheckInContact contact,
    required int minutes,
    required String zone,
    CheckInLocation? location,
  }) async {
    _fail();
    started.add((email: contact.email, minutes: minutes, at: location));
    return ActiveSos(
      id: 'A' * 22,
      secret: 'S' * 43,
      endsAt: sosTestNow.add(Duration(minutes: minutes)),
      contactName: contact.name,
      sentAt: emailFails ? null : sosTestNow,
    );
  }

  @override
  Future<void> ping(ActiveSos s, {CheckInLocation? location}) async {
    _fail();
    pinged.add(location);
  }

  @override
  Future<void> end(ActiveSos s) async {
    _fail();
    ended.add(s.id);
  }
}
