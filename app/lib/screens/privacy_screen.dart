/// Your data and privacy (WP-23; PRV-01, PRV-02): what is kept on this phone,
/// what leaves it and to whom (only when the traveler uses that feature), the
/// phone's permission settings, a copy of everything (export), and deleting
/// everything.  Every statement
/// here is checked against the code: no analytics or tracking library is in
/// the app, the video face publishes nothing from the phone.
library;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../core/data_export.dart';
import '../safety/checkin.dart';
import '../safety/sos.dart';
import '../guide/guide_name.dart';
import '../guide/guide_profile.dart';
import '../screens/settings_screen.dart' show SettingsScreen;
import '../kids/child_card_book.dart';
import '../kids/meeting_point_book.dart';
import '../l10n/app_localizations.dart';
import '../medication/medication_book.dart';
import '../safety/ride_book.dart';
import '../theme/tb_layout.dart';
import '../trips/shared_trip.dart';
import '../trips/trip_book.dart';
import '../wallet/wallet_book.dart';
import '../widgets/run_safely.dart';

/// Opens this app's page in the phone's settings; tests replace it.
Future<bool> Function() openPhoneSettings = () async {
  try {
    return await const MethodChannel('travelbuddy/settings')
            .invokeMethod<bool>('open') ??
        false;
  } on Object {
    return false;
  }
};

/// The share sheet for the export; tests replace it.
@visibleForTesting
ExportSharer exportSharer = shareExport;

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  /// Builds the file from every store the app holds and opens the share
  /// sheet; a failure is said on the page, never silently dropped.
  Future<void> _export(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final now = DateTime.now();
    final checkIn = await CheckInBook.shared();
    final sos = await SosBook.shared();
    final groups = await GroupBook.shared();
    if (!context.mounted) return;
    final export = buildExport(
      trips: TripScope.of(context),
      medication: MedicationScope.of(context),
      wallet: WalletScope.maybeOf(context),
      childCards: ChildCardScope.maybeOf(context),
      rides: RideScope.maybeOf(context),
      meetingPoints: MeetingPointScope.maybeOf(context),
      guide: GuideProfileScope.maybeOf(context),
      checkIn: checkIn,
      sos: sos,
      groups: groups,
      now: now,
      appVersion: SettingsScreen.appVersion,
    );
    try {
      final file = await writeExport(export, now);
      await exportSharer(file, export.photos, l.privacyExportSubject);
    } on Object {
      messenger.showSnackBar(
        SnackBar(
          key: const Key('privacy-export-failed'),
          content: Text(l.privacyExportFailed),
        ),
      );
    }
  }

  Future<void> _deleteAll(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final actions = ActionScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final running = (await CheckInBook.shared()).active;
    if (!context.mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(
          running == null
              ? l.privacyDeleteConfirm
              : '${l.privacyDeleteConfirm}\n\n'
                    '${l.checkInDeleteNote(running.contact.name)}',
          key: const Key('privacy-delete-text'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.actionCancel),
          ),
          FilledButton(
            key: const Key('privacy-confirm-delete'),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.privacyDelete),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await runSafely(context, () async {
      final done = await actions.perform('privacy.deleteAll', const {});
      messenger.showSnackBar(SnackBar(content: Text(l.privacyDeleted)));
      return done;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final name = guideNameOf(context);
    final trips = TripScope.of(context).trips.length;
    final wallet = WalletScope.maybeOf(context)?.items.length;
    final cards = ChildCardScope.maybeOf(context)?.cards.length;
    final rides = RideScope.maybeOf(context)?.rides.length;
    final meeting = MeetingPointScope.maybeOf(context)?.records.length;
    final medicines = MedicationScope.of(context).plans.length;
    final memories = GuideProfileScope.maybeOf(context)?.memories.length;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: TbSpace.section, bottom: 8),
      child: Text(text, style: theme.textTheme.titleMedium),
    );
    Widget count(String key, IconData icon, String label, int? n) => ListTile(
      key: Key('privacy-count-$key'),
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: FitWordsText(label),
      trailing: Text('${n ?? 0}', style: theme.textTheme.titleMedium),
    );
    Widget sent(String key, IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: TbSpace.gap),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: TbSpace.gap),
          Expanded(child: Text(text, key: Key('privacy-sent-$key'))),
        ],
      ),
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.privacyTitle)),
      body: PageColumn(
        child: ListView(
          padding: kPagePadding,
          children: [
            Text(
              l.privacyNoTracking,
              key: const Key('privacy-no-tracking'),
              style: theme.textTheme.titleSmall,
            ),
            heading(l.privacyOnPhone),
            count('trips', Icons.luggage_outlined, l.navTrips, trips),
            count(
              'wallet',
              Icons.account_balance_wallet_outlined,
              l.navWallet,
              wallet,
            ),
            count('cards', Icons.child_care, l.childCardsTitle, cards),
            count('rides', Icons.local_taxi_outlined, l.rideTitle, rides),
            count('meeting', Icons.place_outlined, l.meetTitle, meeting),
            count(
              'medicines',
              Icons.medication_outlined,
              l.medTitle,
              medicines,
            ),
            count(
              'memories',
              Icons.psychology_alt_outlined,
              l.privacyMemories(name),
              memories,
            ),
            heading(l.privacyLeaves),
            sent('lina', Icons.record_voice_over_outlined, l.privacyLina(name)),
            sent(
              'face',
              Icons.face_retouching_natural_outlined,
              l.privacyFace(name),
            ),
            sent('location', Icons.my_location, l.privacyLocation(name)),
            sent('camera', Icons.photo_camera_outlined, l.privacyCamera(name)),
            sent('maps', Icons.map_outlined, l.privacyMaps(name)),
            sent('server', Icons.dns_outlined, l.privacyServer),
            sent('booking', Icons.open_in_new, l.privacyBooking),
            sent('checkin', Icons.timer_outlined, l.privacyCheckIn),
            sent('sos', Icons.shield_outlined, l.privacySos),
            sent('groups', Icons.group_outlined, l.privacySharedTrips),
            sent('group-where', Icons.share_location, l.privacyGroupLocation),
            sent('group-vote', Icons.how_to_vote_outlined, l.privacyGroupVote),
            heading(l.privacyPermissions),
            Text(l.privacyPermissionsText, style: muted),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                key: const Key('privacy-open-settings'),
                icon: const Icon(Icons.settings_outlined),
                label: Text(l.privacyOpenSettings),
                onPressed: () => openPhoneSettings(),
              ),
            ),
            heading(l.privacyExport),
            Text(
              l.privacyExportText(name),
              key: const Key('privacy-export-text'),
              style: muted,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                key: const Key('privacy-export'),
                icon: const Icon(Icons.ios_share),
                label: Text(l.privacyExport),
                onPressed: () => _export(context),
              ),
            ),
            heading(l.privacyDelete),
            Text(l.privacyDeleteText, style: muted),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                key: const Key('privacy-delete'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: theme.colorScheme.error,
                  side: BorderSide(color: theme.colorScheme.error),
                ),
                icon: const Icon(Icons.delete_forever_outlined),
                label: Text(l.privacyDelete),
                onPressed: () => _deleteAll(context),
              ),
            ),
            const SizedBox(height: TbSpace.section),
          ],
        ),
      ),
    );
  }
}
