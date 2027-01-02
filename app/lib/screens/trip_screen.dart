import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../travel/flight_screens.dart'
    show FlightSearchScreen, StaySearchScreen;
import '../travel/flights.dart' show flightSupply;
import '../travel/stays.dart' show staySupply;
import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import '../widgets/run_safely.dart';
import '../registry/registry.dart';
import '../trips/arrival_screen.dart';
import '../trips/booking_links.dart';
import '../trips/budget_screen.dart';
import '../trips/expenses_screen.dart';
import '../trips/models.dart';
import '../trips/traveler_names.dart';
import '../trips/shared_trip.dart';
import '../trips/shared_trip_screen.dart';
import '../trips/trip_book.dart';
import '../trips/trip_editor.dart';
import '../core/action_registry.dart';
import '../core/presenter.dart';
import '../widgets/tb_rows.dart';
import '../trips/plan_screen.dart';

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
          const SizedBox(height: TbSpace.gap),
          const _JoinButton(),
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
          const SizedBox(height: 4),
          const _JoinButton(),
        ],
      ),
    );
  }
}

/// GRP-01: who the trip is shared with, or the way to share it; a choice
/// waiting between two phones' edits is shown here too.
class _ShareRow extends StatelessWidget {
  const _ShareRow({required this.tripId, required this.onTap});
  final String tripId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return FutureBuilder<GroupBook>(
      future: GroupBook.shared(),
      builder: (context, snap) {
        final groups = snap.data;
        Widget row(GroupLink? link) {
          final summary = sharedSummary(l, link);
          final waiting = link != null && link.conflicts.isNotEmpty;
          final others = [
            for (final m in link?.members ?? const <GroupMember>[])
              if (m.id != link!.memberId) m.name,
          ];
          return TbRow(
            key: Key('trip-share-$tripId'),
            icon: summary == null ? Icons.group_add_outlined : Icons.group,
            iconColor: waiting ? scheme.tertiary : null,
            title: summary ?? l.tripShareRow,
            // A choice waiting still says with whom the trip is shared.
            subtitle: summary == null
                ? l.tripShareRowNote
                : waiting && others.isNotEmpty
                ? l.tripSharedWith(others.join(', '))
                : null,
            onTap: onTap,
          );
        }

        if (groups == null) return row(null);
        return ListenableBuilder(
          listenable: groups,
          builder: (context, _) => row(groups.link(tripId)),
        );
      },
    );
  }
}

/// GRP-01: join a trip a companion shared.
class _JoinButton extends StatelessWidget {
  const _JoinButton();

