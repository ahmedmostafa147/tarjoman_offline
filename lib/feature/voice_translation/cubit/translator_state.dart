// lib/feature/translator/cubit/translator_state.dart

part of 'translator_cubit.dart';

enum TranslatorStatus { idle, loading, success, error }

class TranslatorState extends Equatable {
  final TranslatorStatus status;
  final String sourceLanguage;
  final String targetLanguage;
  final List<String> downloadedModels;
  final String originalText;
  final String translatedText;
  final bool isListening;

  const TranslatorState({
    this.status = TranslatorStatus.idle,
    this.sourceLanguage = '',
    this.targetLanguage = '',
    this.downloadedModels = const [],
    this.originalText = '',
    this.translatedText = '',
    this.isListening = false,
  });

  TranslatorState copyWith({
    TranslatorStatus? status,
    String? sourceLanguage,
    String? targetLanguage,
    List<String>? downloadedModels,
    String? originalText,
    String? translatedText,
    bool? isListening,
  }) {
    return TranslatorState(
      status: status ?? this.status,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      downloadedModels: downloadedModels ?? this.downloadedModels,
      originalText: originalText ?? this.originalText,
      translatedText: translatedText ?? this.translatedText,
      isListening: isListening ?? this.isListening,
    );
  }

  @override
  List<Object> get props => [
        status,
        sourceLanguage,
        targetLanguage,
        downloadedModels,
        originalText,
        translatedText,
        isListening,
      ];
}