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

/// Modern rounded corner tokens.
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
    sm: 12,
    md: 18,
    lg: 24,
    xl: 32,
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

/// Semantic color tokens matching the Notice 101 cyan-teal & slate palette.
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

  static const AppSemanticColors light = AppSemanticColors(
    backdropTop: Color(0xFFFFFFFF),
    backdropBottom: Color(0xFFF5FAFC),
    backdropGlow: Color(0xFF0891B2),
    tint: Color(0xFFE6F6FA),
    ink: Color(0xFF0F2530),
    alert: Color(0xFFE5484D),
    unreadSurface: Color(0xFFFFFFFF),
    readSurface: Color(0xFFF3F8FA),
    unreadBorder: Color(0xFFB3E2EE),
    readBorder: Color(0xFFDDE7EC),
    unreadAccent: Color(0xFF0891B2),
    readInk: Color(0xFF5A707C),
    skeletonBase: Color(0xFFE1ECF0),
    skeletonHighlight: Color(0xFFF4FAFC),
    snackbarBg: Color(0xFF0F2530),
    snackbarFg: Color(0xFFFFFFFF),
    categoryClasses: Color(0xFF0891B2),
    categoryExams: Color(0xFFD97706),
    categoryGeneral: Color(0xFF475569),
    categoryEvents: Color(0xFF7C3AED),
    categoryFees: Color(0xFF059669),
  );

  static const AppSemanticColors dark = AppSemanticColors(
    backdropTop: Color(0xFF091318),
    backdropBottom: Color(0xFF0F1F27),
    backdropGlow: Color(0xFF0891B2),
    tint: Color(0xFF103440),
    ink: Color(0xFFEBF5F8),
    alert: Color(0xFFFF6B6F),
    unreadSurface: Color(0xFF132731),
    readSurface: Color(0xFF0D1B22),
    unreadBorder: Color(0xFF1B5B6E),
    readBorder: Color(0xFF1B2E38),
    unreadAccent: Color(0xFF38BDF8),
    readInk: Color(0xFF90AAB7),
    skeletonBase: Color(0xFF182C36),
    skeletonHighlight: Color(0xFF233D4A),
    snackbarBg: Color(0xFF1D3846),
    snackbarFg: Color(0xFFF1F8FA),
    categoryClasses: Color(0xFF38BDF8),
    categoryExams: Color(0xFFFBBF24),
    categoryGeneral: Color(0xFF94A3B8),
    categoryEvents: Color(0xFFA78BFA),
    categoryFees: Color(0xFF34D399),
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
