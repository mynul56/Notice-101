import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this._items);

  List<Notice> _items;
  bool failNextSave = false;
  Completer<void>? pendingSave;
  int markAsReadCalls = 0;
  int markAllCalls = 0;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    if (unreadOnly) {
      return _items.where((n) => !n.isRead).toList();
    }
    return List<Notice>.from(_items);
  }

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    if (pendingSave != null) {
      await pendingSave!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeFailure.save();
    }
    _items = _items
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeFailure.save();
    }
    _items = _items
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    markAllCalls++;
    if (pendingSave != null) {
      await pendingSave!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeFailure.save();
    }
    final count = _items.where((n) => !n.isRead).length;
    _items = _items.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetLocalReadState() async {
    _items = _items.map((n) => n.copyWith(isRead: false)).toList();
  }
}

List<Notice> _seedNotices() => const <Notice>[
  Notice(
    id: 'n_001',
    category: NoticeCategory.classes,
    titleEn: 'Class rescheduled',
    titleBn: 'ক্লাসের সময় পরিবর্তন',
    bodyEn: 'Math moves to 5 PM.',
    bodyBn: 'গণিত ৫টায় হবে।',
    publishedAt: '09:45:00',
    isRead: false,
  ),
  Notice(
    id: 'n_002',
    category: NoticeCategory.exams,
    titleEn: 'Exam reminder',
    titleBn: 'পরীক্ষার অনুস্মারক',
    bodyEn: 'Starts at 10 AM.',
    bodyBn: 'সকাল ১০টায় শুরু।',
    publishedAt: '16:00:01',
    isRead: false,
  ),
  Notice(
    id: 'n_003',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Closed Monday.',
    bodyBn: 'সোমবার বন্ধ।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
];

void main() {
  test(
    'optimistically marks read on open and rolls back on save failure',
    () async {
      final repo = FakeNoticeRepository(_seedNotices());
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final initial = await container.read(noticesControllerProvider.future);
      expect(initial.unreadCount, 2);

      // Fail the next save.
      repo.failNextSave = true;
      final failure = await container
          .read(noticesControllerProvider.notifier)
          .toggleNotice('n_001');

      expect(failure, isA<SaveFailure>());
      final rolledBack = container.read(noticesControllerProvider).requireValue;
      expect(rolledBack.unreadCount, 2);
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(rolledBack.expandedIds, isNot(contains('n_001')));

      // Retry succeeds.
      final retryResult = await container
          .read(noticesControllerProvider.notifier)
          .retryMarkAsRead('n_001');
      expect(retryResult, isNull);
      final updated = container.read(noticesControllerProvider).requireValue;
      expect(updated.unreadCount, 1);
      expect(updated.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    },
  );

  test('ignores double taps while save is in flight', () async {
    final repo = FakeNoticeRepository(_seedNotices());
    final completer = Completer<void>();
    repo.pendingSave = completer;

    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    await container.read(noticesControllerProvider.future);
    final controller = container.read(noticesControllerProvider.notifier);

    final firstCall = controller.toggleNotice('n_001');
    final secondCall = controller.toggleNotice('n_001');

    expect(
      container.read(noticesControllerProvider).requireValue.savingIds,
      contains('n_001'),
    );

    completer.complete();
    await Future.wait<NoticeFailure?>([firstCall, secondCall]);

    expect(repo.markAsReadCalls, 1);
  });

  test(
    'markAllRead updates optimistically and rolls back on failure',
    () async {
      final repo = FakeNoticeRepository(_seedNotices());
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      await container.read(noticesControllerProvider.future);
      final controller = container.read(noticesControllerProvider.notifier);

      repo.failNextSave = true;
      final failure = await controller.markAllRead();
      expect(failure, isA<SaveFailure>());

      final rolledBack = container.read(noticesControllerProvider).requireValue;
      expect(rolledBack.unreadCount, 2);

      final success = await controller.markAllRead();
      expect(success, isNull);

      final afterMarkAll = container
          .read(noticesControllerProvider)
          .requireValue;
      expect(afterMarkAll.unreadCount, 0);

      controller.setFilter(NoticeFilter.unread);
      expect(
        container.read(noticesControllerProvider).requireValue.isAllCaughtUp,
        isTrue,
      );
    },
  );
}
