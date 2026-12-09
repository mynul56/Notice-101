import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/core/network/dio_provider.dart';
import 'package:notice_101/core/network/mock_config.dart';
import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/data/datasources/local_read_state_store.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _AlwaysOnline implements ConnectivityService {
  @override
  Future<bool> isConnected() async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late String rawJson;

  setUpAll(() async {
    rawJson = await rootBundle.loadString('assets/mock/notices.json');
    final materialIconsFile = File(
      r'C:\src\flutter\bin\cache\artifacts\material_fonts\materialicons-regular.otf',
    );
    if (materialIconsFile.existsSync()) {
      final bytes = materialIconsFile.readAsBytesSync();
      final loader = FontLoader('MaterialIcons')
        ..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
      await loader.load();
    }
    final cupertinoBytes = await rootBundle.load(
      'packages/cupertino_icons/assets/CupertinoIcons.ttf',
    );
    final cupertinoLoader = FontLoader(
      'packages/cupertino_icons/CupertinoIcons',
    )..addFont(Future<ByteData>.value(cupertinoBytes));
    await cupertinoLoader.load();

    final notoFile = File('assets/fonts/NotoSansBengali.ttf');
    if (notoFile.existsSync()) {
      final bytes = notoFile.readAsBytesSync();
      final loader = FontLoader('NotoSansBengali')
        ..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
      await loader.load();
    }
    final outfitFile = File('assets/fonts/Outfit.ttf');
    if (outfitFile.existsSync()) {
      final bytes = outfitFile.readAsBytesSync();
      final loader = FontLoader('Outfit')
        ..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
      await loader.load();
    }
    final jakartaFile = File('assets/fonts/PlusJakartaSans.ttf');
    if (jakartaFile.existsSync()) {
      final bytes = jakartaFile.readAsBytesSync();
      final loader = FontLoader('PlusJakartaSans')
        ..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
      await loader.load();
    }
    final robotoRegular = File(
      r'C:\src\flutter\bin\cache\artifacts\material_fonts\roboto-regular.ttf',
    );
    final robotoBold = File(
      r'C:\src\flutter\bin\cache\artifacts\material_fonts\roboto-bold.ttf',
    );
    if (robotoRegular.existsSync() && robotoBold.existsSync()) {
      final loader = FontLoader('Roboto')
        ..addFont(
          Future<ByteData>.value(
            ByteData.sublistView(robotoRegular.readAsBytesSync()),
          ),
        )
        ..addFont(
          Future<ByteData>.value(
            ByteData.sublistView(robotoBold.readAsBytesSync()),
          ),
        );
      await loader.load();
    }
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    required MockConfig config,
    Locale locale = const Locale('en'),
    ThemeData? theme,
    String? overrideJson,
  }) async {
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();
    final prefsService = PreferencesService(prefs);

    final adapter = MockNoticesAdapter(
      config: config,
      assetLoader: (_) async => overrideJson ?? rawJson,
    );

    await tester.pumpWidget(
      EasyLocalization(
        key: UniqueKey(),
        supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: locale,
        child: ProviderScope(
          overrides: [
            preferencesServiceProvider.overrideWithValue(prefsService),
            mockConfigProvider.overrideWithValue(config),
            mockNoticesAdapterProvider.overrideWithValue(adapter),
            connectivityServiceProvider.overrideWithValue(_AlwaysOnline()),
            noticeRepositoryProvider.overrideWith(
              (ref) => NoticeRepositoryImpl(
                dio: ref.watch(dioProvider),
                localStore: ref.watch(localReadStateStoreProvider),
                connectivity: ref.watch(connectivityServiceProvider),
                mockAdapter: adapter,
              ),
            ),
          ],
          child: Builder(
            builder: (context) => MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: theme ?? AppTheme.light,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: const NoticesScreen(),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('capture all 10 required phone screenshots', (tester) async {
    // 1. Loading state (5-second delay)
    final loadingConfig = MockConfig(delay: const Duration(seconds: 5));
    await pumpApp(tester, config: loadingConfig);
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/01_loading.png'),
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // 2. List state
    final listConfig = MockConfig(delay: Duration.zero);
    await pumpApp(tester, config: listConfig);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/02_list.png'),
    );

    // 3. Expanded in place
    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/03_expanded.png'),
    );

    // 4. Rollback snackbar
    listConfig.armFailNextSave();
    await tester.tap(find.text('Exam reminder'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/04_rollback_snackbar.png'),
    );

    // 5. Unread filter
    await tester.tap(find.textContaining('Unread'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/05_unread_filter.png'),
    );

    // 6. All caught up
    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/06_all_caught_up.png'),
    );

    // 7. Empty state
    await pumpApp(
      tester,
      config: MockConfig(delay: Duration.zero),
      overrideJson: jsonEncode(<String, dynamic>{'notices': <dynamic>[]}),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/07_empty.png'),
    );

    // 8. Error state
    final errorConfig = MockConfig(delay: Duration.zero)..armFailNextLoad();
    await pumpApp(tester, config: errorConfig);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/08_error.png'),
    );

    // 9. Dark mode
    await pumpApp(
      tester,
      config: MockConfig(delay: Duration.zero),
      theme: AppTheme.dark,
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/09_dark_mode.png'),
    );

    // 10. Bangla
    await pumpApp(
      tester,
      config: MockConfig(delay: Duration.zero),
      locale: const Locale('bn'),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../screenshots/10_bangla.png'),
    );
  });
}
