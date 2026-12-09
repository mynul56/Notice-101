import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:notice_101/core/network/mock_config.dart';

typedef AssetJsonLoader = Future<String> Function(String path);

/// Dio [HttpClientAdapter] serving the mock notices API in-memory.
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({required this._config, AssetJsonLoader? assetLoader})
    : _assetLoader = assetLoader ?? rootBundle.loadString;

  static const String mockAssetPath = 'assets/mock/notices.json';

  final MockConfig _config;
  final AssetJsonLoader _assetLoader;

  List<Map<String, dynamic>>? _inMemoryNotices;

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) {
      return _inMemoryNotices!;
    }
    final raw = await _assetLoader(mockAssetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
    _inMemoryNotices = list;
    return list;
  }

  /// Resets the in-memory store to the original JSON asset (used in debug/tests).
  void resetMemory() {
    _inMemoryNotices = null;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (_config.delay > Duration.zero) {
      await Future<void>.delayed(_config.delay);
    }

    final method = options.method.toUpperCase();
    final path = options.path;

    if (method == 'GET' && path == '/notices') {
      if (_config.consumeFailNextLoad()) {
        return _jsonResponse(
          statusCode: 503,
          body: <String, dynamic>{'error': 'mock_load_failure'},
        );
      }

      if (_config.consumeEmptyNextLoad()) {
        return _jsonResponse(
          statusCode: 200,
          body: <String, dynamic>{
            'server_time': DateTime.now().toIso8601String(),
            'notices': <Map<String, dynamic>>[],
          },
        );
      }

      final notices = await _ensureLoaded();
      final filter = options.queryParameters['filter'];
      final filtered = filter == 'unread'
          ? notices
                .where((item) => item['is_read'] == false)
                .map((item) => Map<String, dynamic>.from(item))
                .toList()
          : notices.map((item) => Map<String, dynamic>.from(item)).toList();

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{
          'server_time': DateTime.now().toIso8601String(),
          'notices': filtered,
        },
      );
    }

    if (method == 'POST' && path == '/notices/read-all') {
      if (_config.consumeFailNextSave()) {
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{'error': 'mock_save_failure'},
        );
      }

      final notices = await _ensureLoaded();
      var updated = 0;
      for (final notice in notices) {
        if (notice['is_read'] == false) {
          notice['is_read'] = true;
          updated++;
        }
      }

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'updated': updated},
      );
    }

    final readMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      if (_config.consumeFailNextSave()) {
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{'error': 'mock_save_failure'},
        );
      }

      final id = readMatch.group(1)!;
      final notices = await _ensureLoaded();
      final index = notices.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse(
          statusCode: 404,
          body: <String, dynamic>{'error': 'not_found'},
        );
      }
      notices[index]['is_read'] = true;
      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'id': id, 'is_read': true},
      );
    }

    final unreadMatch = RegExp(r'^/notices/([^/]+)/unread$').firstMatch(path);
    if (method == 'POST' && unreadMatch != null) {
      if (_config.consumeFailNextSave()) {
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{'error': 'mock_save_failure'},
        );
      }

      final id = unreadMatch.group(1)!;
      final notices = await _ensureLoaded();
      final index = notices.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse(
          statusCode: 404,
          body: <String, dynamic>{'error': 'not_found'},
        );
      }
      notices[index]['is_read'] = false;
      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'id': id, 'is_read': false},
      );
    }

    return _jsonResponse(
      statusCode: 404,
      body: <String, dynamic>{'error': 'unknown_endpoint'},
    );
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
