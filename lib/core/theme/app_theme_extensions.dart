import 'dart:ui';

import 'package:flutter/material.dart';

/// 8px-aligned spacing scale tokens exposed via [ThemeData.extensions].
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    required this.xxs,
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;

  static const AppSpacing standard = AppSpacing(
    xxs: 4,
    xs: 8,
    sm: 12,
    md: 16,
    lg: 24,
    xl: 32,
  );

  @override
  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
  }) {
    return AppSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
    );
  }

  @override
  AppSpacing lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return AppSpacing(
      xxs: lerpDouble(xxs, other.xxs, t) ?? xxs,
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
    );
  }
}

/// Luxury rounded corner tokens (28–36px on cards/sheets, full pill on buttons).
@immutable
class AppRadii extends ThemeExtension<AppRadii> {
  const AppRadii({
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.pill,
  });

  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double pill;

  static const AppRadii standard = AppRadii(
    sm: 14,
    md: 22,
    lg: 28,
    xl: 36,
    pill: 999,
  );

  @override
  AppRadii copyWith({
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? pill,
  }) {
    return AppRadii(
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      pill: pill ?? this.pill,
    );
  }

  @override
  AppRadii lerp(ThemeExtension<AppRadii>? other, double t) {
    if (other is! AppRadii) return this;
    return AppRadii(
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      pill: lerpDouble(pill, other.pill, t) ?? pill,
    );
  }
}

