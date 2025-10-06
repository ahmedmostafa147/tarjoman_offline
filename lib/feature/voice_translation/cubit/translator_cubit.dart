// lib/feature/voice_translation/cubit/translator_cubit.dart
import 'dart:async';
import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarjoman_offline/core/constants/app_constants.dart';
import 'package:tarjoman_offline/core/services/speech_to_text_service.dart';
import 'package:tarjoman_offline/core/services/storage_service.dart';
import 'package:tarjoman_offline/core/services/translation_service.dart';

part 'translator_state.dart';

class TranslatorCubit extends Cubit<TranslatorState> {
  final TranslationService _translationService;
  final StorageService _storageService;
  final SpeechToTextService _speechService;

  late final StreamSubscription<List<String>> _modelsSubscription;

  TranslatorCubit(
    this._translationService,
    this._storageService,
    this._speechService,
  ) : super(const TranslatorState()) {
    _initialize();
    _modelsSubscription = _translationService.downloadedModelsStream.listen((
      models,
    ) {
      emit(state.copyWith(downloadedModels: models));
    });
  }

  Future<void> _initialize() async {
    log('[TranslatorCubit] Initializing...');
    _speechService.initialize();

    final sourceLang = _storageService.loadString(
      AppConstants.voiceSourceLanguageKey,
      AppConstants.defaultVoiceSourceLanguage,
    );
    final targetLang = _storageService.loadString(
      AppConstants.voiceTargetLanguageKey,
      AppConstants.defaultVoiceTargetLanguage,
    );
    final downloaded = await _translationService.getDownloadedModels();

    emit(
      state.copyWith(
        sourceLanguage: sourceLang,
        targetLanguage: targetLang,
        downloadedModels: downloaded,
      ),
    );
    log('[TranslatorCubit] Initialization complete.');
  }

  void toggleListening() {
    if (state.isListening) {
      _speechService.stopListening();

      _translateAndSpeak(state.originalText);

      emit(state.copyWith(isListening: false));
    } else {
      emit(
        state.copyWith(isListening: true, originalText: '', translatedText: ''),
      );

      _speechService.startListening(
        onResult: (text) {
          if (text.isNotEmpty) {
            emit(state.copyWith(originalText: text, isListening: false));
            _translateAndSpeak(text);
          }
        },
        onListeningStatusChanged: () {
          if (state.isListening != _speechService.isListening) {
            emit(state.copyWith(isListening: _speechService.isListening));
          }
        },
        onError: (error) {
          emit(state.copyWith(isListening: false));
        },
      );
    }
  }

  Future<void> _translateAndSpeak(String text) async {
    if (text.isEmpty) return;
    try {
      final translated = await _translationService.translateText(
        text: text,
        sourceLanguage: state.sourceLanguage,
        targetLanguage: state.targetLanguage,
      );
      emit(state.copyWith(translatedText: translated));
      await _speechService.speak(translated, state.targetLanguage);
    } catch (e) {
      emit(state.copyWith(translatedText: "Error: ${e.toString()}"));
    }
  }

  // ... باقي الدوال تبقى كما هي (setSourceLanguage, setTargetLanguage, etc.)
  void setSourceLanguage(String code) {
    _storageService.saveString(AppConstants.voiceSourceLanguageKey, code);
    emit(
      state.copyWith(
        sourceLanguage: code,
        originalText: '',
        translatedText: '',
      ),
    );
  }

  void setTargetLanguage(String code) {
    _storageService.saveString(AppConstants.voiceTargetLanguageKey, code);
    emit(
      state.copyWith(
        targetLanguage: code,
        originalText: '',
        translatedText: '',
      ),
    );
  }

  void switchLanguages() {
    final temp = state.sourceLanguage;
    setSourceLanguage(state.targetLanguage);
    setTargetLanguage(temp);
  }

  @override
  Future<void> close() {
    _modelsSubscription.cancel();
    return super.close();
  }
}
