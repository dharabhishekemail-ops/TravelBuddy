import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/tb_layout.dart';
import '../core/action_registry.dart';
import '../core/presenter.dart';
import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../l10n/app_localizations.dart';
import '../medication/medication_screens.dart';
import '../safety/checkin_screen.dart';
import '../safety/sos_screen.dart';
import 'family_screen.dart';
import 'lost_screen.dart';
import '../registry/dial.dart';
import '../registry/extra_numbers_view.dart';
import '../registry/coverage_screen.dart';
import '../safety/ride_book.dart';
import '../safety/ride_screens.dart';
import '../registry/registry.dart';
import '../theme/tb_theme.dart';
import '../trips/trip_book.dart';
import '../widgets/tb_rows.dart';
import '../location/here.dart';

/// Help (SAF-01, direction B): the emergency numbers of the active trip's
/// country come first, from the bundled registry, offline and without a pass;
/// any other country is one tap away.  Red is used here and nowhere else.
/// A call button opens the phone's dialer with the number filled in: the
/// traveler still presses call, the app never dials.
class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key, this.registryLoader, this.openDialer});

  /// Overridable for tests; defaults to the bundled registry.
  final Future<Registry> Function()? registryLoader;

  /// Opens the dialer; overridable for tests.
  final Future<bool> Function(Uri uri)? openDialer;

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  late final Future<Registry> _registry =
      (widget.registryLoader ?? Registry.load)();

  void _push(Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListView(
      padding: kPagePadding,
      children: [
        FutureBuilder<Registry>(
          future: _registry,
          builder: (context, snap) => _EmergencyCard(
            registry: snap.data,
            failed: snap.hasError,
            openDialer: widget.openDialer ?? launchUrl,
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            key: const Key('help-emergency-numbers'),
            style: TextButton.styleFrom(
              // The theme's primary: readable on light and dark.
              foregroundColor: Theme.of(context).colorScheme.primary,
              minimumSize: const Size(44, 48),
            ),
            icon: const Icon(Icons.public),
            label: Text(l.helpAllCountries),
            onPressed: () => _push(const CoverageScreen()),
          ),
        ),
        const SizedBox(height: TbSpace.section),
        TbRowGroup(
          children: [
            TbRow(
              key: const Key('help-here'),
              icon: Icons.my_location,
              title: l.hereTitle,
              subtitle: l.hereSubtitle,
              onTap: () => _push(const HereScreen()),
            ),
            TbRow(
              key: const Key('help-lost'),
              icon: Icons.credit_card_off_outlined,
              title: l.lostTitle,
              subtitle: l.lostSubtitle,
              onTap: () => _push(const LostScreen()),
            ),
            TbRow(
              key: const Key('help-checkin'),
              icon: Icons.timer_outlined,
              title: l.checkInTitle,
              subtitle: l.checkInSubtitle,
              onTap: () => _push(const CheckInScreen()),
            ),
            TbRow(
              key: const Key('help-sos'),
              icon: Icons.shield_outlined,
              title: l.sosSetupTitle,
              subtitle: l.sosHelpNote,
              onTap: () => _push(const SosSetupScreen()),
            ),
            TbRow(
              key: const Key('help-family'),
              icon: Icons.family_restroom_outlined,
              title: l.familyTitle,
              subtitle: l.familySubtitle,
              onTap: () => _push(const FamilyScreen()),
            ),
            TbRow(
              key: const Key('help-medication'),
              icon: Icons.medication_outlined,
              title: l.medTitle,
              subtitle: l.medSubtitle,
              onTap: () => _push(const MedicationListScreen()),
            ),
            if (RideScope.maybeOf(context) != null)
              TbRow(
                key: const Key('help-rides'),
                icon: Icons.local_taxi_outlined,
                title: l.rideTitle,
                subtitle: l.rideSubtitle,
                onTap: () => _push(const RideListScreen()),
              ),
            if (ChildCardScope.maybeOf(context) != null)
              TbRow(
                key: const Key('help-child-cards'),
                icon: Icons.child_care,
                title: l.childCardsTitle,
                subtitle: l.childCardsSubtitle,
                onTap: () => _push(const ChildCardListScreen()),
              ),
          ],
        ),
      ],
    );
  }
}

/// The active trip's emergency numbers, or why there are none: the title,
/// one red button per number (with its alternatives), and the country's
/// other numbers and the source one tap further.
class _EmergencyCard extends StatefulWidget {
  const _EmergencyCard({
    required this.registry,
    required this.failed,
    required this.openDialer,
  });

  final Registry? registry;
  final bool failed;
  final Future<bool> Function(Uri uri) openDialer;

