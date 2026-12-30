import 'package:material_ui/material_ui.dart';

import 'core/action_registry.dart';
import 'core/app_actions.dart';
import 'core/presenter.dart';
import 'guide/guide_profile.dart';
import 'kids/child_card_book.dart';
import 'kids/meeting_point_book.dart';
import 'l10n/app_localizations.dart';
import 'l10n/ui_locales.g.dart';
import 'medication/medication_book.dart';
import 'safety/ride_book.dart';
import 'settings/app_settings.dart';
import 'screens/welcome_screen.dart';
import 'shell/home_shell.dart';
import 'core/lina_undo.dart';
import 'guide/lina_call.dart';
import 'theme/tb_layout.dart';
import 'theme/tb_theme.dart';
import 'trips/trip_book.dart';
import 'wallet/wallet_book.dart';

/// The application root: localization, theme and accessibility settings.
class TravelBuddyApp extends StatelessWidget {
  const TravelBuddyApp({
    super.key,
    required this.settings,
    required this.book,
    required this.medication,
    this.childCards,
    this.wallet,
    this.rides,
    this.meetingPoints,
    this.guide,
    this.home,
  });

  final AppSettings settings;
  final TripBook book;
  final MedicationBook medication;

  /// The child cards (KID-01).  Always given by the app; tests that do not
  /// open the cards may leave it out.
  final ChildCardBook? childCards;

  /// The wallet (WAL-01).  Always given by the app; tests that do not open
  /// it may leave it out.
  final WalletBook? wallet;

  /// Ride records (WSF-02).  Always given by the app; tests may leave it out.
  final RideBook? rides;

  /// The meeting point (KID-02).  Always given by the app.
  final MeetingPointBook? meetingPoints;

  /// The traveler's own Lina (HUM-04).  Always given by the app; tests that
  /// do not use it may leave it out.
  final GuideProfile? guide;

  /// Overridable for tests; defaults to the tabbed shell.
  final Widget? home;

  static const Color seed = Color(0xFF1E5AA8);

