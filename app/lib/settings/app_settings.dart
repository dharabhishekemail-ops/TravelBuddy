import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/ui_locales.g.dart';

/// User-chosen app settings, persisted on the device (ACC-02, PRV-04).
///
/// Interface language is independent of the language the guide speaks and of
/// the interpreter pair (ACC-02); those arrive with WP-10 and WP-13.  Text
/// size multiplies the phone's own setting; reduce motion adds to the phone's
/// own setting and never switches it off (PRV-04, CON-04).
class AppSettings extends ChangeNotifier {
  AppSettings._(this._prefs) {
    final tag = _prefs.getString(_kLocale);
    _localeTag = kUiLocales.any((l) => l.tag == tag) ? tag : null;
    _themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == _prefs.getString(_kTheme),
      // Direction B is night by default; light is a choice (DESIGN.md).
      orElse: () => ThemeMode.dark,
    );
    _textScale = (_prefs.getDouble(_kTextScale) ?? 1.0).clamp(
      minTextScale,
      maxTextScale,
    );
    _reduceMotion = _prefs.getBool(_kReduceMotion) ?? false;
    _videoFace = _prefs.getBool(_kVideoFace) ?? true;
  }

  static Future<AppSettings> load() async =>
      AppSettings._(await SharedPreferences.getInstance());

  static const _kLocale = 'settings.locale';
  static const _kTheme = 'settings.theme';
  static const _kTextScale = 'settings.textScale';
  static const _kReduceMotion = 'settings.reduceMotion';
  static const _kVideoFace = 'settings.videoFace';

  static const double minTextScale = 1.0;
  static const double maxTextScale = 2.0;

  final SharedPreferences _prefs;

  String? _localeTag;
  late ThemeMode _themeMode;
  late double _textScale;
  late bool _reduceMotion;
  late bool _videoFace;

  /// Null means "same as the phone".
  String? get localeTag => _localeTag;
  UiLocale? get uiLocale => _localeTag == null
      ? null
      : kUiLocales.firstWhere((l) => l.tag == _localeTag);
  Locale? get locale => uiLocale?.locale;
  ThemeMode get themeMode => _themeMode;
  double get textScale => _textScale;
  bool get reduceMotion => _reduceMotion;

  /// Lina's video face in conversations, when the server offers it.  Off,
  /// her voice plays straight from the phone: it starts sooner and does not
  /// stutter on a weak connection (31-Dec-2026).
  bool get videoFace => _videoFace;

  Future<void> setLocaleTag(String? tag) async {
    if (tag != null && !kUiLocales.any((l) => l.tag == tag)) {
      throw ArgumentError.value(tag, 'tag', 'not a shipped interface language');
    }
    _localeTag = tag;
    if (tag == null) {
      await _prefs.remove(_kLocale);
    } else {
      await _prefs.setString(_kLocale, tag);
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _prefs.setString(_kTheme, mode.name);
    notifyListeners();
  }

  Future<void> setTextScale(double scale) async {
    _textScale = scale.clamp(minTextScale, maxTextScale);
    await _prefs.setDouble(_kTextScale, _textScale);
    notifyListeners();
  }

  Future<void> setReduceMotion(bool value) async {
    _reduceMotion = value;
    await _prefs.setBool(_kReduceMotion, value);
    notifyListeners();
  }

  Future<void> setVideoFace(bool value) async {
    _videoFace = value;
    await _prefs.setBool(_kVideoFace, value);
    notifyListeners();
  }
}

/// Makes [AppSettings] available below the app root.
class SettingsScope extends InheritedNotifier<AppSettings> {
  const SettingsScope({
    super.key,
    required AppSettings settings,
    required super.child,
  }) : super(notifier: settings);

  /// Null where no settings are provided (single-screen tests).
  static AppSettings? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SettingsScope>()?.notifier;

  static AppSettings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SettingsScope>();
    assert(scope != null, 'SettingsScope not found above this widget');
    return scope!.notifier!;
  }
}

/// Picks the shipped interface language for the phone's locale.  Chinese in
/// Taiwan, Hong Kong and Macao, or with the Hant script, uses traditional
/// characters; everything else falls back by language, then to English.
Locale resolveUiLocale(Locale? device, Iterable<Locale> supported) {
  if (device == null) return const Locale('en');
  if (device.languageCode == 'zh') {
    final traditional =
        device.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(device.countryCode);
    return traditional
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : const Locale('zh');
  }
  for (final l in supported) {
    if (l.languageCode == device.languageCode && l.scriptCode == null) return l;
  }
  return const Locale('en');
}
