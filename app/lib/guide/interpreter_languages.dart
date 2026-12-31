import '../l10n/ui_locales.g.dart';

/// The languages the Interpreter offers: those Google lists for Gemini Live
/// speech (Live API capabilities, "70+ languages", read 31-Dec-2026; 27-Dec
/// had 25), by bare language code, each named in its own language so it reads
/// the same in every app language.  Regional variants share one entry; the
/// model hears the accent.
const interpreterLanguages = <String, String>{
  'af': 'Afrikaans',
  'am': 'አማርኛ',
  'ar': 'العربية',
  'as': 'অসমীয়া',
  'az': 'Azərbaycan dili',
  'be': 'Беларуская',
  'bg': 'Български',
  'bn': 'বাংলা',
  'bs': 'Bosanski',
  'ca': 'Català',
  'cs': 'Čeština',
  'cy': 'Cymraeg',
  'da': 'Dansk',
  'de': 'Deutsch',
  'el': 'Ελληνικά',
  'en': 'English',
  'es': 'Español',
  'et': 'Eesti',
  'eu': 'Euskara',
  'fa': 'فارسی',
  'fi': 'Suomi',
  'fil': 'Filipino',
  'fr': 'Français',
  'ga': 'Gaeilge',
  'gl': 'Galego',
  'gu': 'ગુજરાતી',
  'ha': 'Hausa',
  'he': 'עברית',
  'hi': 'हिन्दी',
  'hr': 'Hrvatski',
  'hu': 'Magyar',
  'hy': 'Հայերեն',
  'id': 'Bahasa Indonesia',
  'is': 'Íslenska',
  'it': 'Italiano',
  'ja': '日本語',
  'ka': 'ქართული',
  'kk': 'Қазақ тілі',
  'km': 'ខ្មែរ',
  'kn': 'ಕನ್ನಡ',
  'ko': '한국어',
  'ky': 'Кыргызча',
  'lo': 'ລາວ',
  'lt': 'Lietuvių',
  'lv': 'Latviešu',
  'mk': 'Македонски',
  'ml': 'മലയാളം',
  'mn': 'Монгол',
  'mr': 'मराठी',
  'ms': 'Bahasa Melayu',
  'mt': 'Malti',
  'my': 'မြန်မာ',
  'nb': 'Norsk',
  'ne': 'नेपाली',
  'nl': 'Nederlands',
  'or': 'ଓଡ଼ିଆ',
  'pa': 'ਪੰਜਾਬੀ',
  'pl': 'Polski',
  'ps': 'پښتو',
  'pt': 'Português',
  'ro': 'Română',
  'ru': 'Русский',
  'sd': 'سنڌي',
  'si': 'සිංහල',
  'sk': 'Slovenčina',
  'sl': 'Slovenščina',
  'so': 'Soomaali',
  'sq': 'Shqip',
  'sr': 'Српски',
  'sv': 'Svenska',
  'sw': 'Kiswahili',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'tg': 'Тоҷикӣ',
  'th': 'ไทย',
  'tk': 'Türkmençe',
  'tr': 'Türkçe',
  'uk': 'Українська',
  'ur': 'اردو',
  'uz': 'Oʻzbekcha',
  'vi': 'Tiếng Việt',
  'yo': 'Yorùbá',
  'zh': '中文',
  'zu': 'isiZulu',
};

/// The offered language for a BCP 47 tag ("ja-JP" -> "ja"), or null.
String? interpreterLanguageOf(String? tag) {
  if (tag == null) return null;
  var code = tag.split(RegExp('[-_]')).first.toLowerCase();
  // Older Android phones report Hebrew, Indonesian and Filipino by their
  // retired codes; Norwegian phones say "no" or "nb".
  code = switch (code) {
    'iw' => 'he',
    'in' => 'id',
    'tl' => 'fil',
    'no' || 'nn' => 'nb',
    _ => code,
  };
  return interpreterLanguages.containsKey(code) ? code : null;
}

/// The language Lina speaks in a conversation (ACC-02), as a speech tag:
/// the trip's "Guide replies in" when set; else, when the traveller has not
/// picked an app language and the phone's first language is one Lina speaks
/// but the app's screens do not (Kazakh, Swahili ...), the phone's; else the
/// app's.  A Kazakh phone thus hears Lina in Kazakh with English screens.
String guideSpeechTag({
  String? reply,
  required String app,
  String? chosen,
  String? phone,
}) {
  if (reply != null && reply.isNotEmpty) return reply;
  if (chosen == null && phone != null) {
    final code = interpreterLanguageOf(phone);
    final uiBases = {
      for (final u in kUiLocales) u.tag.split(RegExp('[-_]')).first,
    };
    if (code != null && !uiBases.contains(code)) return code;
  }
  return app;
}
