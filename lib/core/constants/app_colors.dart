import 'package:flutter/material.dart';

/// Islamic-inspired color palette for AyoSalat.
///
/// Design tokens: Material Design 3 + Islamic motif accent.
class AppColors {
  const AppColors._();

  // ── Primary: Islamic Green ──────────────────────────────────────────────────
  static const primaryLight = Color(0xFF1A6B4A);
  static const primaryDark = Color(0xFF3DBE8A);

  // ── Secondary: Gold / Calligraphy Accent ────────────────────────────────────
  static const secondaryLight = Color(0xFFC9A84C);
  static const secondaryDark = Color(0xFFF5C842);

  // ── Tertiary: Deep Teal (Islamic Geometric Motif) ───────────────────────────
  static const tertiaryLight = Color(0xFF00695C);
  static const tertiaryDark = Color(0xFF4DB6AC);

  // ── Surface / Background ────────────────────────────────────────────────────
  static const backgroundLight = Color(0xFFF5F7F2);
  static const backgroundDark = Color(0xFF0F1A14);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceDark = Color(0xFF1A2B22);
  static const surfaceContainerLight = Color(0xFFEEF2EA);
  static const surfaceContainerDark = Color(0xFF243A2E);

  // ── Ramadan Purple ──────────────────────────────────────────────────────────
  static const ramadanPrimary = Color(0xFF6B3FA0);
  static const ramadanSecondary = Color(0xFFA56BD4);
  static const ramadanBackground = Color(0xFF1A1230);
  static const ramadanSurface = Color(0xFF2A1F40);
  static const ramadanGold = Color(0xFFE5C76B);

  // ── Semantic colours ────────────────────────────────────────────────────────
  static const success = Color(0xFF2E7D32);
  static const error = Color(0xFFB3261E);
  static const warning = Color(0xFFF9A825);

  // ── Islamic motif decorative colours ────────────────────────────────────────
  static const islamicPatternLight = Color(0x0D1A6B4A); // 5 % opacity green
  static const islamicPatternDark = Color(0x0D3DBE8A);
  static const goldAccent = Color(0xFFD4AF37);
  static const goldAccentLight = Color(0x33D4AF37); // 20 % opacity gold
}
