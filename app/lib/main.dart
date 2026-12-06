import 'package:material_ui/material_ui.dart';

import 'registry/coverage_screen.dart';

/// TravelBuddy application entry point.
///
/// WP-01 shell: the eight proposed screens of Requirements v1.2
/// ("Walk through the app screens") exist as named destinations so that
/// every later work package lands in a known place.  Nothing here is
/// destination- or language-specific (GLB-01).
void main() {
  runApp(const TravelBuddyApp());
}

/// The screens named in Requirements v1.2, in the order the document lists them.
enum DeskScreen {
  welcome('Welcome', Icons.flight_takeoff, 'ACC-01'),
  companion('Companion', Icons.record_voice_over, 'CON-02'),
  tripAndMap('Trip and map', Icons.map, 'TRP-01'),
  interpreter('Interpreter', Icons.translate, 'INT-01'),
  walletAndScan('Wallet and scan', Icons.wallet, 'WAL-01'),
  helpAndReminders('Help and reminders', Icons.health_and_safety, 'SAF-01'),
  passAndOffers('Pass and offers', Icons.confirmation_number, 'REV-01'),
  settings('Settings', Icons.settings, 'ACC-02');

  const DeskScreen(this.title, this.icon, this.requirement);

  final String title;
  final IconData icon;

  /// The requirement that first lands on this screen.
  final String requirement;
}

class TravelBuddyApp extends StatelessWidget {
  const TravelBuddyApp({super.key});

  static const String appName = 'TravelBuddy';

  /// CON-01: the guide is disclosed as AI wherever it is introduced.
  static const String aiDisclosure =
      'Your guide is an AI companion, not a person.';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1E5AA8),
        useMaterial3: true,
      ),
      home: const ShellScreen(),
    );
  }
}

/// Placeholder shell listing the screens.  Replaced by real navigation in WP-06.
class ShellScreen extends StatelessWidget {
  const ShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(TravelBuddyApp.appName)),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              TravelBuddyApp.aiDisclosure,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
          ListTile(
            key: const Key('open-coverage'),
            leading: const Icon(Icons.public),
            title: const Text('Where TravelBuddy can help'),
            subtitle: const Text(
              'Every country and territory, with its coverage status (GLB-01)',
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const CoverageScreen()),
            ),
          ),
          for (final screen in DeskScreen.values)
            ListTile(
              leading: Icon(screen.icon),
              title: Text(screen.title),
              subtitle: Text('Not built yet (${screen.requirement})'),
              enabled: false,
            ),
        ],
      ),
    );
  }
}
