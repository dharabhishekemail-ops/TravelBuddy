import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../registry/coverage_screen.dart';
import 'pass_screen.dart';
import 'settings_screen.dart';

/// Pass and offers, settings and coverage.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    void open(Widget page) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => page));
    return ListView(
      children: [
        ListTile(
          key: const Key('more-pass'),
          leading: const Icon(Icons.confirmation_number_outlined),
          title: Text(l.screenPassAndOffers),
          subtitle: Text(l.purposePass),
          onTap: () => open(const PassScreen()),
        ),
        ListTile(
          key: const Key('more-coverage'),
          leading: const Icon(Icons.public),
          title: Text(l.coverageTitle),
          subtitle: Text(l.coverageSubtitle),
          onTap: () => open(const CoverageScreen()),
        ),
        ListTile(
          key: const Key('more-settings'),
          leading: const Icon(Icons.settings_outlined),
          title: Text(l.screenSettings),
          onTap: () => open(const SettingsScreen()),
        ),
      ],
    );
  }
}
