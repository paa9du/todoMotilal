import 'package:flutter/material.dart';
import '../../data/models/app_config_model.dart';
import '../utils/helpers.dart';

/// Dynamic theme builder that creates ThemeData from config
class DynamicThemeBuilder {
  /// Build ThemeData from ThemeColors configuration
  static ThemeData buildTheme(ThemeColors colors, Brightness brightness) {
    final primaryColor = ColorUtils.fromHex(colors.primaryColor);
    final secondaryColor = ColorUtils.fromHex(colors.secondaryColor);
    final backgroundColor = ColorUtils.fromHex(colors.backgroundColor);
    final surfaceColor = ColorUtils.fromHex(colors.surfaceColor);
    final errorColor = ColorUtils.fromHex(colors.errorColor);
    final onPrimaryColor = ColorUtils.fromHex(colors.onPrimaryColor);
    final onSecondaryColor = ColorUtils.fromHex(colors.onSecondaryColor);
    final onBackgroundColor = ColorUtils.fromHex(colors.onBackgroundColor);
    final onSurfaceColor = ColorUtils.fromHex(colors.onSurfaceColor);

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: primaryColor,
      onPrimary: onPrimaryColor,
      secondary: secondaryColor,
      onSecondary: onSecondaryColor,
      error: errorColor,
      onError: Colors.white,
      surface: surfaceColor,
      onSurface: onSurfaceColor,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundColor,

      // AppBar Theme
      appBarTheme: AppBarTheme(
        elevation: 0,
        backgroundColor: surfaceColor,
        foregroundColor: onSurfaceColor,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: onSurfaceColor,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: onSurfaceColor),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        elevation: 2,
        color: surfaceColor,
        shadowColor: brightness == Brightness.dark
            ? Colors.black45
            : Colors.grey.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: onPrimaryColor,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: BorderSide(color: primaryColor),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: onPrimaryColor,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.dark
            ? surfaceColor
            : backgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: onSurfaceColor.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: TextStyle(color: onSurfaceColor.withOpacity(0.5)),
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: surfaceColor,
        selectedColor: primaryColor.withOpacity(0.2),
        labelStyle: TextStyle(color: onSurfaceColor),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: onSurfaceColor.withOpacity(0.6),
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor,
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),

      // Snackbar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: brightness == Brightness.dark
            ? surfaceColor
            : onBackgroundColor,
        contentTextStyle: TextStyle(
          color: brightness == Brightness.dark
              ? onSurfaceColor
              : backgroundColor,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryColor;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(onPrimaryColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),

      // Switch Theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryColor;
          }
          return onSurfaceColor.withOpacity(0.5);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primaryColor.withOpacity(0.3);
          }
          return onSurfaceColor.withOpacity(0.2);
        }),
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: onSurfaceColor.withOpacity(0.1),
        thickness: 1,
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primaryColor,
        circularTrackColor: primaryColor.withOpacity(0.2),
        linearTrackColor: primaryColor.withOpacity(0.2),
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: TextStyle(
          color: onBackgroundColor,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: TextStyle(
          color: onBackgroundColor,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: TextStyle(
          color: onBackgroundColor,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: TextStyle(
          color: onBackgroundColor,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: TextStyle(
          color: onBackgroundColor,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: TextStyle(
          color: onBackgroundColor,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: onSurfaceColor,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: onSurfaceColor,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyle(
          color: onSurfaceColor,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(color: onSurfaceColor),
        bodyMedium: TextStyle(color: onSurfaceColor),
        bodySmall: TextStyle(color: onSurfaceColor.withOpacity(0.7)),
        labelLarge: TextStyle(
          color: onSurfaceColor,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: TextStyle(color: onSurfaceColor),
        labelSmall: TextStyle(color: onSurfaceColor.withOpacity(0.7)),
      ),
    );
  }

  /// Build light theme from config
  static ThemeData buildLightTheme(ThemeColors colors) {
    return buildTheme(colors, Brightness.light);
  }

  /// Build dark theme from config
  static ThemeData buildDarkTheme(ThemeColors colors) {
    return buildTheme(colors, Brightness.dark);
  }
}
