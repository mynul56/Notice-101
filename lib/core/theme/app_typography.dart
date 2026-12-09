import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Builds a [TextTheme] using Noto Sans Bengali with generous line heights
/// so Bangla vowel signs and conjuncts are never clipped.
TextTheme buildAppTextTheme({
  required Color primaryColor,
  required Color secondaryColor,
}) {
  final base = GoogleFonts.notoSansBengaliTextTheme();

  return base.copyWith(
    headlineMedium: base.headlineMedium?.copyWith(
      fontSize: 26,
      fontWeight: FontWeight.w700,
      height: 1.35,
      color: primaryColor,
    ),
    titleLarge: base.titleLarge?.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.4,
      color: primaryColor,
    ),
    titleMedium: base.titleMedium?.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.45,
      color: primaryColor,
    ),
    titleSmall: base.titleSmall?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.45,
      color: primaryColor,
    ),
    bodyLarge: base.bodyLarge?.copyWith(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.55,
      color: primaryColor,
    ),
    bodyMedium: base.bodyMedium?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.55,
      color: secondaryColor,
    ),
    bodySmall: base.bodySmall?.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.45,
      color: secondaryColor,
    ),
    labelLarge: base.labelLarge?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.35,
      color: primaryColor,
    ),
    labelMedium: base.labelMedium?.copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      height: 1.35,
      color: primaryColor,
    ),
    labelSmall: base.labelSmall?.copyWith(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      height: 1.35,
      letterSpacing: 0.2,
      color: primaryColor,
    ),
  );
}
