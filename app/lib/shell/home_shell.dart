import 'package:material_ui/material_ui.dart';

import '../core/action_registry.dart';
import '../core/presenter.dart';
import '../guide/guide_profile.dart';
import '../guide/guide_profile_screen.dart';
import '../guide/guide_screen.dart';
import '../kids/child_card_book.dart';
import '../kids/child_card_screens.dart';
import '../medication/medication_book.dart';
import '../medication/medication_screens.dart';
import '../screens/interpreter_screen.dart';
import '../screens/settings_screen.dart';
import '../trips/trip_book.dart';
import '../l10n/app_localizations.dart';
import '../guide/guide_name.dart';
import '../screens/companion_screen.dart';
import '../screens/help_screen.dart';
import '../screens/more_screen.dart';
import '../screens/trip_screen.dart';
import '../screens/wallet_screen.dart';
import '../theme/tb_theme.dart';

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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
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

  /// Opens what [p] names, from the shell: whatever is open on top closes
  /// first.  An item that is gone opens its list instead; the presenter is
  /// told what was really shown.
  void _open(Presentation p) {
    final nav = Navigator.of(context);
    nav.popUntil((r) => r.isFirst);
    void push(Widget page) =>
        nav.push(MaterialPageRoute<void>(builder: (_) => page));
    var shown = p;
    final id = p.id;
    switch (p.screen) {
      case AppScreen.today:
        _go(HomeTab.companion);
      case AppScreen.trips:
        _go(HomeTab.trip);
      case AppScreen.trip:
        _go(HomeTab.trip);
        if (id == null || TripScope.of(context).trip(id) == null) {
          shown = const Presentation(AppScreen.trips);
        }
      case AppScreen.wallet:
        _go(HomeTab.wallet);
      case AppScreen.help:
        _go(HomeTab.help);
      case AppScreen.medicines:
        push(const MedicationListScreen());
      case AppScreen.medicine:
        if (id != null && MedicationScope.of(context).plan(id) != null) {
          push(MedicationReviewScreen(planId: id));
        } else {
          push(const MedicationListScreen());
          shown = const Presentation(AppScreen.medicines);
        }
      case AppScreen.childCards || AppScreen.childCard:
        final cards = ChildCardScope.maybeOf(context);
        if (cards == null) {
          _go(HomeTab.help);
          shown = const Presentation(AppScreen.help);
        } else if (p.screen == AppScreen.childCard &&
            id != null &&
            cards.card(id) != null) {
          push(ChildCardView(cardId: id));
        } else {
          push(const ChildCardListScreen());
          shown = const Presentation(AppScreen.childCards);
        }
      case AppScreen.interpreter:
        push(const InterpreterScreen());
      case AppScreen.guide:
        openGuide(context);
      case AppScreen.guideProfile:
        if (GuideProfileScope.maybeOf(context) != null) {
          push(const GuideProfileScreen());
        } else {
          openGuide(context);
          shown = const Presentation(AppScreen.guide);
        }
      case AppScreen.settings:
        push(const SettingsScreen());
    }
    _presenter?.opened(shown);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final titles = {
      HomeTab.companion: l.navToday,
      HomeTab.trip: l.screenTripAndMap,
      HomeTab.wallet: l.screenWalletAndScan,
      HomeTab.help: l.screenHelpAndReminders,
      HomeTab.more: l.navMore,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab]!),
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
      body: IndexedStack(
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
      // Labels are capped at 1.3x so the bar still fits on a narrow phone at
      // large text sizes; the page content keeps the full scale (PRV-04).
      bottomNavigationBar: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: _TabBar(
          current: _tab,
          onSelect: _go,
          onTalk: () => openGuide(context),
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
  });

  final HomeTab current;
  final ValueChanged<HomeTab> onSelect;
  final VoidCallback onTalk;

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
          ),
        );
    return Material(
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        top: false,
        child: Container(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: theme.dividerTheme.color!)),
          ),
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
          height: 74,
          child: Row(
            children: [
              item(
                HomeTab.companion,
                'tab-companion',
                Icons.home_outlined,
                l.navToday,
              ),
              item(HomeTab.trip, 'tab-trip', Icons.place_outlined, l.navTrips),
              Expanded(
                child: Center(
                  child: Tooltip(
                    message: l.navTalk(guideNameOf(context)),
                    excludeFromSemantics: true,
                    child: Material(
                      color: TbColors.voice,
                      shape: const CircleBorder(),
                      elevation: 4,
                      child: InkWell(
                        key: const Key('tab-guide'),
                        customBorder: const CircleBorder(),
                        onTap: onTalk,
                        child: Semantics(
                          button: true,
                          label: l.navTalk(guideNameOf(context)),
                          child: const SizedBox.square(
                            dimension: 56,
                            child: Icon(
                              Icons.record_voice_over_outlined,
                              color: Colors.white,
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
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool emergency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final on = emergency
        ? (dark ? const Color(0xFFFF9A9A) : TbColors.emergency)
        : theme.colorScheme.onSurface;
    final color = selected ? on : theme.colorScheme.outline;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: weighted(
                  theme.textTheme.labelSmall,
                  selected ? FontWeight.w700 : FontWeight.w500,
                ).copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