  @override
  Widget build(BuildContext context) => TextButton.icon(
    key: const Key('trip-join'),
    style: TextButton.styleFrom(minimumSize: const Size.fromHeight(48)),
    icon: const Icon(Icons.group_add_outlined),
    label: Text(AppLocalizations.of(context).tripJoin),
    onPressed: () => Navigator.of(
      context,
    ).push(MaterialPageRoute<String>(builder: (_) => const JoinTripScreen())),
  );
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

/// Opens a provider's site outside the app; tests replace it.
Future<bool> Function(Uri uri) openBookingLink = (uri) =>
    launchUrl(uri, mode: LaunchMode.externalApplication);

/// Opens [kind]'s provider with [trip] filled in, on the traveler's tap.
Future<void> openBooking(
  BuildContext context,
  Trip trip,
  BookingKind kind,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final failed = AppLocalizations.of(context).tripHandoffFailed;
  final language = Localizations.localeOf(context).toLanguageTag();
  final party = tripParty(trip, TripScope.of(context).traveler);
  var opened = false;
  try {
    String? country;
    String? currency = trip.budget?.currency ?? trip.costs?.currency;
    try {
      final registry = await Registry.load();
      country = registry.country(trip.destination)?.name;
      currency ??= homeCurrency(
        WidgetsBinding.instance.platformDispatcher.locale.toLanguageTag(),
        registry,
      );
    } on Object {
      // Without the registry the country code is searched for.
    }
    final links = bookingLinks(
      trip,
      where: bookingPlace(trip, country),
      travelers: party.adults,
      childAges: party.childAges,
      language: language,
      currency: currency,
    );
    opened = await openBookingLink(
      kind == BookingKind.flights ? links.flights : links.stays,
    );
  } on Object {
    opened = false;
  }
  if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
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
    final party = tripParty(trip, book.traveler);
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
    void push(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));
    Widget divider() => Divider(
      height: 1,
      indent: TbSpace.card,
      endIndent: TbSpace.card,
      color: theme.colorScheme.outlineVariant,
    );
    return Card(
      key: Key('trip-card-${trip.id}'),
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: TbSpace.gap),
      shape: marked
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: BorderSide(color: theme.colorScheme.primary, width: 2),
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // A small label, the trip's name as the heading, the details
          // quieter: one clear hierarchy (direction B).
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isActive)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      l.tripActive,
                      key: const Key('trip-active-label'),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                Text(
                  trip.title,
                  style: isActive
                      ? theme.textTheme.headlineMedium
                      : theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                Text(
                  people.isEmpty ? dates : '$dates · $people',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (overlaps.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      l.tripOverlapWarning(overlaps.first.title),
                      key: Key('trip-overlap-${trip.id}'),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Hand-off (WP-39 phase 1): the provider's own site, on a tap.
          divider(),
          TbRow(
            key: Key('trip-flights-${trip.id}'),
            icon: Icons.flight_outlined,
            title: l.tripFindFlights,
            // Where it goes, when the other row books in the app.
            subtitle: flightSupply == null && staySupply != null
                ? l.flightsOpenGoogle
                : null,
            // In the app when the server has a travel provider (WP-39);
            // otherwise Google Flights with the trip filled in.
            onTap: () => flightSupply == null
                ? openBooking(context, trip, BookingKind.flights)
                : push(
                    FlightSearchScreen(
                      date: _dateOf(trip.start),
                      returnDate: _dateOf(trip.end),
                      adults: party.adults,
                      childAges: party.childAges,
                    ),
                  ),
          ),
          divider(),
          TbRow(
            key: Key('trip-stays-${trip.id}'),
            icon: Icons.hotel_outlined,
            title: l.tripFindStays,
            subtitle: staySupply == null && flightSupply != null
                ? l.staysOpenBookingCom
                : null,
            // In the app when the server has hotels on (WP-39); otherwise
            // Booking.com with the trip filled in.
            onTap: () => staySupply == null
                ? openBooking(context, trip, BookingKind.stays)
                : push(
                    StaySearchScreen(
                      placeQuery: trip.place,
                      checkIn: _dateOf(trip.start),
                      checkOut: _dateOf(trip.end),
                      adults: party.adults,
                      childAges: party.childAges,
                    ),
                  ),
          ),
          divider(),
          TbRow(
            key: Key('trip-costs-${trip.id}'),
            icon: Icons.receipt_long_outlined,
            title: costSummary(context, trip) ?? l.costOpen,
            onTap: () => push(ExpensesScreen(tripId: trip.id)),
          ),
          divider(),
          if (trip.plan case final plan?) ...[
            TbRow(
              key: Key('trip-plan-${trip.id}'),
              icon: Icons.map_outlined,
              title: l.tripPlan,
              subtitle: plan.days.isEmpty
                  ? plan.summary
                  : l.tripPlanDays(plan.days.length),
              onTap: () => push(TripPlanScreen(tripId: trip.id)),
            ),
            divider(),
          ],
          TbRow(
            key: Key('trip-budget-${trip.id}'),
            icon: Icons.savings_outlined,
            title: budgetSummary(context, trip) ?? l.budgetOpen,
            onTap: () => push(BudgetScreen(tripId: trip.id)),
          ),
          divider(),
          _ShareRow(
            tripId: trip.id,
            onTap: () => push(SharedTripScreen(tripId: trip.id)),
          ),
          divider(),
          // SOL-02: what to know on landing, all on the phone.
          TbRow(
            key: Key('trip-arrival-${trip.id}'),
            icon: Icons.flight_land_outlined,
            title: l.arrivalTitle,
            subtitle: l.arrivalRowNote,
            onTap: () => push(ArrivalScreen(tripId: trip.id)),
          ),
          divider(),
          // Only true while both rows hand off; the pages in the app say
          // who is paid themselves.
          if (flightSupply == null && staySupply == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 4),
              child: Text(
                l.tripHandoffNote,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
            child: Wrap(
              spacing: 8,
              children: [
                TextButton.icon(
                  key: Key('trip-edit-${trip.id}'),
                  icon: const Icon(Icons.edit_outlined),
                  label: Text(l.tripEdit),
                  onPressed: () =>
                      TripScreen.openEditor(context, tripId: trip.id),
                ),
                if (!isActive)
                  TextButton.icon(
                    key: Key('trip-activate-${trip.id}'),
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
          ),
        ],
      ),
    );
  }
}

DateTime? _dateOf(CalendarDate? d) =>
    d == null ? null : DateTime(d.year, d.month, d.day);
