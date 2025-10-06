// lib/core/constants/app_constants.dart

class AppConstants {
  static const String appName = 'Offline Translator';
  
  // Default languages for Text Translation
  static const String defaultSourceLanguage = 'en';
  static const String defaultTargetLanguage = 'ar';

  // Default languages for Voice Translation
  static const String defaultVoiceSourceLanguage = 'en'; // <-- إضافة جديدة
  static const String defaultVoiceTargetLanguage = 'ar'; // <-- إضافة جديدة
  
  // Storage Keys
  static const String sourceLanguageKey = 'source_language';
  static const String targetLanguageKey = 'target_language';
  static const String voiceSourceLanguageKey = 'voice_source_language'; // <-- إضافة جديدة
  static const String voiceTargetLanguageKey = 'voice_target_language'; // <-- إضافة جديدة
  static const String textHistoryKey = 'text_translation_history';
  
  // UI Constants
  static const double borderRadius = 12.0;
  static const double padding = 16.0;
  static const double iconSize = 24.0;
  
  // Animation Durations
  static const int shortAnimationDuration = 300;
  static const int longAnimationDuration = 600;
}