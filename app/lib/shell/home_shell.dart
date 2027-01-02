import 'dart:async';

import '../safety/checkin_screen.dart';
import '../screens/family_screen.dart';
import '../screens/lost_screen.dart';

import 'package:material_ui/material_ui.dart';

import '../travel/flight_screens.dart';
import '../theme/tb_fit.dart';
import '../theme/tb_layout.dart';
import '../core/action_registry.dart';
import '../core/presenter.dart';
import '../guide/guide_profile.dart';
import '../guide/guide_profile_screen.dart';
import '../guide/guide_screen.dart';
import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../medication/medication_book.dart';
import '../medication/medication_screens.dart';
import '../registry/coverage_screen.dart';
import '../screens/settings_screen.dart';
import '../trips/arrival_screen.dart';
import '../trips/group_vote_screen.dart';
import '../trips/group_where_screen.dart';
import '../trips/shared_trip_screen.dart';
import '../trips/trip_book.dart';
import '../trips/trip_editor.dart';
import '../guide/conversation_screen.dart';
import '../guide/lina_call.dart';
import '../l10n/app_localizations.dart';
import '../guide/guide_name.dart';
import '../screens/companion_screen.dart';
import '../screens/help_screen.dart';
import '../screens/more_screen.dart';
import '../screens/trip_screen.dart';
import '../safety/ride_screens.dart';
import '../trips/expenses_screen.dart';
import '../theme/tb_theme.dart';
import '../wallet/wallet_screens.dart';
import '../trips/plan_screen.dart';
import '../location/directions.dart';
import '../location/place_card.dart';
import '../wallet/incoming_tickets.dart';
import '../safety/sos_screen.dart';
import '../safety/sos_shortcut.dart';
import '../location/here.dart';

