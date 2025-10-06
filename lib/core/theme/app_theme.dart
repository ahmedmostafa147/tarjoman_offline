import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Defines the light theme for the application.
class AppThemeLight {
  // --- Core Colors ---
  static const _primaryColor = Color(0xFF00639B);
  static const _backgroundColor = Color(0xFFF0F2F5); // Off-white for less glare

  // --- Common Shapes ---
  static const _appBarShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      bottom: Radius.circular(25), // Rounded bottom corners for the AppBar
    ),
  );
  static final _cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  );

  /// Getter for the complete light theme data.
  static ThemeData get themeData {
    return ThemeData(
      fontFamily: 'Cairo',
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: _primaryColor,
      scaffoldBackgroundColor: _backgroundColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        brightness: Brightness.light,
        background: _backgroundColor,
      ),
      appBarTheme: _appBarTheme,
      cardTheme: _cardTheme,
      elevatedButtonTheme: _buttonTheme,
    );
  }

  /// AppBar theme with the premium rounded shape.
  static const _appBarTheme = AppBarTheme(
    elevation: 2,
    shadowColor: Colors.black26,
    backgroundColor: Colors.white,
    foregroundColor: Colors.black87,
    centerTitle: true,
    shape: _appBarShape, // Applying the rounded shape
    titleTextStyle: TextStyle(
      fontSize: 21,
      fontFamily: 'Cairo',
      color: Colors.black87,
      fontWeight: FontWeight.bold,
    ),
    systemOverlayStyle: SystemUiOverlayStyle.dark, // For light AppBar
  );

  /// Card theme with rounded corners.
  static final _cardTheme = CardThemeData(
    elevation: 1,
    clipBehavior: Clip.antiAlias,
    shape: _cardShape,
    color: Colors.white,
  );

  /// Button theme with rounded corners.
  static final _buttonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    ),
  );
}

/// Defines the dark theme for the application.
class AppThemeDark {
  // --- Core Colors ---
  static const _primaryColor = Color(0xFF59C0FF);
  static const _backgroundColor = Color(0xFF121212);
  static const _surfaceColor = Color(0xFF1E1E1E);

  // --- Common Shapes (reusing from light theme for consistency) ---
  static const _appBarShape = AppThemeLight._appBarShape;
  static final _cardShape = AppThemeLight._cardShape;

  /// Getter for the complete dark theme data.
  static ThemeData get themeData {
    return ThemeData(
      fontFamily: 'Cairo',
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: _primaryColor,
      scaffoldBackgroundColor: _backgroundColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        brightness: Brightness.dark,
        background: _backgroundColor,
        surface: _surfaceColor,
      ),
      appBarTheme: _appBarTheme,
      cardTheme: _cardTheme,
      elevatedButtonTheme: _buttonTheme,
    );
  }

  /// AppBar theme with the premium rounded shape for dark mode.
  static const _appBarTheme = AppBarTheme(
    elevation: 2,
    shadowColor: Colors.black54,
    backgroundColor: _surfaceColor,
    foregroundColor: Colors.white,
    centerTitle: true,
    shape: _appBarShape, // Applying the same rounded shape
    titleTextStyle: TextStyle(
      fontSize: 21,
      fontFamily: 'Cairo',
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
    systemOverlayStyle: SystemUiOverlayStyle.light, // For dark AppBar
  );

  /// Card theme for dark mode.
  static final _cardTheme = CardThemeData(
    elevation: 1,
    clipBehavior: Clip.antiAlias,
    shape: _cardShape,
    color: _surfaceColor,
  );

  /// Button theme (can be shared or customized for dark mode).
  static final _buttonTheme = AppThemeLight._buttonTheme;
}

