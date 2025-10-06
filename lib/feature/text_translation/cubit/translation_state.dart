// lib/feature/text_translation/cubit/translation_state.dart

part of 'translation_cubit.dart';

abstract class TranslationState {}

class TranslationInitial extends TranslationState {}

class TranslationLoaded extends TranslationState {
  final String sourceLanguage;
  final String targetLanguage;
  final String translatedText;
  final List<TranslationModel> history;
  final List<String> downloadedModels;
  final List<String> downloadingModels;

  TranslationLoaded({
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.translatedText,
    required this.history,
    required this.downloadedModels,
    required this.downloadingModels,
  });

  TranslationLoaded copyWith({
    String? sourceLanguage,
    String? targetLanguage,
    String? translatedText,
    List<TranslationModel>? history,
    List<String>? downloadedModels,
    List<String>? downloadingModels,
  }) {
    return TranslationLoaded(
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      translatedText: translatedText ?? this.translatedText,
      history: history ?? this.history,
      downloadedModels: downloadedModels ?? this.downloadedModels,
      downloadingModels: downloadingModels ?? this.downloadingModels,
    );
  }
}

class TranslationError extends TranslationState {
  final String message;
  TranslationError(this.message);
}