/// Warm espresso, champagne, and cream semantic tokens for Notice 101.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.backdropTop,
    required this.backdropBottom,
    required this.backdropGlow,
    required this.tint,
    required this.ink,
    required this.alert,
    required this.unreadSurface,
    required this.readSurface,
    required this.unreadBorder,
    required this.readBorder,
    required this.unreadAccent,
    required this.readInk,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.categoryClasses,
    required this.categoryExams,
    required this.categoryGeneral,
    required this.categoryEvents,
    required this.categoryFees,
  });

  final Color backdropTop;
  final Color backdropBottom;
  final Color backdropGlow;
  final Color tint;
  final Color ink;
  final Color alert;
  final Color unreadSurface;
  final Color readSurface;
  final Color unreadBorder;
  final Color readBorder;
  final Color unreadAccent;
  final Color readInk;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color categoryClasses;
  final Color categoryExams;
  final Color categoryGeneral;
  final Color categoryEvents;
  final Color categoryFees;

  /// Light mode: warm cream bottom-sheet aesthetic (#FFFFFF -> #F6F1EB).
  static const AppSemanticColors light = AppSemanticColors(
    backdropTop: Color(0xFFFFFFFF),
    backdropBottom: Color(0xFFF3ECE4),
    backdropGlow: Color(0xFFD9C3AF),
    tint: Color(0xFFECE5DC),
    ink: Color(0xFF1B1512),
    alert: Color(0xFFE5484D),
    unreadSurface: Color(0xFFFFFFFF),
    readSurface: Color(0xFFEDE6DE),
    unreadBorder: Color(0x141B1512),
    readBorder: Color(0x0D1B1512),
    unreadAccent: Color(0xFF110E0C),
    readInk: Color(0xFF7D736B),
    skeletonBase: Color(0xFFE6DDD3),
    skeletonHighlight: Color(0xFFF8F4EF),
    snackbarBg: Color(0xFF140F0C),
    snackbarFg: Color(0xFFF7F3EE),
    categoryClasses: Color(0xFF6B4E3B),
    categoryExams: Color(0xFFB4692B),
    categoryGeneral: Color(0xFF5D534B),
    categoryEvents: Color(0xFF7D5A4F),
    categoryFees: Color(0xFF4F6B58),
  );

  /// Dark mode: deep espresso glassmorphism (#120C08 -> #1E150F).
  static const AppSemanticColors dark = AppSemanticColors(
    backdropTop: Color(0xFF120C08),
    backdropBottom: Color(0xFF1E150F),
    backdropGlow: Color(0xFF8C664A),
    tint: Color(0x24FFFFFF),
    ink: Color(0xFFF7F3EE),
    alert: Color(0xFFFF7A7E),
    unreadSurface: Color(0x268B7664),
    readSurface: Color(0x12FFFFFF),
    unreadBorder: Color(0x26FFFFFF),
    readBorder: Color(0x14FFFFFF),
    unreadAccent: Color(0xFFE3C9B4),
    readInk: Color(0xFFA89A8E),
    skeletonBase: Color(0xFF281C14),
    skeletonHighlight: Color(0xFF3A2A1F),
    snackbarBg: Color(0xFFF7F3EE),
    snackbarFg: Color(0xFF140F0C),
    categoryClasses: Color(0xFFE3C9B4),
    categoryExams: Color(0xFFE8B07D),
    categoryGeneral: Color(0xFFC2B5A9),
    categoryEvents: Color(0xFFD9B2A8),
    categoryFees: Color(0xFFA9C9B3),
  );

  @override
  AppSemanticColors copyWith({
    Color? backdropTop,
    Color? backdropBottom,
    Color? backdropGlow,
    Color? tint,
    Color? ink,
    Color? alert,
    Color? unreadSurface,
    Color? readSurface,
    Color? unreadBorder,
    Color? readBorder,
    Color? unreadAccent,
    Color? readInk,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBg,
    Color? snackbarFg,
    Color? categoryClasses,
    Color? categoryExams,
    Color? categoryGeneral,
    Color? categoryEvents,
    Color? categoryFees,
  }) {
    return AppSemanticColors(
      backdropTop: backdropTop ?? this.backdropTop,
      backdropBottom: backdropBottom ?? this.backdropBottom,
      backdropGlow: backdropGlow ?? this.backdropGlow,
      tint: tint ?? this.tint,
      ink: ink ?? this.ink,
      alert: alert ?? this.alert,
      unreadSurface: unreadSurface ?? this.unreadSurface,
      readSurface: readSurface ?? this.readSurface,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      readBorder: readBorder ?? this.readBorder,
      unreadAccent: unreadAccent ?? this.unreadAccent,
      readInk: readInk ?? this.readInk,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarFg: snackbarFg ?? this.snackbarFg,
      categoryClasses: categoryClasses ?? this.categoryClasses,
      categoryExams: categoryExams ?? this.categoryExams,
      categoryGeneral: categoryGeneral ?? this.categoryGeneral,
      categoryEvents: categoryEvents ?? this.categoryEvents,
      categoryFees: categoryFees ?? this.categoryFees,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      backdropTop: Color.lerp(backdropTop, other.backdropTop, t) ?? backdropTop,
      backdropBottom:
          Color.lerp(backdropBottom, other.backdropBottom, t) ?? backdropBottom,
      backdropGlow:
          Color.lerp(backdropGlow, other.backdropGlow, t) ?? backdropGlow,
      tint: Color.lerp(tint, other.tint, t) ?? tint,
      ink: Color.lerp(ink, other.ink, t) ?? ink,
      alert: Color.lerp(alert, other.alert, t) ?? alert,
      unreadSurface:
          Color.lerp(unreadSurface, other.unreadSurface, t) ?? unreadSurface,
      readSurface: Color.lerp(readSurface, other.readSurface, t) ?? readSurface,
      unreadBorder:
          Color.lerp(unreadBorder, other.unreadBorder, t) ?? unreadBorder,
      readBorder: Color.lerp(readBorder, other.readBorder, t) ?? readBorder,
      unreadAccent:
          Color.lerp(unreadAccent, other.unreadAccent, t) ?? unreadAccent,
      readInk: Color.lerp(readInk, other.readInk, t) ?? readInk,
      skeletonBase:
          Color.lerp(skeletonBase, other.skeletonBase, t) ?? skeletonBase,
      skeletonHighlight:
          Color.lerp(skeletonHighlight, other.skeletonHighlight, t) ??
          skeletonHighlight,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t) ?? snackbarBg,
      snackbarFg: Color.lerp(snackbarFg, other.snackbarFg, t) ?? snackbarFg,
      categoryClasses:
          Color.lerp(categoryClasses, other.categoryClasses, t) ??
          categoryClasses,
      categoryExams:
          Color.lerp(categoryExams, other.categoryExams, t) ?? categoryExams,
      categoryGeneral:
          Color.lerp(categoryGeneral, other.categoryGeneral, t) ??
          categoryGeneral,
      categoryEvents:
          Color.lerp(categoryEvents, other.categoryEvents, t) ?? categoryEvents,
      categoryFees:
          Color.lerp(categoryFees, other.categoryFees, t) ?? categoryFees,
    );
  }
}

/// Convenient getters on [BuildContext] for theme extensions.
extension AppThemeContextX on BuildContext {
  AppSpacing get spacing =>
      Theme.of(this).extension<AppSpacing>() ?? AppSpacing.standard;
  AppRadii get radii =>
      Theme.of(this).extension<AppRadii>() ?? AppRadii.standard;
  AppSemanticColors get semanticColors =>
      Theme.of(this).extension<AppSemanticColors>() ?? AppSemanticColors.light;
}
