import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

enum NoticeFilter { all, unread }

/// Presentation state for the notices screen.
@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,
    NoticeCategory? selectedCategory,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> savingIds,
    @Default(false) bool isMarkingAllRead,
  }) = _NoticesState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get visibleNotices {
    return notices.where((notice) {
      if (filter == NoticeFilter.unread && notice.isRead) {
        return false;
      }
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      return true;
    }).toList();
  }

  bool get isAllCaughtUp =>
      notices.isNotEmpty &&
      filter == NoticeFilter.unread &&
      selectedCategory == null &&
      unreadCount == 0;
}

/// Manages loading, filtering, expansion, optimistic reads, and rollbacks.
@riverpod
class NoticesController extends _$NoticesController {
  @override
  Future<NoticesState> build() async {
    final notices = await ref.read(noticeRepositoryProvider).getNotices();
    return NoticesState(notices: notices);
  }

  /// Reloads from scratch, showing the loading skeleton state.
  Future<void> reload() async {
    final previousFilter = state.asData?.value.filter ?? NoticeFilter.all;
    final previousCategory = state.asData?.value.selectedCategory;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final notices = await ref.read(noticeRepositoryProvider).getNotices();
      return NoticesState(
        notices: notices,
        filter: previousFilter,
        selectedCategory: previousCategory,
      );
    });
  }

  /// Pull-to-refresh reload that preserves current UI state while refreshing.
  Future<void> refresh() async {
    final current = state.asData?.value;
    try {
      final notices = await ref.read(noticeRepositoryProvider).getNotices();
      if (current != null) {
        state = AsyncData(current.copyWith(notices: notices));
      } else {
        state = AsyncData(NoticesState(notices: notices));
      }
    } on NoticeFailure catch (failure, st) {
      state = AsyncError(failure, st);
    }
  }

  void setFilter(NoticeFilter filter) {
    final current = state.asData?.value;
    if (current == null || current.filter == filter) return;
    state = AsyncData(current.copyWith(filter: filter));
  }

  void setCategory(NoticeCategory? category) {
    final current = state.asData?.value;
    if (current == null) return;
    final next = current.selectedCategory == category ? null : category;
    state = AsyncData(current.copyWith(selectedCategory: next));
  }

  /// Expands or collapses a notice in place, optimistically marking it read
  /// on open and rolling back if the save fails.
  Future<NoticeFailure?> toggleNotice(String id) async {
    final current = state.asData?.value;
    if (current == null) return null;

    if (current.savingIds.contains(id) || current.isMarkingAllRead) {
      return null;
    }

    final targetIndex = current.notices.indexWhere((n) => n.id == id);
    if (targetIndex == -1) return null;

    final target = current.notices[targetIndex];
    final nextExpanded = Set<String>.from(current.expandedIds);
    final isOpening = !nextExpanded.contains(id);
    if (isOpening) {
      nextExpanded.add(id);
    } else {
      nextExpanded.remove(id);
    }

    // Already read: only toggle expansion.
    if (target.isRead) {
      state = AsyncData(current.copyWith(expandedIds: nextExpanded));
      return null;
    }

    // Optimistically mark read immediately.
    final optimisticNotices = List<Notice>.from(current.notices);
    optimisticNotices[targetIndex] = target.copyWith(isRead: true);
    final nextSaving = Set<String>.from(current.savingIds)..add(id);

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        expandedIds: nextExpanded,
        savingIds: nextSaving,
      ),
    );

    return _persistMarkAsRead(id);
  }

  /// Retries marking a notice as read after a failed save rollback.
  Future<NoticeFailure?> retryMarkAsRead(String id) async {
    final current = state.asData?.value;
    if (current == null) return null;

    if (current.savingIds.contains(id) || current.isMarkingAllRead) {
      return null;
    }

    final targetIndex = current.notices.indexWhere((n) => n.id == id);
    if (targetIndex == -1) return null;

    final target = current.notices[targetIndex];
    if (target.isRead) return null;

    final optimisticNotices = List<Notice>.from(current.notices);
    optimisticNotices[targetIndex] = target.copyWith(isRead: true);
    final nextSaving = Set<String>.from(current.savingIds)..add(id);
    final nextExpanded = Set<String>.from(current.expandedIds)..add(id);

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        expandedIds: nextExpanded,
        savingIds: nextSaving,
      ),
    );

    return _persistMarkAsRead(id);
  }

  Future<NoticeFailure?> _persistMarkAsRead(String id) async {
    try {
      await ref.read(noticeRepositoryProvider).markAsRead(id);
      final latest = state.asData?.value;
      if (latest != null) {
        final doneSaving = Set<String>.from(latest.savingIds)..remove(id);
        state = AsyncData(latest.copyWith(savingIds: doneSaving));
      }
      return null;
    } on NoticeFailure catch (failure) {
      final latest = state.asData?.value;
      if (latest != null) {
        final rolledBack = latest.notices
            .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
            .toList();
        final doneSaving = Set<String>.from(latest.savingIds)..remove(id);
        final collapsed = Set<String>.from(latest.expandedIds)..remove(id);
        state = AsyncData(
          latest.copyWith(
            notices: rolledBack,
            savingIds: doneSaving,
            expandedIds: collapsed,
          ),
        );
      }
      return failure;
    }
  }

  /// Toggles read/unread state via swipe gesture with optimistic update
  /// and rollback on failure.
  Future<NoticeFailure?> setReadFromSwipe(
    String id, {
    required bool isRead,
  }) async {
    final current = state.asData?.value;
    if (current == null) return null;

    if (current.savingIds.contains(id) || current.isMarkingAllRead) {
      return null;
    }

    final targetIndex = current.notices.indexWhere((n) => n.id == id);
    if (targetIndex == -1) return null;

    final target = current.notices[targetIndex];
    if (target.isRead == isRead) return null;

    final previousRead = target.isRead;
    final optimisticNotices = List<Notice>.from(current.notices);
    optimisticNotices[targetIndex] = target.copyWith(isRead: isRead);
    final nextSaving = Set<String>.from(current.savingIds)..add(id);

    state = AsyncData(
      current.copyWith(notices: optimisticNotices, savingIds: nextSaving),
    );

    try {
      final repo = ref.read(noticeRepositoryProvider);
      if (isRead) {
        await repo.markAsRead(id);
      } else {
        await repo.markAsUnread(id);
      }
      final latest = state.asData?.value;
      if (latest != null) {
        final doneSaving = Set<String>.from(latest.savingIds)..remove(id);
        state = AsyncData(latest.copyWith(savingIds: doneSaving));
      }
      return null;
    } on NoticeFailure catch (failure) {
      final latest = state.asData?.value;
      if (latest != null) {
        final rolledBack = latest.notices
            .map((n) => n.id == id ? n.copyWith(isRead: previousRead) : n)
            .toList();
        final doneSaving = Set<String>.from(latest.savingIds)..remove(id);
        state = AsyncData(
          latest.copyWith(notices: rolledBack, savingIds: doneSaving),
        );
      }
      return failure;
    }
  }

  /// Marks all notices as read optimistically and rolls back on failure.
  Future<NoticeFailure?> markAllRead() async {
    final current = state.asData?.value;
    if (current == null) return null;

    if (current.isMarkingAllRead || current.unreadCount == 0) {
      return null;
    }

    final snapshot = current.notices;
    final optimisticNotices = snapshot
        .map((n) => n.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(notices: optimisticNotices, isMarkingAllRead: true),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      final latest = state.asData?.value;
      if (latest != null) {
        state = AsyncData(latest.copyWith(isMarkingAllRead: false));
      }
      return null;
    } on NoticeFailure catch (failure) {
      final latest = state.asData?.value;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(notices: snapshot, isMarkingAllRead: false),
        );
      }
      return failure;
    }
  }

  /// Debug helper to clear persisted read state and reload.
  Future<void> resetAllReadState() async {
    await ref.read(noticeRepositoryProvider).resetLocalReadState();
    await reload();
  }
}
