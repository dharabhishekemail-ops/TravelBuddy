import 'dart:async';

import 'travel/flights.dart';
import 'travel/stays.dart';

import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'conversation/worker_client.dart';
import 'wallet/incoming_tickets.dart';
import 'location/place_card.dart';
import 'location/route_map.dart';
import 'conversation/live_session.dart';
import 'conversation/voice_output.dart';
import 'guide/conversation_screen.dart';
import 'guide/guide_voice.dart';
import 'guide/live_guide_voice.dart';
import 'guide/guide_profile.dart';
import 'kids/child_card_book.dart';
import 'kids/meeting_point_book.dart';
import 'medication/medication_book.dart';
import 'location/here.dart';
import 'safety/checkin.dart';
import 'safety/checkin_screen.dart';
import 'safety/ride_book.dart';
import 'safety/sos.dart';
import 'safety/sos_screen.dart' show sosLocate;
import 'safety/sos_shortcut.dart';
import 'settings/app_settings.dart';
import 'theme/fonts.dart';
import 'trips/group_vote.dart';
import 'trips/group_where.dart';
import 'trips/shared_trip.dart';
import 'trips/trip_book.dart';
import 'wallet/wallet_book.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicences();
  final settings = await AppSettings.load();
  final book = await TripBook.load();
  final medication = await MedicationBook.load();
  final childCards = await ChildCardBook.load();
  final wallet = await WalletBook.load();
  final rides = await RideBook.load();
  final meetingPoints = await MeetingPointBook.load();
  final guide = await GuideProfile.load();
  // Talking with Lina (WP-11) and her video face (WP-28) are offered only while
  // the server says so.
  final worker = WorkerClient(Uri.parse(travelBuddyServer));
  linaServer = worker;
  linaConfig = worker.config;
  // Tickets opened or shared into the app from Mail, Files or Photos.
  incomingTickets = PhoneIncomingTickets();
  // The in-app map's route line and the place photos: only when the server
  // has them on (Google Maps Platform keys, RELEASE_SETUP G).
  final Future<LiveConfig?> features = worker.config().then<LiveConfig?>(
    (c) => c,
    onError: (Object _) => null, // offline at start: both stay off
  );
  routesOn = () => features.then((c) => c?.routesEnabled ?? false);
  // Lina books flights (WP-39): only while the server has a travel provider;
  // without one the trip page keeps its Google Flights hand-off.
  unawaited(
    features.then((c) {
      if (c != null && c.travelEnabled) {
        flightSupply = ServerFlightSupply(
          worker,
          bookingOpen: c.bookingEnabled,
        );
      }
      // Check-in alerts (SOL-01): new check-ins only while the server can
      // e-mail; a running one can always be answered.
      checkInOpen = c?.checkInEnabled ?? false;
      // Shared trips (GRP-01): new shares and joins only while on.
      groupsOpen = c?.groupsEnabled ?? false;
      // Hotels: their own switch (the provider grants them separately).
      if (c != null && c.staysEnabled) {
        staySupply = ServerStaySupply(worker, bookingOpen: c.bookingEnabled);
      }
    }),
  );
  // A running check-in keeps the server in touch while the app is open.
  checkInService = ServerCheckIn(worker);
  unawaited(
    CheckInBook.shared().then(
      (book) => CheckInKeeper(
        book: book,
        service: checkInService!,
        locate: () async {
          try {
            final here = await locator.locate(
              WidgetsBinding.instance.platformDispatcher.locale,
            );
            return (
              lat: here.latitude,
              lng: here.longitude,
              accuracy: here.accuracyMeters,
              at: here.at,
            );
          } on HereUnavailable {
            return null;
          }
        },
      ).attach(),
    ),
  );
  // Discreet SOS (WSF-01): the icon's shortcut, and a running share kept
  // going while the app is open (or a trigger made offline sent later).
  sosShortcut = PhoneSosShortcut();
  sosService = ServerSos(worker);
  unawaited(
    SosBook.shared().then(
      (book) => SosKeeper(
        book: book,
        service: sosService!,
        contact: () async => (await CheckInBook.shared()).contact,
        locate: () =>
            sosLocate(WidgetsBinding.instance.platformDispatcher.locale),
        zone: () => checkInZone(),
      ).attach(),
    ),
  );
  // Shared trips keep in step while the app is open (GRP-01).
  unawaited(
    GroupBook.shared().then((groups) {
      groupSync = GroupSync(book: book, groups: groups, worker: worker);
      GroupKeeper(groupSync!, book);
      // Where everyone is (GRP-03): only while the traveller shows it and
      // the app is open.
      groupWhere = GroupWhereService(sync: groupSync!);
      // Group decisions (GRP-04): read when their page is open.
      groupVote = GroupVoteService(sync: groupSync!);
      WhereKeeper(
        groupWhere!,
        () => WidgetsBinding.instance.platformDispatcher.locale,
      );
    }),
  );
  routeLine = (route, language) => routeFromServer(worker, route, language);
  placeLookup = (query, language) async =>
      (await features)?.placesEnabled ?? false
      ? worker.place(query, language: language)
      : null;
  // Lina speaks on her own page with her live voice (WP-11), the phone's voice
  // standing in when the live voice is not available.
  liveGuideVoiceFor = (actions) => LiveGuideVoice(
    open: ({required language, required onAudio, required onTurnComplete}) =>
        LiveSession(
          actions: actions,
          worker: worker,
          language: language,
          voice: linaVoice,
          onAudio: onAudio,
          onTurnComplete: onTurnComplete,
        ),
    output: PhonePcmOutput(),
    fallback: sharedGuideVoice,
  );
  runApp(
    TravelBuddyApp(
      settings: settings,
      book: book,
      medication: medication,
      childCards: childCards,
      wallet: wallet,
      rides: rides,
      meetingPoints: meetingPoints,
      guide: guide,
    ),
  );
}
