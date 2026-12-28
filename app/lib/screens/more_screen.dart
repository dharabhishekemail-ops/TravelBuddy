import 'package:material_ui/material_ui.dart';

import '../guide/guide_name.dart';
import '../guide/guide_profile.dart';
import '../guide/guide_profile_screen.dart';
import '../l10n/app_localizations.dart';
import '../registry/coverage_screen.dart';
import 'privacy_screen.dart';
import 'settings_screen.dart';

/// Lina and you, settings and coverage.  (Pass and offers return when the
/// trip pass is built: no placeholder pages, App Store guideline 2.1.)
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
        if (GuideProfileScope.maybeOf(context) != null)
          ListTile(
            key: const Key('more-lina'),
            leading: const Icon(Icons.face_retouching_natural_outlined),
            title: Text(l.linaAndYou(guideNameOf(context))),
            subtitle: Text(l.linaAndYouHint),
            onTap: () => open(const GuideProfileScreen()),
          ),
        ListTile(
          key: const Key('more-privacy'),
          leading: const Icon(Icons.privacy_tip_outlined),
          title: Text(l.privacyTitle),
          subtitle: Text(l.privacySubtitle),
          onTap: () => open(const PrivacyScreen()),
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
