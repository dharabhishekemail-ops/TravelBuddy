import 'package:material_ui/material_ui.dart';

import '../guide/guide_name.dart';
import '../guide/guide_profile.dart';
import '../guide/guide_profile_screen.dart';
import '../l10n/app_localizations.dart';
import '../registry/coverage_screen.dart';
import 'privacy_screen.dart';
import 'settings_screen.dart';
import '../theme/tb_layout.dart';
import '../widgets/tb_rows.dart';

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
      padding: kPagePadding,
      children: [
        TbRowGroup(
          children: [
            if (GuideProfileScope.maybeOf(context) != null)
              TbRow(
                key: const Key('more-lina'),
                icon: Icons.face_retouching_natural_outlined,
                title: l.linaAndYou(guideNameOf(context)),
                subtitle: l.linaAndYouHint,
                onTap: () => open(const GuideProfileScreen()),
              ),
            TbRow(
              key: const Key('more-privacy'),
              icon: Icons.privacy_tip_outlined,
              title: l.privacyTitle,
              subtitle: l.privacySubtitle,
              onTap: () => open(const PrivacyScreen()),
            ),
            TbRow(
              key: const Key('more-coverage'),
              icon: Icons.public,
              title: l.coverageTitle,
              subtitle: l.coverageSubtitle,
              onTap: () => open(const CoverageScreen()),
            ),
          ],
        ),
        const SizedBox(height: TbSpace.gap),
        TbRowGroup(
          children: [
            TbRow(
              key: const Key('more-settings'),
              icon: Icons.settings_outlined,
              title: l.screenSettings,
              onTap: () => open(const SettingsScreen()),
            ),
          ],
        ),
      ],
    );
  }
}
