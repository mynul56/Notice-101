import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/theme/app_typography.dart';

/// Warm espresso & cream luxury [ThemeData] definitions for Notice 101.
abstract final class AppTheme {
  static const Color _lightPrimary = Color(0xFF110E0C);
  static const Color _darkPrimary = Color(0xFFE3C9B4);

  static ThemeData get light {
    const semantic = AppSemanticColors.light;
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4E3B),
          brightness: Brightness.light,
        ).copyWith(
          primary: _lightPrimary,
          onPrimary: const Color(0xFFF7F3EE),
          primaryContainer: semantic.tint,
          onPrimaryContainer: semantic.ink,
          error: semantic.alert,
          onError: Colors.white,
          surface: semantic.unreadSurface,
          onSurface: semantic.ink,
          surfaceContainerLowest: semantic.backdropTop,
          surfaceContainerLow: semantic.readSurface,
          outlineVariant: semantic.readBorder,
        );

    final textTheme = buildAppTextTheme(
      primaryColor: semantic.ink,
      secondaryColor: semantic.readInk,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: semantic.backdropBottom,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: semantic.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: semantic.snackbarBg,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: semantic.snackbarFg,
        ),
        actionTextColor: const Color(0xFFE3C9B4),
        behavior: SnackBarBehavior.floating,
        shape: const StadiumBorder(),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppSpacing.standard,
        AppRadii.standard,
        AppSemanticColors.light,
      ],
    );
  }

  static ThemeData get dark {
    const semantic = AppSemanticColors.dark;
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF8C664A),
          brightness: Brightness.dark,
        ).copyWith(
          primary: _darkPrimary,
          onPrimary: const Color(0xFF140E0A),
          primaryContainer: semantic.tint,
          onPrimaryContainer: semantic.ink,
          error: semantic.alert,
          onError: const Color(0xFF2B0608),
          surface: semantic.unreadSurface,
          onSurface: semantic.ink,
          surfaceContainerLowest: semantic.backdropTop,
          surfaceContainerLow: semantic.readSurface,
          outlineVariant: semantic.readBorder,
        );

    final textTheme = buildAppTextTheme(
      primaryColor: semantic.ink,
      secondaryColor: semantic.readInk,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: semantic.backdropTop,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: semantic.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: semantic.snackbarBg,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: semantic.snackbarFg,
        ),
        actionTextColor: const Color(0xFF6B4E3B),
        behavior: SnackBarBehavior.floating,
        shape: const StadiumBorder(),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppSpacing.standard,
        AppRadii.standard,
        AppSemanticColors.dark,
      ],
    );
  }
}
