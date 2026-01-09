import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// States for ThemeCubit
class ThemeState extends Equatable {
  final ThemeMode themeMode;
  final ThemeData? lightTheme;
  final ThemeData? darkTheme;

  const ThemeState({
    this.themeMode = ThemeMode.light,
    this.lightTheme,
    this.darkTheme,
  });

  ThemeState copyWith({
    ThemeMode? themeMode,
    ThemeData? lightTheme,
    ThemeData? darkTheme,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      lightTheme: lightTheme ?? this.lightTheme,
      darkTheme: darkTheme ?? this.darkTheme,
    );
  }

  /// Get the current theme based on mode
  ThemeData get currentTheme {
    switch (themeMode) {
      case ThemeMode.dark:
        return darkTheme ?? ThemeData.dark();
      case ThemeMode.light:
      default:
        return lightTheme ?? ThemeData.light();
    }
  }

  /// Check if dark mode is enabled
  bool get isDarkMode => themeMode == ThemeMode.dark;

  @override
  List<Object?> get props => [themeMode, lightTheme, darkTheme];
}
