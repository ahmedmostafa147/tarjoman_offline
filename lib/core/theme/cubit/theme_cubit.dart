import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_offline_ml/core/services/storage_service.dart';
import '../app_theme.dart';

part 'theme_state.dart';

const String _themePrefKey = 'app_theme_mode';

class ThemeCubit extends Cubit<ThemeState> {
  final StorageService _storageService;

  ThemeCubit(this._storageService) : super(const ThemeState(ThemeMode.system)) {
    _loadTheme();
  }

  void _loadTheme() {
    final themeIndex = _storageService.loadInt(_themePrefKey);
    if (themeIndex != null && themeIndex < ThemeMode.values.length) {
      final themeMode = ThemeMode.values[themeIndex];
      emit(ThemeState(themeMode));
    }
  }

  Future<void> changeTheme(ThemeMode themeMode) async {
    await _storageService.saveInt(_themePrefKey, themeMode.index);
    emit(ThemeState(themeMode));
  }
}
