//
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter/material.dart';

abstract class AppTheme {}

class AppThemeLight extends AppTheme {
  // 1. Color Palette defined from the Clinical Precision design system
  static const Color _surface = Color(0xFFF7F9FB);
  static const Color _onSurface = Color(0xFF191C1E);
  static const Color _onSurfaceVariant = Color(0xFF45464D);
  static const Color _primary = Color(0xFF000000); // Deep Navy equivalent
  static const Color _onPrimary = Color(0xFFFFFFFF);
  static const Color _secondary = Color(0xFF0058BE); // Surgical Blue
  static const Color _onSecondary = Color(0xFFFFFFFF);
  static const Color _error = Color(0xFFBA1A1A);
  static const Color _onError = Color(0xFFFFFFFF);
  static const Color _outline = Color(0xFF76777D);
  static const Color _outlineVariant = Color(0xFFC6C6CD);
  static const Color _surfaceContainerLow = Color(0xFFF2F4F6);

  // 2. Spacing & Radius Tokens
  static const double _radiusDefault = 4; // 0.25rem mapped to px
  // static const double _radiusFull = 9999;

  // 3. Text Theme definitions using Hanken Grotesk and Geist
  static TextTheme _buildTextTheme() {
    return const TextTheme(
      // display-lg
      displayLarge: TextStyle(
        fontFamily: 'Hanken Grotesk',
        fontSize: 48,
        fontWeight: FontWeight.w700,
        height: 56.0 / 48.0,
        letterSpacing: -0.02 * 48.0,
        color: _onSurface,
      ),
      // headline-lg
      headlineLarge: TextStyle(
        fontFamily: 'Hanken Grotesk',
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 40.0 / 32.0,
        letterSpacing: -0.01 * 32.0,
        color: _primary,
      ),
      // headline-md
      headlineMedium: TextStyle(
        fontFamily: 'Hanken Grotesk',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 32.0 / 24.0,
        color: _primary,
      ),
      // body-lg
      bodyLarge: TextStyle(
        fontFamily: 'Hanken Grotesk',
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 28.0 / 18.0,
        color: _onSurfaceVariant,
      ),
      // body-md
      bodyMedium: TextStyle(
        fontFamily: 'Hanken Grotesk',
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24.0 / 16.0,
        color: _onSurfaceVariant,
      ),
      // label-md (Mapped to labelLarge in Flutter for primary buttons/tabs)
      labelLarge: TextStyle(
        fontFamily: 'Geist',
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 20.0 / 14.0,
        letterSpacing: 0.02 * 14.0,
      ),
      // label-sm
      labelSmall: TextStyle(
        fontFamily: 'Geist',
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16.0 / 12.0,
        letterSpacing: 0.05 * 12.0,
      ),
    );
  }

  // 4. Main Light Theme Data
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: _surface,
      colorScheme: const ColorScheme.light(
        primary: _primary,
        onPrimary: _onPrimary,
        secondary: _secondary,
        onSecondary: _onSecondary,
        surface: _surface,
        onSurface: _onSurface,
        onSurfaceVariant: _onSurfaceVariant,
        error: _error,
        onError: _onError,
        outline: _outline,
        outlineVariant: _outlineVariant,
      ),
      textTheme: _buildTextTheme(),

      // Component Theme: App Bar
      appBarTheme: const AppBarTheme(
        backgroundColor: _surface,
        foregroundColor: _onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        shape: Border(
          bottom: BorderSide(color: _outlineVariant, width: 1),
        ),
        iconTheme: IconThemeData(color: _onSurfaceVariant),
      ),

      // Component Theme: Cards (Level 1 Surface)
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radiusDefault),
          side: const BorderSide(color: _outlineVariant, width: 1),
        ),
      ),

      // Component Theme: Primary Buttons (CTA)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primary,
          foregroundColor: _onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          textStyle: _buildTextTheme().labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusDefault),
          ),
        ),
      ),

      // Component Theme: Secondary Buttons
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _secondary,
          side: const BorderSide(color: _secondary, width: 1),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          textStyle: _buildTextTheme().labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusDefault),
          ),
        ),
      ),

      // Component Theme: Input Fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        labelStyle: _buildTextTheme().labelLarge?.copyWith(
          color: _onSurfaceVariant,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusDefault),
          borderSide: const BorderSide(color: _outlineVariant, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusDefault),
          borderSide: const BorderSide(color: _secondary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radiusDefault),
          borderSide: const BorderSide(color: _error, width: 1),
        ),
      ),

      // Component Theme: Bottom Navigation Bar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _surface,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _secondary,
        unselectedItemColor: _onSurfaceVariant,
        selectedLabelStyle: _buildTextTheme().labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: _buildTextTheme().labelSmall,
      ),

      // Component Theme: Chips / Tags
      chipTheme: ChipThemeData(
        backgroundColor: _surfaceContainerLow,
        labelStyle: _buildTextTheme().labelSmall?.copyWith(
          color: _onSurfaceVariant,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radiusDefault),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }
}

