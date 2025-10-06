import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import '../models/translation_model.dart';

/// A service for managing data persistence using SharedPreferences.
/// It's designed as a self-contained singleton managed by get_it.
class StorageService {
  late final SharedPreferences _prefs;

  /// Initializes the service by getting the SharedPreferences instance.
  /// This MUST be called before any other methods are used.
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // --- Text History ---
  List<TranslationModel> loadTextHistory() {
    return _loadHistoryGeneric(
        AppConstants.textHistoryKey, (json) => TranslationModel.fromJson(json));
  }
   Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  /// Loads a string value from local storage.
  /// Returns [defaultValue] if the key is not found.
  String loadString(String key, String defaultValue) {
    return _prefs.getString(key) ?? defaultValue;
  }

  Future<void> saveTextHistory(List<TranslationModel> history) async {
    await _saveHistoryGeneric(AppConstants.textHistoryKey, history);
  }



  /// Clears the history for all categories (text, OCR, and voice).
  Future<void> clearAllHistory() async {
    await Future.wait([
      _prefs.remove(AppConstants.textHistoryKey),
     
    ]);
  }

  // --- Generic Helper Methods ---

  List<T> _loadHistoryGeneric<T>(
      String key, T Function(Map<String, dynamic>) fromJson) {
    final historyJson = _prefs.getStringList(key);
    if (historyJson == null) return [];
    try {
      return historyJson
          .map((e) => fromJson(jsonDecode(e) as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // If history is corrupted, return an empty list
      return [];
    }
  }

  Future<void> _saveHistoryGeneric<T>(String key, List<T> history) async {
    final historyJson =
        history.map((e) => jsonEncode((e as dynamic).toJson())).toList();
    await _prefs.setStringList(key, historyJson);
  }
  /// Saves an integer value to local storage.
  Future<void> saveInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  /// Loads an integer value from local storage.
  /// Returns null if the key is not found.
  int? loadInt(String key) {
    return _prefs.getInt(key);
  }
  
  /// Saves a list of strings to local storage.
  Future<void> saveStringList(String key, List<String> value) async {
    await _prefs.setStringList(key, value);
  }

  /// Loads a list of strings from local storage.
  /// Returns an empty list if the key is not found.
  List<String> loadStringList(String key) {
    return _prefs.getStringList(key) ?? [];
  }
}