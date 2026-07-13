// ════════════════════════════════════════════════════════════
//  lib/theme/app_theme.dart
//
//  Defines DARK and LIGHT ThemeData for GetMaterialApp.
//
//  Dark  → your current Deep Space Wellness design (default)
//  Light → soft lavender-mint palette (NOT plain white)
//
//  Plug into main.dart:
//    theme:     AppTheme.light
//    darkTheme: AppTheme.dark
//    themeMode: themeController.isDarkMode.value
//                 ? ThemeMode.dark : ThemeMode.light
// ════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ── Shared brand colours (same in both modes) ────────────────
const _violet = Color(0xFF7C3AED);
const _teal = Color(0xFF00E5CC);

// ── Light mode palette ────────────────────────────────────────
// Soft, not harsh white — lavender / mint tones
const _lightBg = Color(0xFFF5F3FF); // very soft lavender-white scaffold
const _lightCard = Color(0xFFFFFFFF); // pure white cards
const _lightCardAlt = Color(0xFFEEF2FF); // light violet-tinted surface
const _lightInput = Color(0xFFF0F4FF); // input field fill
const _lightBorder = Color(0xFFDDD6FE); // soft violet border
const _lightTextP = Color(0xFF1E1B4B); // deep ink heading
const _lightTextS = Color(0xFF6B7280); // muted grey body
const _lightDivider = Color(0xFFE5E7EB);

class AppTheme {
  // ════════════════════════════════════════════════════════
  //  DARK THEME  (default / existing design)
  // ════════════════════════════════════════════════════════
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,

    scaffoldBackgroundColor: const Color(0xFF0A0E1A),
    cardColor: const Color(0xFF111827),
    dividerColor: Colors.white.withOpacity(0.08),

    colorScheme: ColorScheme.dark(
      primary: _violet,
      secondary: _teal,
      surface: const Color(0xFF111827),
      background: const Color(0xFF0A0E1A),
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: const Color(0xFFF0F4FF),
      onBackground: const Color(0xFFF0F4FF),
      outline: Colors.white.withOpacity(0.12),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF111827),
      foregroundColor: Color(0xFFF0F4FF),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1C2333),
      labelStyle: const TextStyle(color: Color(0xFF8B9CC8)),
      hintStyle: const TextStyle(color: Color(0xFF4B5A7A)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _teal, width: 1.5),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
      ),
    ),

    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith(
        (states) =>
            states.contains(MaterialState.selected) ? _teal : Colors.grey,
      ),
      trackColor: MaterialStateProperty.resolveWith(
        (states) => states.contains(MaterialState.selected)
            ? _teal.withOpacity(0.30)
            : Colors.white12,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _violet,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 0,
      ),
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFF0F4FF)),
      bodyMedium: TextStyle(color: Color(0xFF8B9CC8)),
      bodySmall: TextStyle(color: Color(0xFF4B5A7A)),
    ),
  );

  // ════════════════════════════════════════════════════════
  //  LIGHT THEME  (soft lavender-mint — not plain white)
  // ════════════════════════════════════════════════════════
  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,

    scaffoldBackgroundColor: _lightBg,
    cardColor: _lightCard,
    dividerColor: _lightDivider,

    colorScheme: const ColorScheme.light(
      primary: _violet,
      secondary: _teal,
      surface: _lightCard,
      background: _lightBg,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: _lightTextP,
      onBackground: _lightTextP,
      outline: _lightBorder,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: _lightCard,
      foregroundColor: _lightTextP,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: _lightInput,
      labelStyle: const TextStyle(color: _violet),
      hintStyle: TextStyle(color: _lightTextS.withOpacity(0.6)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _lightBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _violet, width: 1.5),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _lightBorder),
      ),
    ),

    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith(
        (states) => states.contains(MaterialState.selected)
            ? _violet
            : Colors.grey[400],
      ),
      trackColor: MaterialStateProperty.resolveWith(
        (states) => states.contains(MaterialState.selected)
            ? _violet.withOpacity(0.30)
            : Colors.black12,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _violet,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 0,
      ),
    ),

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: _lightTextP),
      bodyMedium: TextStyle(color: _lightTextS),
      bodySmall: TextStyle(color: _lightTextS),
    ),
  );
}
