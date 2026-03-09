import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// AyoSalat typography tokens.
///
/// * **Poppins** – Latin text (body, headings, UI labels).
/// * **Scheherazade New** – Arabic script (Quran, hadith, dua).
class AppTypography {
  const AppTypography._();

  // ── Arabic text style (Scheherazade New) ────────────────────────────────────
  static TextStyle arabic({
    double fontSize = 22,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double height = 2.0,
  }) {
    return GoogleFonts.scheherazadeNew(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  // ── Full TextTheme using Poppins ────────────────────────────────────────────
  static TextTheme poppinsTextTheme([TextTheme? base]) {
    return GoogleFonts.poppinsTextTheme(base ?? const TextTheme());
  }
}
