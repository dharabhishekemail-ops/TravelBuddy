import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../screens/companion_screen.dart';
import '../screens/help_screen.dart';
import '../screens/more_screen.dart';
import '../screens/trip_screen.dart';
import '../screens/wallet_screen.dart';

/// The five top-level destinations.  Help is always one tap away and works
/// without a pass or a connection (SAF-01).
enum HomeTab { companion, trip, wallet, help, more }

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.initialTab = HomeTab.companion});

  final HomeTab initialTab;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late HomeTab _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final titles = {
      HomeTab.companion: l.screenCompanion,
      HomeTab.trip: l.screenTripAndMap,
      HomeTab.wallet: l.screenWalletAndScan,
      HomeTab.help: l.screenHelpAndReminders,
      HomeTab.more: l.navMore,
    };
    return Scaffold(
      appBar: AppBar(title: Text(titles[_tab]!)),
      body: IndexedStack(
        index: _tab.index,
        children: const [
          CompanionScreen(),
          TripScreen(),
          WalletScreen(),
          HelpScreen(),
          MoreScreen(),
        ],
      ),
      // Labels are capped at 1.3x so five tabs still fit on a narrow phone at
      // large text sizes; the page content keeps the full scale (PRV-04).
      bottomNavigationBar: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: NavigationBar(
          selectedIndex: _tab.index,
          onDestinationSelected: (i) =>
              setState(() => _tab = HomeTab.values[i]),
          destinations: [
            NavigationDestination(
              key: const Key('tab-companion'),
              icon: const Icon(Icons.record_voice_over_outlined),
              selectedIcon: const Icon(Icons.record_voice_over),
              label: l.navCompanion,
            ),
            NavigationDestination(
              key: const Key('tab-trip'),
              icon: const Icon(Icons.map_outlined),
              selectedIcon: const Icon(Icons.map),
              label: l.navTrip,
            ),
            NavigationDestination(
              key: const Key('tab-wallet'),
              icon: const Icon(Icons.wallet_outlined),
              selectedIcon: const Icon(Icons.wallet),
              label: l.navWallet,
            ),
            NavigationDestination(
              key: const Key('tab-help'),
              icon: const Icon(Icons.health_and_safety_outlined),
              selectedIcon: const Icon(Icons.health_and_safety),
              label: l.navHelp,
            ),
            NavigationDestination(
              key: const Key('tab-more'),
              icon: const Icon(Icons.more_horiz),
              label: l.navMore,
            ),
          ],
        ),
      ),
    );
  }
}
