import '../models/language_model.dart';

class SupportedLanguages {
  /// A central, global list of all languages supported by the application.
  /// This list is the single source of truth for language data.
  static const List<LanguageModel> languages = [
    LanguageModel(code: 'af', name: 'Afrikaans', englishName: 'Afrikaans', flag: '🇿🇦', isRTL: false),
    LanguageModel(code: 'ar', name: 'العربية', englishName: 'Arabic', flag: '🇸🇦', isRTL: true),
    LanguageModel(code: 'be', name: 'Беларуская', englishName: 'Belarusian', flag: '🇧🇾', isRTL: false),
    LanguageModel(code: 'bg', name: 'Български', englishName: 'Bulgarian', flag: '🇧🇬', isRTL: false),
    LanguageModel(code: 'bn', name: 'বাংলা', englishName: 'Bengali', flag: '🇧🇩', isRTL: false),
    LanguageModel(code: 'ca', name: 'Català', englishName: 'Catalan', flag: 'AD', isRTL: false),
    LanguageModel(code: 'cs', name: 'Čeština', englishName: 'Czech', flag: '🇨🇿', isRTL: false),
    LanguageModel(code: 'cy', name: 'Cymraeg', englishName: 'Welsh', flag: '🏴󠁧󠁢󠁷󠁬󠁳󠁿', isRTL: false),
    LanguageModel(code: 'da', name: 'Dansk', englishName: 'Danish', flag: '🇩🇰', isRTL: false),
    LanguageModel(code: 'de', name: 'Deutsch', englishName: 'German', flag: '🇩🇪', isRTL: false),
    LanguageModel(code: 'el', name: 'Ελληνικά', englishName: 'Greek', flag: '🇬🇷', isRTL: false),
    LanguageModel(code: 'en', name: 'English', englishName: 'English', flag: '🇺🇸', isRTL: false),
    LanguageModel(code: 'eo', name: 'Esperanto', englishName: 'Esperanto', flag: '🌍', isRTL: false),
    LanguageModel(code: 'es', name: 'Español', englishName: 'Spanish', flag: '🇪🇸', isRTL: false),
    LanguageModel(code: 'et', name: 'Eesti', englishName: 'Estonian', flag: '🇪🇪', isRTL: false),
    LanguageModel(code: 'fa', name: 'فارسی', englishName: 'Persian', flag: '🇮🇷', isRTL: true),
    LanguageModel(code: 'fi', name: 'Suomi', englishName: 'Finnish', flag: '🇫🇮', isRTL: false),
    LanguageModel(code: 'fr', name: 'Français', englishName: 'French', flag: '🇫🇷', isRTL: false),
    LanguageModel(code: 'ga', name: 'Gaeilge', englishName: 'Irish', flag: '🇮🇪', isRTL: false),
    LanguageModel(code: 'gl', name: 'Galego', englishName: 'Galician', flag: '🇪🇸', isRTL: false),
    LanguageModel(code: 'gu', name: 'ગુજરાતી', englishName: 'Gujarati', flag: '🇮🇳', isRTL: false),
    LanguageModel(code: 'he', name: 'עברית', englishName: 'Hebrew', flag: '🇮🇱', isRTL: true),
    LanguageModel(code: 'hi', name: 'हिन्दी', englishName: 'Hindi', flag: '🇮🇳', isRTL: false),
    LanguageModel(code: 'hr', name: 'Hrvatski', englishName: 'Croatian', flag: '🇭🇷', isRTL: false),
    LanguageModel(code: 'ht', name: 'Kreyòl Ayisyen', englishName: 'Haitian Creole', flag: '🇭🇹', isRTL: false),
    LanguageModel(code: 'hu', name: 'Magyar', englishName: 'Hungarian', flag: '🇭🇺', isRTL: false),
    LanguageModel(code: 'id', name: 'Indonesia', englishName: 'Indonesian', flag: '🇮🇩', isRTL: false),
    LanguageModel(code: 'is', name: 'Íslenska', englishName: 'Icelandic', flag: '🇮🇸', isRTL: false),
    LanguageModel(code: 'it', name: 'Italiano', englishName: 'Italian', flag: '🇮🇹', isRTL: false),
    LanguageModel(code: 'ja', name: '日本語', englishName: 'Japanese', flag: '🇯🇵', isRTL: false),
    LanguageModel(code: 'ka', name: 'ქართული', englishName: 'Georgian', flag: '🇬🇪', isRTL: false),
    LanguageModel(code: 'kn', name: 'ಕನ್ನಡ', englishName: 'Kannada', flag: '🇮🇳', isRTL: false),
    LanguageModel(code: 'ko', name: '한국어', englishName: 'Korean', flag: '🇰🇷', isRTL: false),
    LanguageModel(code: 'lt', name: 'Lietuvių', englishName: 'Lithuanian', flag: '🇱🇹', isRTL: false),
    LanguageModel(code: 'lv', name: 'Latviešu', englishName: 'Latvian', flag: '🇱🇻', isRTL: false),
    LanguageModel(code: 'mk', name: 'Македонски', englishName: 'Macedonian', flag: '🇲🇰', isRTL: false),
    LanguageModel(code: 'mr', name: 'मराठी', englishName: 'Marathi', flag: '🇮🇳', isRTL: false),
    LanguageModel(code: 'ms', name: 'Bahasa Melayu', englishName: 'Malay', flag: '🇲🇾', isRTL: false),
    LanguageModel(code: 'mt', name: 'Malti', englishName: 'Maltese', flag: '🇲🇹', isRTL: false),
    LanguageModel(code: 'nl', name: 'Nederlands', englishName: 'Dutch', flag: '🇳🇱', isRTL: false),
    LanguageModel(code: 'no', name: 'Norsk', englishName: 'Norwegian', flag: '🇳🇴', isRTL: false),
    LanguageModel(code: 'pl', name: 'Polski', englishName: 'Polish', flag: '🇵🇱', isRTL: false),
    LanguageModel(code: 'pt', name: 'Português', englishName: 'Portuguese', flag: '🇵🇹', isRTL: false),
    LanguageModel(code: 'ro', name: 'Română', englishName: 'Romanian', flag: '🇷🇴', isRTL: false),
    LanguageModel(code: 'ru', name: 'Русский', englishName: 'Russian', flag: '🇷🇺', isRTL: false),
    LanguageModel(code: 'sk', name: 'Slovenčina', englishName: 'Slovak', flag: '🇸🇰', isRTL: false),
    LanguageModel(code: 'sl', name: 'Slovenščina', englishName: 'Slovenian', flag: '🇸🇮', isRTL: false),
    LanguageModel(code: 'sq', name: 'Shqip', englishName: 'Albanian', flag: '🇦🇱', isRTL: false),
    LanguageModel(code: 'sv', name: 'Svenska', englishName: 'Swedish', flag: '🇸🇪', isRTL: false),
    LanguageModel(code: 'sw', name: 'Kiswahili', englishName: 'Swahili', flag: '🇰🇪', isRTL: false),
    LanguageModel(code: 'ta', name: 'தமிழ்', englishName: 'Tamil', flag: '🇮🇳', isRTL: false),
    LanguageModel(code: 'te', name: 'తెలుగు', englishName: 'Telugu', flag: '🇮🇳', isRTL: false),
    LanguageModel(code: 'th', name: 'ไทย', englishName: 'Thai', flag: '🇹🇭', isRTL: false),
    LanguageModel(code: 'tl', name: 'Tagalog', englishName: 'Tagalog', flag: '🇵🇭', isRTL: false),
    LanguageModel(code: 'tr', name: 'Türkçe', englishName: 'Turkish', flag: '🇹🇷', isRTL: false),
    LanguageModel(code: 'uk', name: 'Українська', englishName: 'Ukrainian', flag: '🇺🇦', isRTL: false),
    LanguageModel(code: 'ur', name: 'اردو', englishName: 'Urdu', flag: '🇵🇰', isRTL: true),
    LanguageModel(code: 'vi', name: 'Tiếng Việt', englishName: 'Vietnamese', flag: '🇻🇳', isRTL: false),
    LanguageModel(code: 'zh', name: '中文', englishName: 'Chinese', flag: '🇨🇳', isRTL: false),
  ];

  static LanguageModel getLanguageByCode(String code) {
    return languages.firstWhere(
      (lang) => lang.code == code,
      // Default to English if language code is not found
      orElse: () => languages.firstWhere((lang) => lang.code == 'en'),
    );
  }

  static Map<String, String> get languageMap =>
      {for (var lang in languages) lang.code: lang.name};
}