import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/theme/app_typography.dart';

/// Light and dark [ThemeData] definitions for Notice 101.
abstract final class AppTheme {
  static const Color _seedPrimary = Color(0xFF0891B2);
  static const Color _lightScaffoldBg = Color(0xFFF7FAFC);
  static const Color _darkScaffoldBg = Color(0xFF0A141A);

  static ThemeData get light {
    const semantic = AppSemanticColors.light;
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: _seedPrimary,
          brightness: Brightness.light,
        ).copyWith(
          primary: _seedPrimary,
          onPrimary: Colors.white,
          primaryContainer: semantic.tint,
          onPrimaryContainer: semantic.ink,
          error: semantic.alert,
          onError: Colors.white,
          surface: semantic.unreadSurface,
          onSurface: semantic.ink,
          surfaceContainerLowest: Colors.white,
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
      scaffoldBackgroundColor: _lightScaffoldBg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: _lightScaffoldBg,
        foregroundColor: semantic.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: semantic.snackbarBg,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: semantic.snackbarFg,
        ),
        actionTextColor: _seedPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.standard.md),
        ),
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
          seedColor: _seedPrimary,
          brightness: Brightness.dark,
        ).copyWith(
          primary: semantic.unreadAccent,
          onPrimary: const Color(0xFF062029),
          primaryContainer: semantic.tint,
          onPrimaryContainer: semantic.ink,
          error: semantic.alert,
          onError: const Color(0xFF2B0608),
          surface: semantic.unreadSurface,
          onSurface: semantic.ink,
          surfaceContainerLowest: _darkScaffoldBg,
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
      scaffoldBackgroundColor: _darkScaffoldBg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: _darkScaffoldBg,
        foregroundColor: semantic.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: semantic.snackbarBg,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: semantic.snackbarFg,
        ),
        actionTextColor: semantic.unreadAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.standard.md),
        ),
      ),
      extensions: const <ThemeExtension<dynamic>>[
        AppSpacing.standard,
        AppRadii.standard,
        AppSemanticColors.dark,
      ],
    );
  }
}
