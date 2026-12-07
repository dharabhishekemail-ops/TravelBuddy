import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../widgets/purpose_page.dart';

/// Itinerary, routes and the next step (TRP, UX-01).  Trips arrive in WP-10,
/// routing in WP-15.
class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PurposePage(
      icon: Icons.map,
      purpose: l.purposeTrip,
      requirements: 'ACC-01, ACC-05, TRP-01..07',
    );
  }
}