class AppThemeDark extends AppTheme {
  // 1. Color Palette Tokens (Hex converted to ARGB)
  static const Color _background = Color(0xFF0B1326);
  static const Color _surface = Color(0xFF0B1326);
  static const Color _surfaceContainer = Color(0xFF171F33);
  static const Color _surfaceContainerHigh = Color(0xFF222A3D);
  static const Color _onSurface = Color(0xFFDAE2FD);
  static const Color _onSurfaceVariant = Color(0xFFBDC8D1);

  static const Color _primary = Color(0xFF8ED5FF);
  static const Color _onPrimary = Color(0xFF00354A);
  static const Color _primaryContainer = Color(0xFF38BDF8);
  static const Color _onPrimaryContainer = Color(0xFF004965);

  static const Color _secondary = Color(0xFFB9C8DE);
  static const Color _onSecondary = Color(0xFF233143);

  static const Color _tertiary = Color(0xFFFFC176);
  static const Color _onTertiary = Color(0xFF472A00);

  static const Color _error = Color(0xFFFFB4AB);
  static const Color _onError = Color(0xFF690005);

  static const Color _outline = Color(0xFF87929A);
  static const Color _outlineVariant = Color(0xFF3E484F);

  // 2. Shape Tokens
  static const double _radiusSmall = 4; // Components (Buttons, Inputs)
  static const double _radiusLarge = 8; // Structural (Cards, Modals)

  // 3. Text Theme utilizing Inter and JetBrains Mono
  static TextTheme _buildTextTheme() {
    return const TextTheme(
      // display-lg
      displayLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 48,
        fontWeight: FontWeight.w700,
        height: 56.0 / 48.0,
        letterSpacing: -0.02 * 48.0,
        color: _primary,
      ),
      // headline-lg
      headlineLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 40.0 / 32.0,
        letterSpacing: -0.01 * 32.0,
        color: _onSurface,
      ),
      // headline-md
      headlineMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 32.0 / 24.0,
        color: _onSurface,
      ),
      // body-lg
      bodyLarge: TextStyle(
        fontFamily: 'Inter',
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 28.0 / 18.0,
        color: _onSurfaceVariant,
      ),
      // body-md
      bodyMedium: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24.0 / 16.0,
        color: _onSurfaceVariant,
      ),
      // body-sm
      bodySmall: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20.0 / 14.0,
        color: _onSurfaceVariant,
      ),
      // label-md (Mapped to labelLarge in Flutter for primary buttons/tabs)
      labelLarge: TextStyle(
        fontFamily: 'JetBrains Mono',
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 20.0 / 14.0,
        letterSpacing: 0.02 * 14.0,
      ),
      // label-sm
      labelSmall: TextStyle(
        fontFamily: 'JetBrains Mono',
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16.0 / 12.0,
        letterSpacing: 0.05 * 12.0,
      ),
    );
  }

  // 4. Main Dark Theme Data
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _background,
      colorScheme: const ColorScheme.dark(
        primary: _primary,
        onPrimary: _onPrimary,
        primaryContainer: _primaryContainer,
        onPrimaryContainer: _onPrimaryContainer,
        secondary: _secondary,
        onSecondary: _onSecondary,
        tertiary: _tertiary,
        onTertiary: _onTertiary,
        surface: _surface,
        onSurface: _onSurface,
        onSurfaceVariant: _onSurfaceVariant,
        error: _error,
        onError: _onError,
        outline: _outline,
        outlineVariant: _outlineVariant,
      ),
      textTheme: _buildTextTheme(),

      // Component Theme: App Bar
      appBarTheme: const AppBarTheme(
        backgroundColor: _surfaceContainer,
        foregroundColor: _primary,
        elevation: 0,
        centerTitle: false,
        shape: Border(
          bottom: BorderSide(color: _outlineVariant, width: 1),
        ),
      ),

      // Component Theme: Cards (Level 1 Elevation via Tonal Layering)
      cardTheme: CardThemeData(
        color: _surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radiusLarge),
          side: const BorderSide(color: _outlineVariant, width: 1),
        ),
      ),

      // Component Theme: Primary Buttons (CTAs)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primary,
          foregroundColor: _onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          textStyle: _buildTextTheme().labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusSmall),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _secondary,
          side: const BorderSide(color: _secondary, width: 1),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
          textStyle: _buildTextTheme().labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radiusSmall),
          ),
        ),
      ),

      // Component Theme: Bottom Navigation Bar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _surfaceContainer,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: _primary,
        unselectedItemColor: _onSurfaceVariant,
        selectedLabelStyle: _buildTextTheme().labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: _buildTextTheme().labelSmall,
      ),

      // Component Theme: Status Chips
      chipTheme: ChipThemeData(
        backgroundColor: _surfaceContainerHigh,
        labelStyle: _buildTextTheme().labelSmall?.copyWith(color: _onSurface),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radiusSmall),
          side: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }
}
