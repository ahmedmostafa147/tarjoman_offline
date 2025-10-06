import 'dart:async';
import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'storage_service.dart';

/// A service for handling on-device text translation and managing language models.
/// It depends on StorageService to persist the list of downloaded models.
class TranslationService {
  final StorageService _storageService;

  // Constructor for dependency injection.
  TranslationService(this._storageService);

  final OnDeviceTranslatorModelManager _modelManager =
      OnDeviceTranslatorModelManager();

  static const String _downloadedModelsKey = 'manually_tracked_models';

  final _modelsStreamController = StreamController<List<String>>.broadcast();

  // 2. Create a public getter for the stream for Cubits to listen to
  Stream<List<String>> get downloadedModelsStream =>
      _modelsStreamController.stream;

  // 3. Method to initially fetch and broadcast the models
  Future<void> initializeModelsStream() async {
    final models = await getDownloadedModels();
    _modelsStreamController.add(models);
  }

  Future<String> translateText({
    required String text,
    required String sourceLanguage,
    required String targetLanguage,
  }) async {
    final sourceLang = BCP47Code.fromRawValue(sourceLanguage);
    final targetLang = BCP47Code.fromRawValue(targetLanguage);

    if (sourceLang == null || targetLang == null) {
      throw Exception('Unsupported language code');
    }

    final onDeviceTranslator = OnDeviceTranslator(
      sourceLanguage: sourceLang,
      targetLanguage: targetLang,
    );

    try {
      final result = await onDeviceTranslator.translateText(text);
      return result;
    } catch (e) {
      log('Translation Service Error: $e');
      throw Exception('حدث خطأ أثناء الترجمة. يرجى المحاولة مرة أخرى.');
    } finally {
      onDeviceTranslator.close();
    }
  }

  Future<bool> isModelDownloaded(String languageCode) async {
    final trackedModels = await getDownloadedModels();
    return trackedModels.contains(languageCode);
  }

  /// Reads the list of downloaded models from StorageService.
  Future<List<String>> getDownloadedModels() async {
    return _storageService.loadStringList(_downloadedModelsKey);
  }

  /// Downloads a language model and adds it to the tracked list via StorageService.
  Future<bool> downloadModel(String languageCode) async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.none) {
      throw Exception('لا يوجد اتصال بالإنترنت لتنزيل حزمة اللغة.');
    }

    final success = await _modelManager.downloadModel(
      languageCode,
      isWifiRequired: false,
    );

    if (success) {
      final trackedModels = await getDownloadedModels();
      if (!trackedModels.contains(languageCode)) {
        trackedModels.add(languageCode);
        await _storageService.saveStringList(
          _downloadedModelsKey,
          trackedModels,
        );
        // 4. Broadcast the updated list to all listeners
        _modelsStreamController.add(trackedModels);
      }
    }
    return success;
  }

  Future<bool> deleteModel(String languageCode) async {
    final success = await _modelManager.deleteModel(languageCode);

    if (success) {
      final trackedModels = await getDownloadedModels();
      if (trackedModels.contains(languageCode)) {
        trackedModels.remove(languageCode);
        await _storageService.saveStringList(
          _downloadedModelsKey,
          trackedModels,
        );
        // 5. Broadcast the updated list to all listeners
        _modelsStreamController.add(trackedModels);
      }
    }
    return success;
  }

  void dispose() {
    _modelsStreamController.close();
  }
}
