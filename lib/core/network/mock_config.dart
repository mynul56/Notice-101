import 'package:flutter/foundation.dart';

/// Single source of truth for mock API latency and debug-only failure switches.
class MockConfig {
  MockConfig({this.delay = defaultDelay});

  /// Default 5-second delay matching the brief's Loading State requirement.
  static const Duration defaultDelay = Duration(seconds: 5);

  final Duration delay;

  bool _failNextLoadOnce = false;
  bool _failNextSaveOnce = false;
  bool _returnEmptyNextLoadOnce = false;

  bool get failNextLoadOnce => kDebugMode && _failNextLoadOnce;
  bool get failNextSaveOnce => kDebugMode && _failNextSaveOnce;
  bool get returnEmptyNextLoadOnce => kDebugMode && _returnEmptyNextLoadOnce;

  void armFailNextLoad() {
    if (kDebugMode) _failNextLoadOnce = true;
  }

  void armFailNextSave() {
    if (kDebugMode) _failNextSaveOnce = true;
  }

  void armEmptyNextLoad() {
    if (kDebugMode) _returnEmptyNextLoadOnce = true;
  }

  void disarmAll() {
    _failNextLoadOnce = false;
    _failNextSaveOnce = false;
    _returnEmptyNextLoadOnce = false;
  }

  bool consumeFailNextLoad() {
    if (!kDebugMode || !_failNextLoadOnce) return false;
    _failNextLoadOnce = false;
    return true;
  }

  bool consumeFailNextSave() {
    if (!kDebugMode || !_failNextSaveOnce) return false;
    _failNextSaveOnce = false;
    return true;
  }

  bool consumeEmptyNextLoad() {
    if (!kDebugMode || !_returnEmptyNextLoadOnce) return false;
    _returnEmptyNextLoadOnce = false;
    return true;
  }
}