  Widget _withChildCards(Widget child) {
    final cards = childCards;
    final profile = guide;
    final w = wallet;
    final m = meetingPoints;
    final withMeeting = m == null
        ? child
        : MeetingPointScope(book: m, child: child);
    final r = rides;
    final withRides = r == null
        ? withMeeting
        : RideScope(book: r, child: withMeeting);
    final withWallet = w == null
        ? withRides
        : WalletScope(book: w, child: withRides);
    final withCards = cards == null
        ? withWallet
        : ChildCardScope(book: cards, child: withWallet);
    return profile == null
        ? withCards
        : GuideProfileScope(profile: profile, child: withCards);
  }

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      settings: settings,
      child: TripScope(
        book: book,
        child: MedicationScope(
          book: medication,
          child: _withChildCards(
            _ActionHost(
              trips: book,
              medication: medication,
              settings: settings,
              childCards: childCards,
              wallet: wallet,
              rides: rides,
              meetingPoints: meetingPoints,
              guide: guide,
              child: ListenableBuilder(
                listenable: settings,
                builder: (context, _) => MaterialApp(
                  onGenerateTitle: (context) =>
                      AppLocalizations.of(context).appTitle,
                  debugShowCheckedModeBanner: false,
                  locale: settings.locale,
                  supportedLocales: [for (final l in kUiLocales) l.locale],
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  localeResolutionCallback: (device, supported) =>
                      resolveUiLocale(device, supported),
                  themeMode: settings.themeMode,
                  theme: tbLightTheme(),
                  darkTheme: tbDarkTheme(),
                  builder: (context, child) {
                    // PRV-04: the app's text size multiplies the phone's; reduce motion
                    // is added to the phone's setting, never removed.
                    final mq = MediaQuery.of(context);
                    final scale =
                        (mq.textScaler.scale(1.0) * settings.textScale).clamp(
                          1.0,
                          3.0,
                        );
                    final scaler = TbTextScaler(scale);
                    // Button icons grow with their labels.
                    final theme = Theme.of(context);
                    final icon = WidgetStatePropertyAll(scaler.scale(18));
                    ButtonStyle withIcon(ButtonStyle? s) =>
                        (s ?? const ButtonStyle()).copyWith(iconSize: icon);
                    return _ReminderTextsSync(
                      medication: medication,
                      child: MediaQuery(
                        data: mq.copyWith(
                          textScaler: scaler,
                          disableAnimations:
                              mq.disableAnimations || settings.reduceMotion,
                        ),
                        child: Theme(
                          data: theme.copyWith(
                            filledButtonTheme: FilledButtonThemeData(
                              style: withIcon(theme.filledButtonTheme.style),
                            ),
                            outlinedButtonTheme: OutlinedButtonThemeData(
                              style: withIcon(theme.outlinedButtonTheme.style),
                            ),
                            textButtonTheme: TextButtonThemeData(
                              style: withIcon(theme.textButtonTheme.style),
                            ),
                          ),
                          child: LinaUndo(
                            child: LinaCallLayer(
                              call: LinaCallScope.maybeOf(context)!,
                              child: child!,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  home: home ?? const StartGate(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows the welcome screen until the traveler has seen it or made a trip,
/// then the tabbed shell (ACC-01).
class StartGate extends StatelessWidget {
  const StartGate({super.key});

  @override
  Widget build(BuildContext context) {
    final book = TripScope.of(context);
    if (!book.welcomeSeen && book.trips.isEmpty) return const WelcomeScreen();
    // Today is home (direction B): it leads with the active trip.
    return const HomeShell();
  }
}

/// Gives the medication book its notification wording in the current
/// language and re-schedules phone reminders when the language changes or
/// the app returns to the foreground, so the scheduled window keeps moving
/// forward (MED-03, MED-04).
class _ReminderTextsSync extends StatefulWidget {
  const _ReminderTextsSync({required this.medication, required this.child});
  final MedicationBook medication;
  final Widget child;

  @override
  State<_ReminderTextsSync> createState() => _ReminderTextsSyncState();
}

class _ReminderTextsSyncState extends State<_ReminderTextsSync>
    with WidgetsBindingObserver {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.medication.syncReminders();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context);
    if (locale == _locale) return;
    _locale = locale;
    final l = AppLocalizations.of(context);
    widget.medication.setTexts(
      ReminderTexts(
        genericTitle: l.notifGenericTitle,
        genericBody: l.notifGenericBody,
        namedTitle: l.notifNamedTitle,
        channelName: l.medTitle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Builds the app's actions once for the books it is given (HUM-03), and
/// again only if a book is replaced.
class _ActionHost extends StatefulWidget {
  const _ActionHost({
    required this.trips,
    required this.medication,
    required this.settings,
    required this.childCards,
    required this.wallet,
    required this.rides,
    required this.meetingPoints,
    required this.guide,
    required this.child,
  });

  final TripBook trips;
  final MedicationBook medication;
  final AppSettings settings;
  final ChildCardBook? childCards;
  final WalletBook? wallet;
  final RideBook? rides;
  final MeetingPointBook? meetingPoints;
  final GuideProfile? guide;
  final Widget child;

  @override
  State<_ActionHost> createState() => _ActionHostState();
}

class _ActionHostState extends State<_ActionHost> {
  late ActionRegistry _registry = _build();

  ActionRegistry _build() => buildAppActions(
    trips: widget.trips,
    medication: widget.medication,
    settings: widget.settings,
    childCards: widget.childCards,
    wallet: widget.wallet,
    rides: widget.rides,
    meetingPoints: widget.meetingPoints,
    guide: widget.guide,
    // Place names in the app's language (location.here).
    locale: () =>
        widget.settings.locale ??
        WidgetsBinding.instance.platformDispatcher.locale,
  )..onShow = _presenter.show;

  @override
  void didUpdateWidget(_ActionHost old) {
    super.didUpdateWidget(old);
    if (old.trips != widget.trips ||
        old.medication != widget.medication ||
        old.settings != widget.settings ||
        old.childCards != widget.childCards ||
        old.wallet != widget.wallet ||
        old.rides != widget.rides ||
        old.meetingPoints != widget.meetingPoints ||
        old.guide != widget.guide) {
      _registry.dispose();
      _registry = _build();
    }
  }

  /// What the screen shows follows action results (UX-01).
  final Presenter _presenter = Presenter();

  /// A conversation with Lina that lasts across screens.
  final LinaCall _call = LinaCall();

  @override
  void dispose() {
    _registry.dispose();
    _presenter.dispose();
    _call.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ActionScope(
    registry: _registry,
    child: PresenterScope(
      presenter: _presenter,
      child: LinaCallScope(call: _call, child: widget.child),
    ),
  );
}