  @override
  State<_EmergencyCard> createState() => _EmergencyCardState();
}

class _EmergencyCardState extends State<_EmergencyCard> {
  bool _details = false;

  /// The presenter request the details were last opened for.
  int _openedFor = -1;

  Registry? get registry => widget.registry;
  bool get failed => widget.failed;

  /// Opens the dialer.  A device that cannot (a tablet, a phone without a
  /// dialer) says so with the number, instead of a tap that does nothing.
  Future<void> _call(BuildContext context, String dial, String shown) =>
      dialNumber(context, dial, shown, widget.openDialer);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final destination = TripScope.of(context).active?.destination;
    final country = destination == null ? null : registry?.country(destination);
    final em = country?.emergency;
    // When Lina brings up Help, everything she may quote is on screen
    // (UX-01): the other numbers open with it.
    final presenter = PresenterScope.maybeOf(context);
    if (presenter != null &&
        presenter.shown?.screen == AppScreen.help &&
        presenter.sequence != _openedFor) {
      _openedFor = presenter.sequence;
      _details = true;
    }
    final muted = theme.colorScheme.onSurfaceVariant;
    final body = theme.textTheme.bodyMedium;
    final small = theme.textTheme.bodySmall?.copyWith(color: muted);

    final children = <Widget>[
      Semantics(
        header: true,
        child: Text(
          country == null
              ? l.emergencyTitle
              : l.helpEmergencyIn(
                  country.nameIn(Localizations.localeOf(context)),
                ),
          key: const Key('help-emergency-title'),
          style: theme.textTheme.headlineMedium,
        ),
      ),
      const SizedBox(height: 16),
    ];

    if (registry == null && !failed) {
      children.add(const Center(child: CircularProgressIndicator()));
    } else if (failed) {
      children.add(Text(l.coverageLoadError, style: body));
    } else if (country == null) {
      children.add(
        Text(l.helpNoTrip, key: const Key('help-no-trip'), style: body),
      );
    } else if (em == null || !em.isKnown) {
      children.add(
        Text(
          l.emergencyUnknown,
          key: const Key('emergency-unknown'),
          style: body,
        ),
      );
    } else {
      final labels = {
        'general': l.emergencyAllServices,
        'police': l.emergencyPolice,
        'ambulance': l.emergencyAmbulance,
        'fire': l.emergencyFire,
      };
      for (final line in emergencyLines(em)) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                EmergencyCallButton(
                  key: Key('help-call-${line.dial}'),
                  label: [for (final s in line.services) labels[s]!]
                      .join(kDotSeparator),
                  number: line.shown,
                  onPressed: () => _call(context, line.dial, line.shown),
                ),
                if (line.also.isNotEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 8, top: 6),
                    child: Text(
                      l.helpAlsoNumbers(line.also.join(' / ')),
                      key: Key('help-also-${line.dial}'),
                      style: theme.textTheme.bodyMedium?.copyWith(color: muted),
                    ),
                  ),
              ],
            ),
          ),
        );
      }
      children.add(
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 8, top: 2),
          child: Text(
            '${l.helpDialerNote} ${em.status == 'reviewed' ? l.emergencyReviewed : l.emergencyUnreviewed(em.retrieved ?? l.valueUnknown)}',
            key: const Key('emergency-status'),
            style: small,
          ),
        ),
      );
      // The country's other numbers (often long, from the source): one tap
      // away, never in the way of a call.
      if (em.notes != null) {
        children.add(
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('help-more-details'),
              onPressed: () => setState(() => _details = !_details),
              icon: Icon(_details ? Icons.expand_less : Icons.expand_more),
              label: Text(l.helpMoreDetails),
            ),
          ),
        );
      }
      if (_details && em.notes != null) {
        children.add(
          ExtraNumbersView(
            notes: em.notes!,
            onCall: (dial, shown) => _call(context, dial, shown),
          ),
        );
      }
    }

    return Column(
      key: const Key('help-emergency-card'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}

/// One emergency service: what it is, and its number large enough to read in
/// a hurry.  The whole button opens the dialer.
class EmergencyCallButton extends StatelessWidget {
  const EmergencyCallButton({
    super.key,
    required this.label,
    required this.number,
    required this.onPressed,
  });

  final String label;
  final String number;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Read out as "Police, 110": the button's own label and tap action.
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: TbColors.emergency,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(76),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      onPressed: onPressed,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.call, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: FitWordsText(
              label,
              style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            number,
            textDirection: TextDirection.ltr,
            style: weighted(
              theme.textTheme.headlineMedium?.copyWith(color: Colors.white),
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
