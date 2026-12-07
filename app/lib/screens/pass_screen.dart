import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../widgets/purpose_page.dart';

/// Trip pass, usage and offers (REV, ADV).  Arrives in WP-24 and WP-25.
class PassScreen extends StatelessWidget {
  const PassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.screenPassAndOffers)),
      body: PurposePage(
        icon: Icons.confirmation_number,
        purpose: l.purposePass,
        requirements: 'REV-01..05, ADV-01..07',
      ),
    );
  }
}
