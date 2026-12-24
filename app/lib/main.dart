import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'conversation/worker_client.dart';
import 'guide/face_test_screen.dart';
import 'guide/guide_profile.dart';
import 'kids/child_card_book.dart';
import 'medication/medication_book.dart';
import 'settings/app_settings.dart';
import 'theme/fonts.dart';
import 'trips/trip_book.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicences();
  final settings = await AppSettings.load();
  final book = await TripBook.load();
  final medication = await MedicationBook.load();
  final childCards = await ChildCardBook.load();
  final guide = await GuideProfile.load();
  // Lina's video face test (WP-28) is offered only while the server says so.
  final worker = WorkerClient(Uri.parse(travelBuddyServer));
  faceTestWorker = worker;
  faceTestAvailable = () async => (await worker.config()).faceEnabled;
  runApp(
    TravelBuddyApp(
      settings: settings,
      book: book,
      medication: medication,
      childCards: childCards,
      guide: guide,
    ),
  );
}
