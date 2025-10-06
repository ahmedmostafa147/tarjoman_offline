// lib/core/services/speech_to_text_service.dart

import 'dart:developer';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();
  bool _isInitialized = false;

  /// Initializes the STT service without requesting permissions.
  /// Returns available locales if successful.
  Future<List<stt.LocaleName>> initialize() async {
    // Initialize only once
    if (_isInitialized) {
      return await _speech.locales();
    }

    final isAvailable = await _speech.initialize(
      onStatus: (status) => log('[STT Status]: $status'),
      onError: (error) => log('[STT Error]: $error'),
    );

    if (isAvailable) {
      _isInitialized = true;
      return await _speech.locales();
    }
    return [];
  }

  /// Starts listening for speech after ensuring permission is granted.
  Future<void> startListening({
    required String localeId,
    required Function(String text) onResult,
    required Function() onListeningStatusChanged,
  }) async {
    final hasPermission = await _requestPermission();
    if (!hasPermission || !_speech.isAvailable || _speech.isListening) {
      return;
    }

    _speech.listen(
      localeId: localeId,
      onResult: (result) {
        if (result.finalResult) {
          onResult(result.recognizedWords);
        }
      },
    );
    onListeningStatusChanged();
  }

  /// Stops the listening process.
  void stopListening() {
    if (_speech.isListening) {
      _speech.stop();
    }
  }

  bool get isListening => _speech.isListening;

  Future<void> speak(String text, String languageCode) async {
    await _tts.setLanguage(languageCode);
    await _tts.speak(text);
  }

  Future<bool> hasArabicVoice() async {
    final voices = await _tts.getVoices;
    return voices.any((v) => v.toString().toLowerCase().contains("ar"));
  }

  Future<bool> _requestPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }
}
