import 'package:material_ui/material_ui.dart';

/// The guide's name (WP-28, HUM-04): Lina, chosen on 14-Dec-2026 because it
/// is short, easy to say in every app language, belongs to no one country,
/// and has no awkward meaning in any of them (Mira is "mummy" in Korean,
/// Tara "cod" in Japanese, Nora "stray" in Japanese; Luna recalls a crypto
/// crash in Korea).  Written in the script of the app language, so captions
/// and the phone's voice say it naturally.
const _names = {
  'ar': 'لينا',
  'bn': 'লিনা',
  'hi': 'लीना',
  'ja': 'リナ',
  'ko': '리나',
  'ru': 'Лина',
  'th': 'ลีนา',
  'zh': '莉娜',
};

/// The guide's name for [locale]; Lina in Latin script otherwise.
String guideName(Locale locale) => _names[locale.languageCode] ?? 'Lina';

/// The guide's name in the language the app is shown in.
String guideNameOf(BuildContext context) =>
    guideName(Localizations.localeOf(context));
