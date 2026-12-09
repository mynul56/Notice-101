import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _WidgetFakeRepository implements NoticeRepository {
  _WidgetFakeRepository(this._items);

  List<Notice> _items;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    return List<Notice>.from(_items);
  }

  @override
  Future<void> markAsRead(String id) async {
    _items = _items
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    _items = _items
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    final count = _items.where((n) => !n.isRead).length;
    _items = _items.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetLocalReadState() async {}
}

void main() {
  testWidgets('tapping unread notice expands in place and decrements badge', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();
    final repo = _WidgetFakeRepository(const <Notice>[
      Notice(
        id: 'n_001',
        category: NoticeCategory.classes,
        titleEn: 'Class rescheduled',
        titleBn: 'ক্লাসের সময় পরিবর্তন',
        bodyEn: 'Tomorrow Math class moves from 4 PM to 5 PM.',
        bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
        publishedAt: '09:45:00',
        isRead: false,
        link: 'https://example.edu/math',
      ),
    ]);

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
            noticeRepositoryProvider.overrideWithValue(repo),
          ],
          child: Builder(
            builder: (context) => MaterialApp(
              theme: AppTheme.light,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: const NoticesScreen(),
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Unread badge shows "1" and card shows "status_new" key or "New".
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);

    // Tap the card to expand in place and optimistically mark as read.
    await tester.tap(find.text('Class rescheduled'));
    await tester.pumpAndSettle();

    expect(find.text('0'), findsOneWidget);
    expect(
      find.byIcon(CupertinoIcons.arrow_up_right_square_fill),
      findsOneWidget,
    );
  });
}
