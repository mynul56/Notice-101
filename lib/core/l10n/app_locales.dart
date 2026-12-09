import 'package:flutter/material.dart';

/// Supported locales and localization asset path for Notice 101.
abstract final class AppLocales {
  static const Locale english = Locale('en');
  static const Locale bangla = Locale('bn');

  static const List<Locale> supported = <Locale>[english, bangla];
  static const String translationsPath = 'assets/translations';
}
