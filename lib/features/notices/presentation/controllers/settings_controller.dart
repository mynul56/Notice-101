import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_controller.g.dart';

/// Manages persisted [ThemeMode] across app restarts.
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    return ref.read(preferencesServiceProvider).getThemeMode();
  }

  Future<void> cycleThemeMode() async {
    final next = switch (state) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    state = next;
    await ref.read(preferencesServiceProvider).setThemeMode(next);
  }
}

/// Manages persisted [Locale] preference (`en` / `bn`).
@Riverpod(keepAlive: true)
class LocaleController extends _$LocaleController {
  @override
  Locale build() {
    final savedCode = ref.read(preferencesServiceProvider).getLocaleCode();
    if (savedCode == AppLocales.bangla.languageCode) {
      return AppLocales.bangla;
    }
    return AppLocales.english;
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await ref
        .read(preferencesServiceProvider)
        .setLocaleCode(locale.languageCode);
  }
}
