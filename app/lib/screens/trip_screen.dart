import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import '../widgets/run_safely.dart';
import '../trips/models.dart';
import '../trips/traveler_names.dart';
import '../trips/trip_book.dart';
import '../trips/trip_editor.dart';
import '../core/action_registry.dart';
import '../core/presenter.dart';

/// The traveler's trips (ACC-01, ACC-04, ACC-05).  Routes and the next step
/// arrive in WP-15.
class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  static void openEditor(BuildContext context, {String? tripId}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => TripEditorScreen(tripId: tripId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = TripScope.of(context);
    final theme = Theme.of(context);
    final active = book.active;
    final others = book.trips.where((t) => t.id != active?.id).toList();

    if (book.trips.isEmpty) {
      return ListView(
        padding: kPagePadding,
        children: [
          if (book.recoveredFromCorruption || book.hasSetAside)
            const _RecoveredBanner(),
          Icon(Icons.luggage, size: 56, color: theme.colorScheme.primary),
          const SizedBox(height: 12),
          Text(l.tripEmptyTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l.tripEmptyBody, key: const Key('trip-empty')),
          const SizedBox(height: 16),
          FilledButton.icon(
            key: const Key('trip-new'),
            icon: const Icon(Icons.add),
            label: Text(l.tripNew),
            onPressed: () => openEditor(context),
          ),
        ],
      );
    }

    // Every card is built, not only those on screen: a trip the presenter
    // names is marked and scrolled to wherever it is in the list (UX-01).
    // A traveler keeps a handful of trips, so building them all is cheap.
    return SingleChildScrollView(
      padding: kPagePadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (book.recoveredFromCorruption || book.hasSetAside)
            const _RecoveredBanner(),
          if (active != null) _TripCard(trip: active, isActive: true),
          if (others.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(0, TbSpace.section, 0, 8),
              child: Text(
                l.tripOtherTrips,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            for (final t in others) _TripCard(trip: t, isActive: false),
          ],
          const SizedBox(height: TbSpace.section),
          OutlinedButton.icon(
            key: const Key('trip-new'),
            icon: const Icon(Icons.add),
            label: Text(l.tripNew),
            onPressed: () => openEditor(context),
          ),
        ],
      ),
    );
  }
}

class _RecoveredBanner extends StatelessWidget {
  const _RecoveredBanner();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final book = TripScope.of(context);
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.tripDataRecovered, key: const Key('trip-recovered')),
            if (book.hasSetAside)
              TextButton(
                key: const Key('trip-discard-set-aside'),
                onPressed: () => runSafely(
                  context,
                  () =>
                      ActionScope.of(context)
                          .perform('trip.discardSetAside', const {}),
                ),
                child: Text(l.setAsideDelete),
              ),
          ],
        ),
      ),
    );
  }
}

class _TripCard extends StatefulWidget {
  const _TripCard({required this.trip, required this.isActive});
  final Trip trip;
  final bool isActive;

  @override
  State<_TripCard> createState() => _TripCardState();
}

class _TripCardState extends State<_TripCard> {
  /// The presenter request this card last scrolled into view for.
  int _scrolledFor = -1;

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final isActive = widget.isActive;
    // Marked when an action's result names this trip (UX-01, HUM-03): the
    // screen shows what Lina talks about.
    final presenter = PresenterScope.maybeOf(context);
    final marked = presenter?.marks(AppScreen.trip, trip.id) ?? false;
    if (marked && _scrolledFor != presenter!.sequence) {
      _scrolledFor = presenter.sequence;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Scrollable.ensureVisible(
            context,
            alignment: 0.1,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 300),
          );
        }
      });
    }
    final l = AppLocalizations.of(context);
    final book = TripScope.of(context);
    final ml = MaterialLocalizations.of(context);
    final theme = Theme.of(context);
    final dates = trip.hasDates
        ? l.tripDatesRange(
            ml.formatMediumDate(trip.start!.toUtcDateTime()),
            ml.formatMediumDate(trip.end!.toUtcDateTime()),
          )
        : l.tripDatesNotSet;
    final people = trip.travelerIds
        .map(book.traveler)
        .whereType<Traveler>()
        .map((t) => travelerName(l, t))
        .join(', ');
    final overlaps = book.overlapping(trip);
    return Card(
      key: Key('trip-card-${trip.id}'),
      color: isActive ? theme.colorScheme.primaryContainer : null,
      shape: marked
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: theme.colorScheme.primary, width: 2),
            )
          : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          TbSpace.card,
          TbSpace.card,
          TbSpace.card,
          4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // A small label, the trip's name as the heading, the details
            // quieter: one clear hierarchy.
            if (isActive)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  l.tripActive,
                  key: const Key('trip-active-label'),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            Text(
              trip.title,
              style: theme.textTheme.titleLarge,
              textScaler: headingScaler(context),
            ),
            const SizedBox(height: 4),
            Text(
              dates,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (people.isNotEmpty)
              Text(
                people,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            if (overlaps.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l.tripOverlapWarning(overlaps.first.title),
                  key: Key('trip-overlap-${trip.id}'),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 16,
              children: [
                TextButton.icon(
                  key: Key('trip-edit-${trip.id}'),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l.tripEdit),
                  onPressed: () =>
                      TripScreen.openEditor(context, tripId: trip.id),
                ),
                if (!isActive)
                  TextButton.icon(
                    key: Key('trip-activate-${trip.id}'),
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    icon: const Icon(Icons.check_circle_outline),
                    label: Text(l.tripMakeActive),
                    onPressed: () => runSafely(
                      context,
                      () =>
                          ActionScope.of(context)
                              .perform('trip.setActive', {'tripId': trip.id}),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
