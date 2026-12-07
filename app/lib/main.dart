import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'settings/app_settings.dart';
import 'trips/trip_book.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await AppSettings.load();
  final book = await TripBook.load();
  runApp(TravelBuddyApp(settings: settings, book: book));
}
