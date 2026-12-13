import 'package:material_ui/material_ui.dart';

import 'kids/child_card_book.dart';
import 'l10n/app_localizations.dart';
import 'l10n/ui_locales.g.dart';
import 'medication/medication_book.dart';
import 'settings/app_settings.dart';
import 'screens/welcome_screen.dart';
import 'shell/home_shell.dart';
import 'trips/trip_book.dart';

/// The application root: localization, theme and accessibility settings.
class TravelBuddyApp extends StatelessWidget {
  const TravelBuddyApp({
    super.key,
    required this.settings,
    required this.book,
    required this.medication,
    this.childCards,
    this.home,
  });

  final AppSettings settings;
  final TripBook book;
  final MedicationBook medication;

  /// The child cards (KID-01).  Always given by the app; tests that do not
  /// open the cards may leave it out.
  final ChildCardBook? childCards;

  /// Overridable for tests; defaults to the tabbed shell.
  final Widget? home;

  static const Color seed = Color(0xFF1E5AA8);

  Widget _withChildCards(Widget child) {
    final cards = childCards;
    return cards == null ? child : ChildCardScope(book: cards, child: child);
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
            ListenableBuilder(
              listenable: settings,
              builder: (context, _) => MaterialApp(
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context).appTitle,
                debugShowCheckedModeBanner: false,
                locale: settings.locale,
                supportedLocales: [for (final l in kUiLocales) l.locale],
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                localeResolutionCallback: (device, supported) =>
                    resolveUiLocale(device, supported),
                themeMode: settings.themeMode,
                theme: ThemeData(colorSchemeSeed: seed, useMaterial3: true),
                darkTheme: ThemeData(
                  colorSchemeSeed: seed,
                  brightness: Brightness.dark,
                  useMaterial3: true,
                ),
                builder: (context, child) {
                  // PRV-04: the app's text size multiplies the phone's; reduce motion
                  // is added to the phone's setting, never removed.
                  final mq = MediaQuery.of(context);
                  final scale = (mq.textScaler.scale(1.0) * settings.textScale)
                      .clamp(1.0, 3.0);
                  return _ReminderTextsSync(
                    medication: medication,
                    child: MediaQuery(
                      data: mq.copyWith(
                        textScaler: TextScaler.linear(scale),
                        disableAnimations:
                            mq.disableAnimations || settings.reduceMotion,
                      ),
                      child: child!,
                    ),
                  );
                },
                home: home ?? const StartGate(),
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
    return HomeShell(
      initialTab: book.trips.isEmpty ? HomeTab.companion : HomeTab.trip,
    );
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
