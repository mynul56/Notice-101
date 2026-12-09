import 'package:dio/dio.dart';
import 'package:notice_101/core/network/mock_config.dart';
import 'package:notice_101/features/notices/data/datasources/mock_notices_adapter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
MockConfig mockConfig(Ref ref) {
  return MockConfig();
}

@Riverpod(keepAlive: true)
MockNoticesAdapter mockNoticesAdapter(Ref ref) {
  return MockNoticesAdapter(config: ref.watch(mockConfigProvider));
}

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.notice101.local',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  dio.httpClientAdapter = ref.watch(mockNoticesAdapterProvider);
  return dio;
}
