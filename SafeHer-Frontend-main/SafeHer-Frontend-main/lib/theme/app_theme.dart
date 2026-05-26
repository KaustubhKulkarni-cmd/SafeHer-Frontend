import 'dart:ui';
import 'package:flutter/material.dart';

// ─── Colors (Default/Light) ────────────────────────────────────────────────────────
const kPink = Color(0xFFE91E8C);
const kPurple = Color(0xFF7B2FBE);
const kLightPink = Color(0xFFFCE4F3);
const kLightPurple = Color(0xFFF3E8FF);
const kBgLight = Color(0xFFF8F9FE);
const kCardLight = Colors.white;
const kTextLight = Color(0xFF1A1A2E);
const kSubtextLight = Color(0xFF8A8A9A);
const kAccentGlow = Color(0x66E91E8C); // Pink glow

// ─── Colors (Dark) ─────────────────────────────────────────────────────────────
const kBgDark = Color(0xFF121212);
const kCardDark = Color(0xFF1E1E1E);
const kTextDark = Colors.white;
const kSubtextDark = Color(0xFFAAAAAA);

extension AppTheme on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  Color get kBg => isDarkMode ? kBgDark : kBgLight;
  Color get kCard => isDarkMode ? kCardDark : kCardLight;
  Color get kText => isDarkMode ? kTextDark : kTextLight;
  Color get kSubtext => isDarkMode ? kSubtextDark : kSubtextLight;

  TextStyle get kHeadline => TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kText, letterSpacing: -0.5);
  TextStyle get kTitle => TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kText, letterSpacing: -0.3);
  TextStyle get kBody => TextStyle(fontSize: 14, color: kText);
  TextStyle get kCaption => TextStyle(fontSize: 12, color: kSubtext);

  BoxDecoration get kCardDecoration => BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.04), blurRadius: 16, offset: Offset(0, 4)),
        ],
      );

  BoxDecoration get kGlassDecoration => BoxDecoration(
        gradient: kGlassGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(isDarkMode ? 0.1 : 0.4), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.05), blurRadius: 20, offset: Offset(0, 8)),
        ],
      );
}

// ─── Gradients ────────────────────────────────────────────────────────────────
const kPinkPurpleGradient = LinearGradient(
  colors: [kPink, kPurple],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const kHeroGradient = LinearGradient(
  colors: [Color(0xFFE91E8C), Color(0xFF7B2FBE)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const kMapGradient = LinearGradient(
  colors: [Color(0xFFFCE4F3), Color(0xFFEDE4FF)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const kGlassGradient = LinearGradient(
  colors: [Color(0x99FFFFFF), Color(0x66FFFFFF)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

BoxDecoration get kCircleGradient => BoxDecoration(
      shape: BoxShape.circle,
      gradient: kPinkPurpleGradient,
    );

// ─── Theme Data ───────────────────────────────────────────────────────────────
ThemeData get appTheme => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: kBgLight,
      fontFamily: 'SF Pro Display',
      colorScheme: ColorScheme.fromSeed(
        seedColor: kPink,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: kTextLight),
        titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kTextLight, letterSpacing: -0.5),
      ),
    );

ThemeData get appDarkTheme => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: kBgDark,
      fontFamily: 'SF Pro Display',
      colorScheme: ColorScheme.fromSeed(
        seedColor: kPink,
        brightness: Brightness.dark,
        background: kBgDark,
        surface: kCardDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: kTextDark),
        titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kTextDark, letterSpacing: -0.5),
      ),
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: kTextDark),
        bodyLarge: TextStyle(color: kTextDark),
      ),
      cardColor: kCardDark,
    );
