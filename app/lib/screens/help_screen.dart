import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../l10n/app_localizations.dart';
import '../medication/medication_screens.dart';
import '../registry/coverage_screen.dart';
import '../registry/registry.dart';
import '../theme/tb_theme.dart';
import '../trips/trip_book.dart';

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
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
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
              foregroundColor: TbColors.link,
              minimumSize: const Size(44, 48),
            ),
            icon: const Icon(Icons.public),
            label: Text(l.helpAllCountries),
            onPressed: () => _push(const CoverageScreen()),
          ),
        ),
        const SizedBox(height: 16),
        _Tile(
          key: const Key('help-medication'),
          icon: Icons.medication_outlined,
          title: l.medTitle,
          subtitle: l.medSubtitle,
          onTap: () => _push(const MedicationListScreen()),
        ),
        if (ChildCardScope.maybeOf(context) != null) ...[
          const SizedBox(height: 10),
          _Tile(
            key: const Key('help-child-cards'),
            icon: Icons.child_care,
            title: l.childCardsTitle,
            subtitle: l.childCardsSubtitle,
            onTap: () => _push(const ChildCardListScreen()),
          ),
        ],
      ],
    );
  }
}

/// The red card: the active trip's emergency numbers, or why there are none.
class _EmergencyCard extends StatelessWidget {
  const _EmergencyCard({
    required this.registry,
    required this.failed,
    required this.openDialer,
  });

  final Registry? registry;
  final bool failed;
  final Future<bool> Function(Uri uri) openDialer;

  /// Opens the dialer.  A device that cannot (a tablet, a phone without a
  /// dialer) says so with the number, instead of a tap that does nothing.
  Future<void> _call(BuildContext context, String dial, String shown) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final cannot = AppLocalizations.of(context).helpCannotCall(shown);
    bool opened;
    try {
      opened = await openDialer(Uri(scheme: 'tel', path: dial));
    } catch (_) {
      opened = false;
    }
    if (!opened) {
      messenger?.showSnackBar(
        SnackBar(content: Text(cannot), duration: const Duration(seconds: 10)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final destination = TripScope.of(context).active?.destination;
    final country = destination == null ? null : registry?.country(destination);
    final em = country?.emergency;
    final body = theme.textTheme.bodyMedium?.copyWith(
      color: TbColors.emergencyText,
    );

    final children = <Widget>[
      Row(
        children: [
          const Icon(Icons.sos, color: TbColors.emergencyText),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              country == null
                  ? l.emergencyTitle
                  : l.helpEmergencyIn(country.name),
              key: const Key('help-emergency-title'),
              style: weighted(
                theme.textTheme.titleLarge?.copyWith(
                  color: TbColors.emergencyText,
                ),
                FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
    ];

    if (registry == null && !failed) {
      children.add(
        const Center(
          child: CircularProgressIndicator(color: TbColors.emergencyText),
        ),
      );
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
      // One button per number.  Services that share a number share the
      // button, so none is hidden ("Ambulance · Fire 119"); "All services"
      // stands alone, as it already covers the others.
      final buttons =
          <String, ({String first, List<String> labels, Set<String> also})>{};
      for (final (label, number) in [
        (l.emergencyAllServices, em.general),
        (l.emergencyPolice, em.police),
        (l.emergencyAmbulance, em.ambulance),
        (l.emergencyFire, em.fire),
      ]) {
        if (number == null) continue;
        final (:first, :dial) = emergencyDial(number);
        if (dial.isEmpty) continue;
        // Alternatives in the same cell ("112/911") stay visible.
        final also = {
          for (final n in number.split('/').skip(1))
            if (n.trim().isNotEmpty) n.trim(),
        };
        final known = buttons[dial];
        if (known == null) {
          buttons[dial] = (first: first, labels: [label], also: also);
        } else {
          if (known.labels.first != l.emergencyAllServices) {
            known.labels.add(label);
          }
          known.also.addAll(also);
        }
      }
      for (final MapEntry(key: dial, value: b) in buttons.entries) {
        final also = b.also.difference({b.first});
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _CallButton(
                  key: Key('help-call-$dial'),
                  label: b.labels.join(' · '),
                  number: b.first,
                  onPressed: () => _call(context, dial, b.first),
                ),
                if (also.isNotEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 4, top: 4),
                    child: Text(
                      l.helpAlsoNumbers(also.join(' / ')),
                      key: Key('help-also-$dial'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: TbColors.emergencyText,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }
      if (em.notes != null) {
        children.add(
          Text(
            em.notes!,
            key: const Key('help-emergency-notes'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: TbColors.emergencyText,
            ),
          ),
        );
      }
      children.add(
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            em.status == 'reviewed'
                ? l.emergencyReviewed
                : l.emergencyUnreviewed(em.retrieved ?? l.valueUnknown),
            key: const Key('emergency-status'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: TbColors.emergencyText,
            ),
          ),
        ),
      );
      children.add(
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            l.helpDialerNote,
            style: theme.textTheme.bodySmall?.copyWith(
              color: TbColors.emergencyText,
            ),
          ),
        ),
      );
    }

    return Container(
      key: const Key('help-emergency-card'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TbColors.emergencyTint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: TbColors.emergency.withValues(alpha: 0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

/// One emergency service: what it is, and its number large enough to read in
/// a hurry.  The whole button opens the dialer.
class _CallButton extends StatelessWidget {
  const _CallButton({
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
        minimumSize: const Size.fromHeight(56),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onPressed,
      child: Row(
        children: [
          const Icon(Icons.call),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.titleMedium?.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            number,
            textDirection: TextDirection.ltr,
            style: weighted(
              theme.textTheme.headlineSmall?.copyWith(color: Colors.white),
              FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// A raised tile in direction B: icon, title, one line of what it is for.
class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: TbColors.raised,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: TbColors.text),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: TbColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: TbColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: TbColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
