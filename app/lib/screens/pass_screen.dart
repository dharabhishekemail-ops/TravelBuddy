import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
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
      body: PageColumn(
        child: PurposePage(
          icon: Icons.confirmation_number,
          purpose: l.purposePass,
        ),
      ),
    );
  }
}