/// The top-level destinations (direction B, DESIGN.md): Today, Trips, the
/// guide in the middle, Wallet and Help; More sits behind the gear at the top.
/// Help is always one tap away and works without a pass or a connection
/// (SAF-01).
enum HomeTab { companion, trip, wallet, help, more }

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.initialTab = HomeTab.companion});

  final HomeTab initialTab;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late HomeTab _tab = widget.initialTab;
  Presenter? _presenter;

  void _go(HomeTab tab) => setState(() => _tab = tab);

  StreamSubscription<void>? _arrivals;
  bool _adding = false;

  @override
  void initState() {
    super.initState();
    // Tickets opened or shared into the app: waiting ones at start, new
    // ones as they arrive.
    _arrivals = incomingTickets?.arrived.listen((_) => _addIncoming());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _resumeDraft();
      _addIncoming();
    });
  }

  /// WSF-01: the discreet SOS, from the icon's shortcut or a long press on
  /// Help.  One page at a time.
  bool _sosOpen = false;
  Future<void> _openSos() async {
    if (_sosOpen || !mounted) return;
    _sosOpen = true;
    try {
      await Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const SosScreen()));
    } finally {
      _sosOpen = false;
    }
  }

  String? _shortcutTitle;

  /// A new trip half typed when the phone closed the app (ACC-04): its
  /// editor opens again with what was entered, and can start over.
  void _resumeDraft() {
    if (!mounted) return;
    final book = TripScope.maybeOf(context);
    if (book?.draft == null) return;
    unawaited(
      Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => const TripEditorScreen())),
    );
  }

  /// Opens the Wallet's add screen for each ticket handed over, in turn.
  Future<void> _addIncoming() async {
    final source = incomingTickets;
    if (source == null || _adding || !mounted) return;
    _adding = true;
    try {
      for (
        var paths = await source.take();
        paths.isNotEmpty && mounted;
        paths = await source.take()
      ) {
        for (final path in paths) {
          if (!mounted) return;
          await Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => WalletEditorScreen(incomingPhoto: path),
            ),
          );
        }
      }
    } finally {
      _adding = false;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The icon's shortcut, titled in the app's language.
    final title = AppLocalizations.of(context).sosTitle;
    if (title != _shortcutTitle) {
      _shortcutTitle = title;
      unawaited(sosShortcut?.install(title, () => unawaited(_openSos())));
    }
    // Listened to, not depended on: a request opens a page, it does not
    // rebuild the shell.
    final p = context.getInheritedWidgetOfExactType<PresenterScope>()?.notifier;
    if (p != _presenter) {
      _presenter?.removeListener(_onPresent);
      _presenter = p?..addListener(_onPresent);
    }
  }

  @override
  void dispose() {
    _arrivals?.cancel();
    _presenter?.removeListener(_onPresent);
    super.dispose();
  }

  void _onPresent() {
    final p = _presenter?.takePending();
    if (p == null) return;
    // After the current frame: a request may come from a build or a tap.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _open(p);
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  /// What [p] really opens: an item that is gone opens its list, child
  /// cards without their book open Help, and Lina's page without a profile
  /// opens the guide.
  Presentation _resolve(Presentation p) {
    final id = p.id;
    switch (p.screen) {
      case AppScreen.trip:
        if (id == null || TripScope.of(context).trip(id) == null) {
          return const Presentation(AppScreen.trips);
        }
      case AppScreen.medicine:
        if (id == null || MedicationScope.of(context).plan(id) == null) {
          return const Presentation(AppScreen.medicines);
        }
      case AppScreen.childCards || AppScreen.childCard:
        final cards = ChildCardScope.maybeOf(context);
        if (cards == null) return const Presentation(AppScreen.help);
        if (p.screen == AppScreen.childCard &&
            (id == null || cards.card(id) == null)) {
          return const Presentation(AppScreen.childCards);
        }
      case AppScreen.guideProfile:
        if (GuideProfileScope.maybeOf(context) == null) {
          return const Presentation(AppScreen.guide);
        }
      case AppScreen.country:
        // The action checked the code against the registry.
        if (id == null) return const Presentation(AppScreen.help);
      default:
    }
    return p;
  }

  /// Opens what [p] names, from the shell, and tells the presenter what was
  /// really shown.  Pages on top close first, one at a time and only if they
  /// agree to: an editor that is saving does not, and then nothing opens and
  /// the presenter is told so.  The guide's page stays for a request about
  /// Lina herself, and a page the presenter already opened for the same
  /// thing is left as it is.
  void _open(Presentation request) {
    final nav = Navigator.of(context);
    final p = _resolve(request);
    final aboutLina =
        p.screen == AppScreen.guide || p.screen == AppScreen.guideProfile;
    Route<dynamic>? top;
    var held = false;
    nav.popUntil((r) {
      top = r;
      if (r.isFirst || r.settings.arguments == p) return true;
      if (aboutLina && isGuideRoute(r)) return true;
      if (r is ModalRoute && r.popDisposition == RoutePopDisposition.doNotPop) {
        held = true;
        return true;
      }
      return false;
    });
    if (held) return _presenter?.opened(null);
    if (top?.settings.arguments != p) {
      void push(Widget page) => nav.push(
        MaterialPageRoute<void>(
          builder: (_) => page,
          settings: RouteSettings(arguments: p),
        ),
      );
      final id = p.id;
      switch (p.screen) {
        case AppScreen.today:
          _go(HomeTab.companion);
        case AppScreen.trips || AppScreen.trip:
          _go(HomeTab.trip);
        case AppScreen.wallet:
          _go(HomeTab.wallet);
        case AppScreen.walletItem:
          push(WalletItemView(itemId: id!));
        case AppScreen.here:
          push(const HereScreen());
        case AppScreen.lost:
          push(const LostScreen());
        case AppScreen.family:
          push(const FamilyScreen());
        case AppScreen.checkIn:
          push(const CheckInScreen());
        case AppScreen.sharedTrip:
          push(SharedTripScreen(tripId: id!));
        case AppScreen.groupWhere:
          push(GroupWhereScreen(tripId: id!));
        case AppScreen.groupVote:
          push(GroupVoteScreen(tripId: id!));
        case AppScreen.arrival:
          push(ArrivalScreen(tripId: id!));
        case AppScreen.directions:
          push(const DirectionsScreen());
        case AppScreen.place:
          push(const PlaceScreen());
        case AppScreen.flights:
          // Opened by name without a search: the search page.
          if (flightState.search case final s?) {
            push(FlightResultsScreen(search: s, found: flightState.results));
          } else {
            push(const FlightSearchScreen());
          }
        case AppScreen.flightOffer:
          final s = flightState.search;
          final o = id == null ? null : flightState.offer(id);
          if (s != null && o != null) {
            push(FlightCheckoutScreen(offer: o, search: s));
          } else {
            push(const FlightSearchScreen());
          }
        case AppScreen.stays:
          if (stayState.search case final s?) {
            push(StayResultsScreen(search: s, found: stayState.found));
          } else {
            push(const StaySearchScreen());
          }
        case AppScreen.stayRooms:
          final s = stayState.search;
          final o = id == null ? null : stayState.option(id);
          if (s != null && o != null) {
            push(StayRoomsScreen(search: s, option: o));
          } else {
            push(const StaySearchScreen());
          }
        case AppScreen.tripPlan:
          // A trip without a plan (or an unknown one) shows the trips.
          if (id != null && TripScope.of(context).trip(id)?.plan != null) {
            push(TripPlanScreen(tripId: id));
          } else {
            _go(HomeTab.trip);
          }
        case AppScreen.expenses:
          push(ExpensesScreen(tripId: id!));
        case AppScreen.rides:
          push(const RideListScreen());
        case AppScreen.ride:
          push(RideView(rideId: id!));
        case AppScreen.interpreter:
          // The Interpreter needs the server (Lina's live voice).
          if (linaServer case final server?) {
            openConversation(context, worker: server, interpreter: true);
          } else {
            _go(HomeTab.companion);
          }
        case AppScreen.help:
          _go(HomeTab.help);
        case AppScreen.medicines:
          push(const MedicationListScreen());
        case AppScreen.medicine:
          push(MedicationReviewScreen(planId: id!));
        case AppScreen.childCards:
          push(const ChildCardListScreen());
        case AppScreen.childCard:
          push(ChildCardView(cardId: id!));
        case AppScreen.guide:
          openGuide(context);
        case AppScreen.guideProfile:
          push(const GuideProfileScreen());
        case AppScreen.settings:
          push(const SettingsScreen());
        case AppScreen.country:
          push(CountryPage(iso2: id!));
      }
    }
    _presenter?.opened(p);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final titles = {
      HomeTab.companion: l.navToday,
      // Each page is titled as its tab is labelled: one name per place.
      HomeTab.trip: l.navTrips,
      HomeTab.wallet: l.navWallet,
      HomeTab.help: l.navHelp,
      HomeTab.more: l.navMore,
    };
    return Scaffold(
      appBar: AppBar(
        title: PageTitle(titles[_tab]!),
        actions: [
          IconButton(
            key: const Key('tab-more'),
            tooltip: l.navMore,
            isSelected: _tab == HomeTab.more,
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            onPressed: () => _go(HomeTab.more),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: PageColumn(
        child: IndexedStack(
          index: _tab.index,
          children: [
            for (final (i, page) in <Widget>[
              CompanionScreen(onOpenTrips: () => _go(HomeTab.trip)),
              const TripScreen(),
              const WalletScreen(),
              const HelpScreen(),
              const MoreScreen(),
            ].indexed)
              // Hidden tabs keep their state but run no animation or timer.
              TickerMode(enabled: i == _tab.index, child: page),
          ],
        ),
      ),
      // Labels are capped at 1.3x so the bar still fits on a narrow phone at
      // large text sizes; the page content keeps the full scale (PRV-04).
      bottomNavigationBar: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: _TabBar(
          current: _tab,
          onSelect: _go,
          onTalk: () => openGuide(context),
          onHelpHeld: () => unawaited(_openSos()),
        ),
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.current,
    required this.onSelect,
    required this.onTalk,
    this.onHelpHeld,
  });

  final HomeTab current;
  final ValueChanged<HomeTab> onSelect;
  final VoidCallback onTalk;

  /// WSF-01: a long press on Help opens the discreet SOS.
  final VoidCallback? onHelpHeld;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    Widget item(HomeTab tab, String key, IconData icon, String label) =>
        Expanded(
          child: _TabItem(
            key: Key(key),
            icon: icon,
            label: label,
            selected: current == tab,
            emergency: tab == HomeTab.help,
            onTap: () => onSelect(tab),
            onLongPress: tab == HomeTab.help ? onHelpHeld : null,
          ),
        );
    // A floating bar (direction B): raised, rounded, over the page colour.
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 8),
        // On a tablet the bar keeps a phone's proportions, centred.
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Container(
              margin: const EdgeInsets.fromLTRB(12, 4, 12, 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(36),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 4),
              height: 72,
              child: Row(
                children: [
                  item(
                    HomeTab.companion,
                    'tab-companion',
                    Icons.home_outlined,
                    l.navToday,
                  ),
                  item(
                    HomeTab.trip,
                    'tab-trip',
                    Icons.place_outlined,
                    l.navTrips,
                  ),
                  Expanded(
                    child: Center(
                      child: Tooltip(
                        message: l.navTalk(guideNameOf(context)),
                        excludeFromSemantics: true,
                        child: Material(
                          color: TbColors.voice,
                          shape: const CircleBorder(),
                          elevation: 0,
                          child: InkWell(
                            key: const Key('tab-guide'),
                            customBorder: const CircleBorder(),
                            onTap: onTalk,
                            child: Semantics(
                              button: true,
                              label: l.navTalk(guideNameOf(context)),
                              child: const SizedBox.square(
                                dimension: 54,
                                child: Icon(
                                  Icons.record_voice_over_outlined,
                                  color: TbColors.onGold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  item(
                    HomeTab.wallet,
                    'tab-wallet',
                    Icons.account_balance_wallet_outlined,
                    l.navWallet,
                  ),
                  item(
                    HomeTab.help,
                    'tab-help',
                    Icons.health_and_safety_outlined,
                    l.navHelp,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.emergency,
    required this.onTap,
    this.onLongPress,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool emergency;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final on = emergency
        ? (dark ? const Color(0xFFFF9A9A) : TbColors.emergency)
        : theme.colorScheme.primary;
    // Text colour for the unselected tabs, not the border colour: WCAG 4.5:1
    // in light and dark (test/accessibility_test.dart).
    final color = selected ? on : theme.colorScheme.onSurfaceVariant;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        onLongPress: onLongPress,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 4),
              // Whole, never "Сего…": the label grows at most 1.3 times (as
              // the system's own tab bars do), takes a second line when that
              // lets it stay larger ("Chuyến / đi") and otherwise shrinks to
              // fit its tab, keeping a gap to its neighbours.
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: TbFitText(
                    label,
                    textAlign: TextAlign.center,
                    textScaler: MediaQuery.textScalerOf(context)
                        .clamp(maxScaleFactor: 1.3),
                    minScale: 0.5,
                    style: weighted(
                      theme.textTheme.labelSmall,
                      selected ? FontWeight.w700 : FontWeight.w500,
                    ).copyWith(color: color),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
