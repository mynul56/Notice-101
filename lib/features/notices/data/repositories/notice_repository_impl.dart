import 'package:dio/dio.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/core/network/dio_provider.dart';
import 'package:notice_101/features/notices/data/datasources/local_read_state_store.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_adapter.dart';
import 'package:notice_101/features/notices/data/dto/notice_dto.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository_impl.g.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required this._dio,
    required this._localStore,
    required this._connectivity,
    this._mockAdapter,
  });

  final Dio _dio;
  final LocalReadStateStore _localStore;
  final ConnectivityService _connectivity;
  final MockNoticesAdapter? _mockAdapter;
  List<String> _lastKnownIds = const <String>[];

  Future<void> _requireOnline() async {
    final online = await _connectivity.isConnected();
    if (!online) {
      throw const NoticeFailure.network();
    }
  }

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    await _requireOnline();
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly
            ? const <String, dynamic>{'filter': 'unread'}
            : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeFailure.unknown();
      }
      final dto = NoticesResponseDto.fromJson(data);
      final readIds = _localStore.getReadIds();
      final unreadIds = _localStore.getUnreadIds();

      final merged = dto.notices.map((item) {
        final entity = item.toEntity();
        if (readIds.contains(entity.id)) {
          return entity.copyWith(isRead: true);
        }
        if (unreadIds.contains(entity.id)) {
          return entity.copyWith(isRead: false);
        }
        return entity;
      }).toList();

      if (!unreadOnly) {
        _lastKnownIds = merged.map((n) => n.id).toList();
      }

      if (unreadOnly) {
        return merged.where((n) => !n.isRead).toList();
      }
      return merged;
    } on NoticeFailure {
      rethrow;
    } on DioException {
      throw const NoticeFailure.network();
    } catch (_) {
      throw const NoticeFailure.unknown();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    await _requireOnline();
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
      await _localStore.setReadState(id, isRead: true);
    } on DioException {
      throw const NoticeFailure.save();
    } catch (_) {
      throw const NoticeFailure.unknown();
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    await _requireOnline();
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
      await _localStore.setReadState(id, isRead: false);
    } on DioException {
      throw const NoticeFailure.save();
    } catch (_) {
      throw const NoticeFailure.unknown();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    await _requireOnline();
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final updated = (response.data?['updated'] as num?)?.toInt() ?? 0;

      if (_lastKnownIds.isNotEmpty) {
        await _localStore.markAllRead(_lastKnownIds);
      }
      return updated;
    } on DioException {
      throw const NoticeFailure.save();
    } catch (_) {
      throw const NoticeFailure.unknown();
    }
  }

  @override
  Future<void> resetLocalReadState() async {
    await _localStore.clearAll();
    _mockAdapter?.resetMemory();
  }
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    dio: ref.watch(dioProvider),
    localStore: ref.watch(localReadStateStoreProvider),
    connectivity: ref.watch(connectivityServiceProvider),
    mockAdapter: ref.watch(mockNoticesAdapterProvider),
  );
}
