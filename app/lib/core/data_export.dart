/// "Export my data" (PRV-01, PRV-02): everything TravelBuddy keeps on this
/// phone as one readable file, with the photos it names, handed to the
/// phone's share sheet.  The traveller chooses where it goes (Files, Mail,
/// a cloud drive); TravelBuddy itself sends nothing anywhere.
library;

import 'dart:convert';
import 'dart:io';

import 'package:share_plus/share_plus.dart';

import '../guide/guide_profile.dart';
import '../safety/checkin.dart';
import '../safety/sos.dart';
import '../kids/child_card_book.dart';
import '../kids/meeting_point_book.dart';
import '../medication/medication_book.dart';
import '../safety/ride_book.dart';
import '../trips/shared_trip.dart';
import '../trips/trip_book.dart';
import '../wallet/wallet_book.dart';
import 'photo_record_book.dart';

/// What is exported: the file's text and the photo files it names.
class DataExport {
  const DataExport({required this.json, required this.photos});

  /// Indented JSON, readable in any text editor.
  final String json;

  /// Full paths of the photos that exist on the phone.
  final List<String> photos;

  /// The file name for [day]: travelbuddy-data-2027-01-02.json.
  static String fileName(DateTime day) =>
      'travelbuddy-data-${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}.json';
}

/// Builds the export from the stores the app holds.  A store that is not
/// loaded (null) is left out rather than written as empty.
DataExport buildExport({
  required TripBook trips,
  required MedicationBook medication,
  WalletBook? wallet,
  ChildCardBook? childCards,
  RideBook? rides,
  MeetingPointBook? meetingPoints,
  GuideProfile? guide,
  CheckInBook? checkIn,
  SosBook? sos,
  GroupBook? groups,
  required DateTime now,
  required String appVersion,
}) {
  final photos = <String>[];
  List<Map<String, Object?>> records<T>(
    PhotoRecordBook<T> book,
    Map<String, Object?> Function(T) toJson,
  ) {
    for (final r in book.records) {
      for (final p in book.photosOf(r)) {
        final file = book.photoFile(p);
        if (file != null && !photos.contains(file) && File(file).existsSync()) {
          photos.add(file);
        }
      }
    }
    return [for (final r in book.records) toJson(r)];
  }

  final data = <String, Object?>{
    'app': 'TravelBuddy',
    'appVersion': appVersion,
    'exportedAt': now.toUtc().toIso8601String(),
    'note':
        'Everything TravelBuddy keeps on this phone. Photos are the files '
        'shared with this one; each record names its photo file.',
    'trips': [for (final t in trips.trips) t.toJson()],
    'travelers': [for (final t in trips.travelers) t.toJson()],
    'activeTripId': ?trips.active?.id,
    'medicines': [for (final p in medication.plans) p.toJson()],
    if (wallet != null) 'wallet': records(wallet, (i) => i.toJson()),
    if (childCards != null)
      'childCards': records(childCards, (c) => c.toJson()),
    if (rides != null) 'rides': records(rides, (r) => r.toJson()),
    if (meetingPoints != null)
      'meetingPoints': records(meetingPoints, (m) => m.toJson()),
    if (guide != null)
      'guide': {
        'name': ?guide.name,
        'callMe': ?guide.callMe,
        'tone': guide.tone.name,
        'memories': [for (final m in guide.memories) m.toJson()],
      },
    // GRP-01: which trips are shared, as whom and with whom; never the
    // secret that lets this phone sync them.
    if (groups != null && groups.links.isNotEmpty)
      'sharedTrips': [
        for (final g in groups.links)
          {
            'tripId': g.tripId,
            'myName': g.myName,
            'sharedWith': [
              for (final m in g.members)
                if (m.id != g.memberId) m.name,
            ],
            'stillShared': !g.gone,
            'lastSync': g.lastSync?.toIso8601String(),
            'deletedFromServerBy': g.expiresAt?.toIso8601String(),
            // GRP-03: until when this phone shows the group where it is.
            'showingMyLocationUntil': groups
                .whereUntil(g.tripId, now.toUtc())
                ?.toIso8601String(),
          },
      ],
    // SOL-01: the contact and a running check-in, without its secret (the
    // key that answers it on the server stays on the phone).
    if (checkIn != null && (checkIn.contact != null || checkIn.active != null))
      'checkIn': {
        'contact': ?checkIn.contact?.toJson(),
        if (checkIn.active case final c?)
          'running': {
            for (final e in c.toJson().entries)
              if (e.key != 'secret' && e.key != 'id') e.key: e.value,
          },
      },
    // WSF-01: the discreet SOS settings and a running share, without its
    // keys.
    if (sos != null)
      'discreetSos': {
        'shareMinutes': sos.minutes,
        if (sos.caller.isNotEmpty) 'fakeCaller': sos.caller,
        if (sos.active case final s?)
          'sharing': {
            'until': s.endsAt.toIso8601String(),
            'contact': s.contactName,
            'emailedAt': s.sentAt?.toIso8601String(),
          },
      },
  };
  return DataExport(
    json: const JsonEncoder.withIndent('  ').convert(data),
    photos: photos,
  );
}

/// Writes the file to the phone's temporary folder and opens the share
/// sheet with it and the photos.  Replaced in tests.
typedef ExportSharer = Future<void> Function(
  String file,
  List<String> photos,
  String subject,
);

Future<void> shareExport(String file, List<String> photos, String subject) =>
    SharePlus.instance.share(
      ShareParams(
        subject: subject,
        files: [XFile(file), for (final p in photos) XFile(p)],
      ),
    );

/// Writes [export] as [DataExport.fileName] in a new temporary folder and
/// returns its path.
Future<String> writeExport(DataExport export, DateTime now) async {
  final dir = await Directory.systemTemp.createTemp('export');
  final file = File('${dir.path}/${DataExport.fileName(now)}');
  await file.writeAsString(export.json, flush: true);
  return file.path;
}
