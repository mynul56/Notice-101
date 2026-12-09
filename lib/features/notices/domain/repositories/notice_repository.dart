import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository.g.dart';

/// Contract for fetching notices and persisting read status.
abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  Future<void> resetLocalReadState();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden at app startup',
  );
}
