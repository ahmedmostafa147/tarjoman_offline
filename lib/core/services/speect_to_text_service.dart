// lib/core/services/speech_to_text_service.dart

import 'dart:developer';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  /// Initializes the STT service and returns available locales.
  Future<List<stt.LocaleName>> initialize() async {
    final hasPermission = await _requestPermission();
    if (!hasPermission) return [];

    final isAvailable = await _speech.initialize(
      onStatus: (status) => log('[STT Status]: $status'),
      onError: (error) => log('[STT Error]: $error'),
    );
    if (isAvailable) {
      return await _speech.locales();
    }
    return [];
  }

  /// Starts listening for speech.
  /// The result is passed through the onResult callback.
  void startListening({
    required String localeId,
    required Function(String text) onResult,
  }) {
    if (_speech.isAvailable && !_speech.isListening) {
      _speech.listen(
        localeId: localeId,
        onResult: (result) {
          if (result.finalResult) {
            onResult(result.recognizedWords);
          }
        },
      );
    }
  }

  /// Stops the listening process.
  void stopListening() {
    if (_speech.isListening) {
      _speech.stop();
    }
  }
  
  bool get isListening => _speech.isListening;

  /// Speaks the given text in the specified language.
  Future<void> speak(String text, String languageCode) async {
    await _tts.setLanguage(languageCode);
    await _tts.speak(text);
  }
  
  /// Checks if an Arabic voice is available for TTS.
  Future<bool> hasArabicVoice() async {
    final voices = await _tts.getVoices;
    return voices.any((v) => v.toString().toLowerCase().contains("ar"));
  }

  /// Requests microphone permission.
  Future<bool> _requestPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }
}