import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import '../widgets/purpose_page.dart';

/// Two-way interpretation (INT-01..05).  Arrives in WP-13.
class InterpreterScreen extends StatelessWidget {
  const InterpreterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.screenInterpreter)),
      body: PageColumn(
        child: PurposePage(
          icon: Icons.translate,
          purpose: l.purposeInterpreter,
        ),
      ),
    );
  }
}
