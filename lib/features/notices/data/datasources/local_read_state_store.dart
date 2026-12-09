import 'package:notice_101/core/storage/preferences_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_read_state_store.g.dart';

/// Local persistence store for notice read/unread overrides.
class LocalReadStateStore {
  LocalReadStateStore(this._preferences);

  final PreferencesService _preferences;

  Set<String> getReadIds() => _preferences.getReadNoticeIds();

  Set<String> getUnreadIds() => _preferences.getUnreadNoticeIds();

  Future<void> setReadState(String id, {required bool isRead}) =>
      _preferences.setNoticeReadState(id, isRead: isRead);

  Future<void> markAllRead(Iterable<String> ids) =>
      _preferences.markAllRead(ids);

  Future<void> clearAll() => _preferences.clearAllReadOverrides();
}

@Riverpod(keepAlive: true)
LocalReadStateStore localReadStateStore(Ref ref) {
  return LocalReadStateStore(ref.watch(preferencesServiceProvider));
}
