import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice_101/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:notice_101/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _EmptyRepo implements NoticeRepository {
  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async =>
      const <Notice>[];

  @override
  Future<int> markAllAsRead() async => 0;

  @override
  Future<void> markAsRead(String id) async {}

  @override
  Future<void> markAsUnread(String id) async {}

  @override
  Future<void> resetLocalReadState() async {}
}

void main() {
  testWidgets('splash transitions via upward wipe to onboarding and notices', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: const Locale('en'),
        child: ProviderScope(
          overrides: [
            preferencesServiceProvider.overrideWithValue(
              PreferencesService(prefs),
            ),
            noticeRepositoryProvider.overrideWithValue(_EmptyRepo()),
          ],
          child: const Notice101App(),
        ),
      ),
    );

    await tester.pump();
    expect(find.byType(SplashScreen), findsOneWidget);

    // Advance past the 2100ms splash + wipe animation.
    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(OnboardingScreen), findsOneWidget);

    // Tap "Get started" pill CTA to navigate to NoticesScreen.
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.byType(NoticesScreen), findsOneWidget);
  });
}
