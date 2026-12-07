import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../widgets/purpose_page.dart';

/// Tickets, passes and the camera (WAL, ART).  Arrives in WP-17 and WP-18.
class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PurposePage(
      icon: Icons.wallet,
      purpose: l.purposeWallet,
      requirements: 'WAL-01..07, ART-01..06',
    );
  }
}
