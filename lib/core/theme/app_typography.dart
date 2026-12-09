import 'package:flutter/material.dart';

/// Builds a [TextTheme] using bundled Plus Jakarta Sans with Noto Sans Bengali
/// fallback so Latin geometry is crisp and Bangla glyphs are never clipped.
TextTheme buildAppTextTheme({
  required Color primaryColor,
  required Color secondaryColor,
}) {
  const fontFamily = 'PlusJakartaSans';
  const fallback = <String>['NotoSansBengali'];

  return TextTheme(
    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 30,
      fontWeight: FontWeight.w300,
      letterSpacing: -0.6,
      height: 1.3,
      color: primaryColor,
    ),
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 20,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.3,
      height: 1.4,
      color: primaryColor,
    ),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      height: 1.45,
      color: primaryColor,
    ),
    titleSmall: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.45,
      color: primaryColor,
    ),
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.55,
      color: primaryColor,
    ),
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.55,
      color: secondaryColor,
    ),
    bodySmall: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.45,
      color: secondaryColor,
    ),
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      height: 1.35,
      color: primaryColor,
    ),
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      height: 1.35,
      color: primaryColor,
    ),
    labelSmall: TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: 10,
      fontWeight: FontWeight.w600,
      height: 1.35,
      letterSpacing: 1.8,
      color: secondaryColor,
    ),
  );
}
