import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'l10n/ui_locales.g.dart';
import 'settings/app_settings.dart';
import 'shell/home_shell.dart';

/// The application root: localization, theme and accessibility settings.
class TravelBuddyApp extends StatelessWidget {
  const TravelBuddyApp({super.key, required this.settings, this.home});

  final AppSettings settings;

  /// Overridable for tests; defaults to the tabbed shell.
  final Widget? home;

  static const Color seed = Color(0xFF1E5AA8);

  @override
  Widget build(BuildContext context) {
    return SettingsScope(
      settings: settings,
      child: ListenableBuilder(
        listenable: settings,
        builder: (context, _) => MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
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
            final scale = (mq.textScaler.scale(1.0) * settings.textScale).clamp(
              1.0,
              3.0,
            );
            return MediaQuery(
              data: mq.copyWith(
                textScaler: TextScaler.linear(scale),
                disableAnimations:
                    mq.disableAnimations || settings.reduceMotion,
              ),
              child: child!,
            );
          },
          home: home ?? const HomeShell(),
        ),
      ),
    );
  }
}
