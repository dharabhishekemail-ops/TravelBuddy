import 'package:material_ui/material_ui.dart';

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
    this.home,
  });

  final AppSettings settings;
  final TripBook book;
  final MedicationBook medication;

  /// Overridable for tests; defaults to the tabbed shell.
  final Widget? home;

  static const Color seed = Color(0xFF1E5AA8);

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      settings: settings,
      child: TripScope(
        book: book,
        child: MedicationScope(
          book: medication,
          child: ListenableBuilder(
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
                return MediaQuery(
                  data: mq.copyWith(
                    textScaler: TextScaler.linear(scale),
                    disableAnimations:
                        mq.disableAnimations || settings.reduceMotion,
                  ),
                  child: child!,
                );
              },
              home: home ?? const StartGate(),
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
