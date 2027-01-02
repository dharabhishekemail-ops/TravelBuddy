import 'package:material_ui/material_ui.dart';

import '../guide/guide_name.dart';
import '../l10n/app_localizations.dart';
import '../location/directions.dart';
import '../theme/tb_layout.dart';
import '../widgets/tb_notice.dart';
import '../widgets/tb_rows.dart';

/// One family need (KID-03): its id, what the maps app is asked to find (a
/// category every maps app knows, in English, as for the police station),
/// and its icon.
typedef FamilyNeed = (String id, String query, IconData icon);

const List<FamilyNeed> familyNeeds = [
  ('toilets', 'public toilet', Icons.wc_outlined),
  ('changing', 'baby changing room', Icons.baby_changing_station_outlined),
  ('nursing', 'nursing room', Icons.child_care_outlined),
  ('pharmacy', 'pharmacy', Icons.local_pharmacy_outlined),
  ('playground', 'playground', Icons.park_outlined),
  ('food', 'family friendly restaurant', Icons.restaurant_outlined),
];

/// The label of [id] in the app's language.
String familyNeedLabel(AppLocalizations l, String id) => switch (id) {
  'toilets' => l.familyToilets,
  'changing' => l.familyChanging,
  'nursing' => l.familyNursing,
  'pharmacy' => l.familyPharmacy,
  'playground' => l.familyPlayground,
  _ => l.familyFood,
};

/// Family needs nearby (KID-03): each row opens the phone's maps app at
/// that category near the traveller, where opening hours, access and
/// reviews are shown with the maps app as their source.  TravelBuddy names
/// no place from memory.  Below: what to expect with a stroller, and how
/// child fares are labelled.
class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = guideNameOf(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.familyTitle)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(l.familyIntro, key: const Key('family-intro'), style: muted),
            const SizedBox(height: TbSpace.gap),
            TbRowGroup(
              children: [
                for (final (id, query, icon) in familyNeeds)
                  TbRow(
                    key: Key('family-$id'),
                    icon: icon,
                    title: familyNeedLabel(l, id),
                    subtitle: l.familyOpensMaps,
                    onTap: () => openNearby(query, theme.platform),
                  ),
              ],
            ),
            const SizedBox(height: TbSpace.section),
            TbNotice(
              key: const Key('family-stroller'),
              tone: TbNoticeTone.info,
              icon: Icons.stairs_outlined,
              message: l.familyStroller(name),
            ),
            const SizedBox(height: TbSpace.gap),
            TbNotice(
              key: const Key('family-fares'),
              tone: TbNoticeTone.info,
              icon: Icons.confirmation_number_outlined,
              message: l.familyFares(name),
            ),
            const SizedBox(height: TbSpace.section),
          ],
        ),
      ),
    );
  }
}
