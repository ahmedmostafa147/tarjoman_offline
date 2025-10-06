import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_offline_ml/core/constants/supported_languages.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/services/translation_service.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final TranslationService _translationService;
  final StorageService _storageService;

  late final StreamSubscription<List<String>> _modelsSubscription;

  SettingsCubit(this._translationService, this._storageService)
    : super(SettingsInitial()) {
    loadDownloadedModels();
    _modelsSubscription = _translationService.downloadedModelsStream.listen((
      models,
    ) {
      if (state is SettingsLoaded) {
        emit((state as SettingsLoaded).copyWith(downloadedModels: models));
      }
    });
  }

  Future<void> loadDownloadedModels() async {
    emit(SettingsLoading());
    try {
      final models = await _translationService.getDownloadedModels();
      emit(
        SettingsLoaded(
          allAvailableModels: SupportedLanguages.languageMap,
          downloadedModels: models,
        ),
      );
    } catch (e) {
      emit(SettingsError('Failed to load models: $e'));
    }
  }

  Future<void> downloadModel(String languageCode) async {
    // ... (method remains the same, but we will simplify it)
    if (state is! SettingsLoaded) return;
    final currentState = state as SettingsLoaded;
    emit(
      currentState.copyWith(
        modelsInProgress: {...currentState.modelsInProgress, languageCode},
      ),
    );
    try {
      await _translationService.downloadModel(languageCode);
      // The stream will automatically update the state, so no manual refresh needed here.
    } catch (e) {
      emit(SettingsError('Error downloading model: $e'));
    } finally {
      // We still need to remove the "in progress" indicator
      final finalState = state as SettingsLoaded;
      emit(
        finalState.copyWith(
          modelsInProgress: {...finalState.modelsInProgress}
            ..remove(languageCode),
        ),
      );
    }
  }

  Future<void> deleteModel(String languageCode) async {
    // ... (logic is similar to downloadModel)
    if (state is! SettingsLoaded) return;
    final currentState = state as SettingsLoaded;
    emit(
      currentState.copyWith(
        modelsInProgress: {...currentState.modelsInProgress, languageCode},
      ),
    );
    try {
      await _translationService.deleteModel(languageCode);
    } catch (e) {
      emit(SettingsError('Error deleting model: $e'));
    } finally {
      final finalState = state as SettingsLoaded;
      emit(
        finalState.copyWith(
          modelsInProgress: {...finalState.modelsInProgress}
            ..remove(languageCode),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _modelsSubscription.cancel();
    return super.close();
  }
}
