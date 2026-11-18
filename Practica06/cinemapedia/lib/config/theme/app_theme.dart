import 'package:flutter/material.dart';

class AppTheme {
  static const Color obsidianBg = Color(0xFF0A0D14);
  static const Color slateSurface = Color(0xFF131824);
  static const Color slateCard = Color(0xFF1B2233);
  static const Color crimsonAccent = Color(0xFFFF2E54);
  static const Color starGold = Color(0xFFFBBF24);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);

  ThemeData getTheme() {
    const colorScheme = ColorScheme.dark(
      primary: crimsonAccent,
      onPrimary: Colors.white,
      secondary: Color(0xFF2B354B),
      onSecondary: textPrimary,
      surface: slateSurface,
      onSurface: textPrimary,
      surfaceContainerHighest: slateCard,
      outline: Color(0xFF2E384D),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: obsidianBg,
      canvasColor: obsidianBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: obsidianBg,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: slateSurface,
        surfaceTintColor: Colors.transparent,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: slateCard,
        labelStyle: const TextStyle(color: textPrimary, fontSize: 12),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: crimsonAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
          height: 1.4,
        ),
      ),
    );
  }
}
