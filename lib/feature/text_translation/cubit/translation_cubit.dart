import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarjoman_offline/core/services/speech_to_text_service.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/models/translation_model.dart';
import '../../../core/services/storage_service.dart'; // Import StorageService
import '../../../core/services/translation_service.dart';

part 'translation_state.dart';

class TranslationCubit extends Cubit<TranslationState> {
  final TranslationService translationService;
  final StorageService storageService;
  final SpeechToTextService speechService;

  // Create a subscription variable
  late final StreamSubscription<List<String>> _modelsSubscription;

  TranslationCubit(
    this.translationService,
    this.storageService,
    this.speechService,
  ) : super(TranslationInitial()) {
    _initialize();
    // Subscribe to the stream from the service
    _modelsSubscription = translationService.downloadedModelsStream.listen((
      downloaded,
    ) {
      if (state is TranslationLoaded) {
        final currentState = state as TranslationLoaded;
        emit(currentState.copyWith(downloadedModels: downloaded));
      }
    });
  }
  Future<void> _initialize() async {
    // Load language preferences from StorageService
    final sourceLang = storageService.loadString(
      AppConstants.sourceLanguageKey,
      AppConstants.defaultSourceLanguage,
    );
    final targetLang = storageService.loadString(
      AppConstants.targetLanguageKey,
      AppConstants.defaultTargetLanguage,
    );

    final downloaded = await translationService.getDownloadedModels();
    // Load history from StorageService
    final history = storageService.loadTextHistory();

    emit(
      TranslationLoaded(
        sourceLanguage: sourceLang,
        targetLanguage: targetLang,
        translatedText: '',
        history: history,
        downloadedModels: downloaded,
        downloadingModels: [],
      ),
    );
  }

  Future<void> speak(String text, String languageCode) async {
    try {
      await speechService.speak(text, languageCode);
    } catch (e) {
      emit(TranslationError(" $e"));
    }
  }

  // The custom _loadHistory and _saveHistory methods are now REMOVED.

  Future<void> downloadLanguageModel(String languageCode) async {
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;

    emit(
      currentState.copyWith(
        downloadingModels: [...currentState.downloadingModels, languageCode],
      ),
    );

    try {
      final success = await translationService.downloadModel(languageCode);
      final downloaded = await translationService
          .getDownloadedModels(); // Refresh models list

      if (success) {
        emit(
          currentState.copyWith(
            downloadedModels: downloaded,
            downloadingModels: List.from(currentState.downloadingModels)
              ..remove(languageCode),
          ),
        );
      } else {
        emit(TranslationError('فشل تنزيل حزمة اللغة'));
        emit(
          currentState.copyWith(
            downloadingModels: List.from(currentState.downloadingModels)
              ..remove(languageCode),
          ),
        );
      }
    } catch (e) {
      emit(TranslationError(e.toString()));
      final downloaded = await translationService.getDownloadedModels();
      emit(
        currentState.copyWith(
          downloadedModels:
              downloaded, // Ensure models are up-to-date even on error
          downloadingModels: List.from(currentState.downloadingModels)
            ..remove(languageCode),
        ),
      );
    }
  }


  Future<void> translateText(String text) async {
    if (text.trim().isEmpty) {
      // Clear translation if input is empty
      if (state is TranslationLoaded) {
        emit((state as TranslationLoaded).copyWith(translatedText: ''));
      }
      return;
    }
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;


    try {
      final isSourceDownloaded = await translationService.isModelDownloaded(
        currentState.sourceLanguage,
      );
      final isTargetDownloaded = await translationService.isModelDownloaded(
        currentState.targetLanguage,
      );

      if (!isSourceDownloaded || !isTargetDownloaded) {
        emit(TranslationError('يجب تنزيل حزم اللغات أولاً.'));
        // Revert to previous loaded state by re-emitting it
        // This ensures the UI doesn't get stuck on an error state
        emit(currentState);
        return;
      }

      final translatedText = await translationService.translateText(
        text: text,
        sourceLanguage: currentState.sourceLanguage,
        targetLanguage: currentState.targetLanguage,
      );

      final translation = TranslationModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        sourceText: text,
        translatedText: translatedText,
        sourceLanguage: currentState.sourceLanguage,
        targetLanguage: currentState.targetLanguage,
        createdAt: DateTime.now(),
        type: TranslationType.text,
      );

      final newHistory = [translation, ...currentState.history];
      await storageService.saveTextHistory(newHistory);

      emit(
        currentState.copyWith(
          translatedText: translatedText,
          history: newHistory,
        ),
      );
    } catch (e) {
      emit(TranslationError(e.toString()));
      // Revert on error
      emit(currentState);
    }
  }

  void switchLanguages() {
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;

    final temp = currentState.sourceLanguage;
    final newSource = currentState.targetLanguage;
    final newTarget = temp;

    // Save language preferences using StorageService
    storageService.saveString(AppConstants.sourceLanguageKey, newSource);
    storageService.saveString(AppConstants.targetLanguageKey, newTarget);

    emit(
      currentState.copyWith(
        sourceLanguage: newSource,
        targetLanguage: newTarget,
        translatedText: '',
      ),
    );
  }

  void setSourceLanguage(String languageCode) {
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;
    if (currentState.sourceLanguage == languageCode) return;

    // Save preference using StorageService
    storageService.saveString(AppConstants.sourceLanguageKey, languageCode);
    emit(
      currentState.copyWith(sourceLanguage: languageCode, translatedText: ''),
    );
  }

  void setTargetLanguage(String languageCode) {
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;
    if (currentState.targetLanguage == languageCode) return;

    // Save preference using StorageService
    storageService.saveString(AppConstants.targetLanguageKey, languageCode);
    emit(
      currentState.copyWith(targetLanguage: languageCode, translatedText: ''),
    );
  }

  /// Clears only the in-memory history and updates the UI.
  /// The persistent storage is cleared by SettingsCubit.
  void clearHistory() {
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;
    // Clear the persistent storage via the service
    storageService.saveTextHistory([]);
    // Update the UI state
    emit(currentState.copyWith(history: []));
  }

  Future<void> refreshDownloadedModels() async {
    if (state is! TranslationLoaded) return;
    final currentState = state as TranslationLoaded;
    final downloaded = await translationService.getDownloadedModels();
    emit(currentState.copyWith(downloadedModels: downloaded));
  }

  @override
  Future<void> close() {
    // Cancel the subscription when the Cubit is closed
    _modelsSubscription.cancel();
    return super.close();
  }
}
