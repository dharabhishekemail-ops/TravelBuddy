import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'guide_profile.dart';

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

/// The guide's name: the one the traveler gave her (HUM-04), else Lina in
/// the language the app is shown in.
String guideNameOf(BuildContext context) =>
    GuideProfileScope.maybeOf(context)?.name ??
    guideName(Localizations.localeOf(context));

/// Her greeting: by the traveler's name when they gave one (HUM-04).
String guideGreetingFor(AppLocalizations l, String name, String? callMe) =>
    callMe == null ? l.guideGreeting(name) : l.guideGreetingNamed(name, callMe);
