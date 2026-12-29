import 'package:material_ui/material_ui.dart';

import '../theme/tb_layout.dart';
import '../l10n/app_localizations.dart';
import '../l10n/ui_locales.g.dart';
import '../settings/app_settings.dart';
import '../core/action_registry.dart';

/// App settings (ACC-02, PRV-04).  Guide voice, personality and interpreter
/// languages arrive with WP-11 to WP-13.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const String appVersion = '0.1.0';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final settings = SettingsScope.of(context);
    final actions = ActionScope.of(context);
    final current = Localizations.localeOf(context);
    final currentUi = kUiLocales.firstWhere(
      (u) =>
          u.locale.languageCode == current.languageCode &&
          u.locale.scriptCode == current.scriptCode,
      orElse: () => kUiLocales.first,
    );
    return Scaffold(
      appBar: AppBar(title: PageTitle(l.screenSettings)),
      body: PageColumn(
        child: ListView(
          children: [
            ListTile(
              key: const Key('settings-language'),
              leading: const Icon(Icons.language),
              title: Text(l.settingsLanguage),
              subtitle: Text(
                settings.localeTag == null
                    ? '${l.settingsLanguageSystem} (${currentUi.nativeName})'
                    : currentUi.nativeName,
              ),
              onTap: () => _pickLanguage(context, settings),
            ),
            if (currentUi.isMachineTranslated)
              Padding(
                key: const Key('translation-notice'),
                padding: const EdgeInsets.fromLTRB(76, 0, 20, 8),
                child: Text(
                  l.translationNotice,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.brightness_6_outlined),
              title: Text(l.settingsTheme),
            ),
            // A choice list, not a segmented control: it fits any width,
            // text size and language ("Wie das Telefon" at 200 % did not).
            for (final (mode, label) in [
              (ThemeMode.system, l.themeSystem),
              (ThemeMode.light, l.themeLight),
              (ThemeMode.dark, l.themeDark),
            ])
              ListTile(
                key: Key('settings-theme-${mode.name}'),
                contentPadding: const EdgeInsetsDirectional.only(
                  start: 76,
                  end: 20,
                ),
                title: Text(label),
                selected: settings.themeMode == mode,
                trailing: settings.themeMode == mode
                    ? const Icon(Icons.check)
                    : null,
                onTap: () =>
                    actions.perform('settings.theme', {'mode': mode.name}),
              ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.format_size),
              title: Text(l.settingsTextSize),
              trailing: Text(
                l.textSizeValue((settings.textScale * 100).round()),
                key: const Key('settings-text-size-value'),
              ),
            ),
            Slider(
              key: const Key('settings-text-size'),
              value: settings.textScale,
              min: AppSettings.minTextScale,
              max: AppSettings.maxTextScale,
              divisions: 10,
              label: l.textSizeValue((settings.textScale * 100).round()),
              onChanged: (v) =>
                  actions.perform('settings.textSize', {'scale': v}),
            ),
            SwitchListTile(
              key: const Key('settings-reduce-motion'),
              secondary: const Icon(Icons.motion_photos_off_outlined),
              title: Text(l.settingsReduceMotion),
              subtitle: Text(l.settingsReduceMotionHint),
              value: settings.reduceMotion,
              onChanged: (v) =>
                  actions.perform('settings.reduceMotion', {'on': v}),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(l.settingsAbout),
              subtitle: Text(l.aboutVersion(appVersion)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(76, 0, 20, 8),
              child: Text(
                l.aboutData,
                key: const Key('about-data'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.description_outlined),
              title: Text(l.aboutLicences),
              onTap: () => showLicensePage(
                context: context,
                applicationName: l.appTitle,
                applicationVersion: appVersion,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickLanguage(BuildContext context, AppSettings settings) async {
    final l = AppLocalizations.of(context);
    final actions = ActionScope.of(context);
    final picked = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l.settingsLanguage),
        children: [
          RadioGroup<String>(
            groupValue: settings.localeTag ?? '',
            onChanged: (v) => Navigator.of(context).pop(v),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(
                  key: const Key('language-system'),
                  value: '',
                  title: Text(l.settingsLanguageSystem),
                ),
                for (final u in kUiLocales)
                  RadioListTile<String>(
                    key: Key('language-${u.tag}'),
                    value: u.tag,
                    title: Text(u.nativeName),
                    subtitle: Text(u.name),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (picked == null) return;
    await actions.perform('settings.language', {
      'tag': picked.isEmpty ? 'system' : picked,
    });
  }
}
