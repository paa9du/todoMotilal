import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/dynamic_theme_builder.dart';
import '../../../data/models/app_config_model.dart';
import 'theme_state.dart';

/// Cubit for managing theme state
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(const ThemeState());

  /// Initialize theme from config
  void initializeTheme(ThemeConfigModel config) {
    final lightTheme = DynamicThemeBuilder.buildLightTheme(config.lightTheme);
    final darkTheme = DynamicThemeBuilder.buildDarkTheme(config.darkTheme);
    
    final initialMode = config.themeMode == 'dark' 
        ? ThemeMode.dark 
        : ThemeMode.light;

    emit(ThemeState(
      themeMode: initialMode,
      lightTheme: lightTheme,
      darkTheme: darkTheme,
    ));
  }

  /// Toggle between light and dark mode
  void toggleTheme() {
    final newMode = state.themeMode == ThemeMode.light 
        ? ThemeMode.dark 
        : ThemeMode.light;
    emit(state.copyWith(themeMode: newMode));
  }

  /// Set specific theme mode
  void setThemeMode(ThemeMode mode) {
    emit(state.copyWith(themeMode: mode));
  }

  /// Update theme colors dynamically
  void updateThemeColors(ThemeColors lightColors, ThemeColors darkColors) {
    final lightTheme = DynamicThemeBuilder.buildLightTheme(lightColors);
    final darkTheme = DynamicThemeBuilder.buildDarkTheme(darkColors);
    
    emit(state.copyWith(
      lightTheme: lightTheme,
      darkTheme: darkTheme,
    ));
  }
}
