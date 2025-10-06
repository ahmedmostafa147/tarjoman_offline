// lib/core/services/speech_to_text_service.dart
import 'dart:developer';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vosk_flutter_2/vosk_flutter_2.dart';

class SpeechToTextService {
  final FlutterTts _tts = FlutterTts();
  final VoskFlutterPlugin _vosk = VoskFlutterPlugin.instance();

  Model? _model;
  Recognizer? recognizer;
  SpeechService? _speechService;

  bool _isServiceReady = false;
  bool _isListening = false;
  bool get isListening => _isListening;

  Future<void> initialize() async {
    if (_isServiceReady) return;
    log('[VoskService] Initializing...');

    try {
      final hasPermission = await _requestPermission();
      if (!hasPermission) throw Exception('Microphone permission denied.');

      // --- هذا هو التغيير الرئيسي ---
      // 1. استخدام ModelLoader لتحميل وفك ضغط النموذج من الـ assets
      final modelLoader = ModelLoader();
      final modelPath = await modelLoader.loadFromAssets(
        'assets/model/vosk-model-ar-mgb2-0.4.zip',
      );
      log('[VoskService] Model unzipped to temporary path: $modelPath');

      // 2. استخدام المسار المؤقت لإنشاء النموذج
      _model = await _vosk.createModel(modelPath);
      // -----------------------------

      recognizer = await _vosk.createRecognizer(
        model: _model!,
        sampleRate: 16000,
      );
      _speechService = await _vosk.initSpeechService(recognizer!);

      _isServiceReady = true;
      log('[VoskService] Initialization complete. Service is READY.');
    } catch (e) {
      log('[VoskService] Initialization FAILED: ${e.toString()}');
    }
  }

  void startListening({
    required Function(String text) onResult,
    required Function() onListeningStatusChanged,
    required Function(String error) onError,
  }) {
    if (!_isServiceReady) {
      const errorMsg = 'Vosk service is not ready.';
      log('[VoskService] $errorMsg');
      onError(errorMsg);
      return;
    }
    if (_isListening) return;

    log('[VoskService] Starting speech stream...');
    _isListening = true;
    onListeningStatusChanged();

    _speechService
        ?.start()
        .then((_) {
          _speechService?.onResult().listen((result) {
            if (result.isNotEmpty) {
              log('[VoskService] Final result received: "$result"');
              onResult(result);
            }
          });
        })
        .catchError((e) {
          log('[VoskService] Error starting speech stream: $e');
          onError(e.toString());
          _isListening = false;
          onListeningStatusChanged();
        });
  }

  void stopListening() {
    if (!_isListening) return;
    log('[VoskService] Stopping speech stream.');
    _speechService?.stop();
    _isListening = false;
  }

  Future<bool> _requestPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<void> speak(String text, String languageCode) async {
    await _tts.setLanguage(languageCode);
    await _tts.speak(text);
  }
}
