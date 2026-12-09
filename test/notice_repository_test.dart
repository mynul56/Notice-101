import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/core/network/mock_config.dart';
import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:notice_101/features/notices/data/datasources/local_read_state_store.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeConnectivityService implements ConnectivityService {
  FakeConnectivityService({this.connected = true});

  bool connected;

  @override
  Future<bool> isConnected() async => connected;
}

const _sampleJson = <String, dynamic>{
  'notices': [
    {
      'id': 'n_001',
      'category': 'classes',
      'title_en': 'Class rescheduled',
      'title_bn': 'ক্লাসের সময় পরিবর্তন',
      'body_en': 'Math moves to 5 PM.',
      'body_bn': 'গণিত ৫টায় হবে।',
      'published_at': '09:45:00',
      'is_read': false,
    },
    {
      'id': 'n_002',
      'category': 'general',
      'title_en': 'Holiday notice',
      'title_bn': 'ছুটির বিজ্ঞপ্তি',
      'body_en': 'Closed Monday.',
      'body_bn': 'সোমবার বন্ধ।',
      'published_at': '11:59:59',
      'is_read': true,
    },
  ],
};

void main() {
  late MockConfig config;
  late MockNoticesAdapter adapter;
  late Dio dio;
  late LocalReadStateStore localStore;
  late FakeConnectivityService connectivity;
  late NoticeRepositoryImpl repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final prefs = await SharedPreferences.getInstance();
    localStore = LocalReadStateStore(PreferencesService(prefs));
    config = MockConfig(delay: Duration.zero);
    adapter = MockNoticesAdapter(
      config: config,
      assetLoader: (_) async => jsonEncode(_sampleJson),
    );
    dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = adapter;
    connectivity = FakeConnectivityService(connected: true);
    repository = NoticeRepositoryImpl(
      dio: dio,
      localStore: localStore,
      connectivity: connectivity,
      mockAdapter: adapter,
    );
  });

  test('merges server notices with locally persisted read flags', () async {
    await localStore.setReadState('n_001', isRead: true);
    await localStore.setReadState('n_002', isRead: false);

    final notices = await repository.getNotices();

    expect(notices, hasLength(2));
    expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    expect(notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
  });

  test('throws NetworkFailure when offline and recovers when online', () async {
    connectivity.connected = false;

    await expectLater(repository.getNotices(), throwsA(isA<NetworkFailure>()));

    connectivity.connected = true;
    final notices = await repository.getNotices();
    expect(notices, hasLength(2));
  });

  test(
    'markAsRead persists locally on success and does not persist on failure',
    () async {
      config.armFailNextSave();

      await expectLater(
        repository.markAsRead('n_001'),
        throwsA(isA<SaveFailure>()),
      );
      expect(localStore.getReadIds(), isNot(contains('n_001')));

      await repository.markAsRead('n_001');
      expect(localStore.getReadIds(), contains('n_001'));

      final notices = await repository.getNotices();
      expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    },
  );

  test('markAllAsRead updates all notices and persists locally', () async {
    await repository.getNotices();
    final updated = await repository.markAllAsRead();

    expect(updated, 1);
    expect(localStore.getReadIds(), containsAll(<String>['n_001', 'n_002']));
  });
}
