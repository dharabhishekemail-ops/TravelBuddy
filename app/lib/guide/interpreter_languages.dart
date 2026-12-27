/// The languages the Interpreter offers: those Google lists for Gemini Live
/// speech (Live API guide, read 27-Dec-2026), by bare language code, each
/// named in its own language so it reads the same in every app language.
const interpreterLanguages = <String, String>{
  'ar': 'العربية',
  'bn': 'বাংলা',
  'de': 'Deutsch',
  'en': 'English',
  'es': 'Español',
  'fr': 'Français',
  'gu': 'ગુજરાતી',
  'hi': 'हिन्दी',
  'id': 'Bahasa Indonesia',
  'it': 'Italiano',
  'ja': '日本語',
  'kn': 'ಕನ್ನಡ',
  'ko': '한국어',
  'ml': 'മലയാളം',
  'mr': 'मराठी',
  'nl': 'Nederlands',
  'pl': 'Polski',
  'pt': 'Português',
  'ru': 'Русский',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'th': 'ไทย',
  'tr': 'Türkçe',
  'vi': 'Tiếng Việt',
  'zh': '中文',
};

/// The offered language for a BCP 47 tag ("ja-JP" -> "ja"), or null.
String? interpreterLanguageOf(String? tag) {
  if (tag == null) return null;
  final code = tag.split(RegExp('[-_]')).first.toLowerCase();
  return interpreterLanguages.containsKey(code) ? code : null;
}
