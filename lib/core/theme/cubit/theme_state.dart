part of 'theme_cubit.dart';

class ThemeState {
  final ThemeMode themeMode;

  const ThemeState(this.themeMode);

  ThemeData get themeData => AppThemeLight.themeData;
  ThemeData get darkThemeData => AppThemeDark.themeData;
}
  