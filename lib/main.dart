import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final prefsService = PreferencesService(prefs);
  final savedCode = prefsService.getLocaleCode();
  final startLocale = savedCode == AppLocales.bangla.languageCode
      ? AppLocales.bangla
      : AppLocales.english;

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.translationsPath,
      fallbackLocale: AppLocales.english,
      startLocale: startLocale,
      child: ProviderScope(
        overrides: [preferencesServiceProvider.overrideWithValue(prefsService)],
        child: const Notice101App(),
      ),
    ),
  );
}
