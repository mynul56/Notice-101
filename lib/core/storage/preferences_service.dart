import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'preferences_service.g.dart';

/// Persists theme mode, locale code, and local read/unread notice overrides.
class PreferencesService {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  static const String _themeModeKey = 'theme_mode';
  static const String _localeCodeKey = 'locale_code';
  static const String _readIdsKey = 'notice_read_ids';
  static const String _unreadIdsKey = 'notice_unread_ids';

  ThemeMode getThemeMode() {
    final raw = _prefs.getString(_themeModeKey);
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(_themeModeKey, value);
  }

  String? getLocaleCode() => _prefs.getString(_localeCodeKey);

  Future<void> setLocaleCode(String code) async {
    await _prefs.setString(_localeCodeKey, code);
  }

  Set<String> getReadNoticeIds() {
    return (_prefs.getStringList(_readIdsKey) ?? const <String>[]).toSet();
  }

  Set<String> getUnreadNoticeIds() {
    return (_prefs.getStringList(_unreadIdsKey) ?? const <String>[]).toSet();
  }

  Future<void> setNoticeReadState(String id, {required bool isRead}) async {
    final readIds = getReadNoticeIds();
    final unreadIds = getUnreadNoticeIds();

    if (isRead) {
      readIds.add(id);
      unreadIds.remove(id);
    } else {
      readIds.remove(id);
      unreadIds.add(id);
    }

    await Future.wait<bool>([
      _prefs.setStringList(_readIdsKey, readIds.toList()),
      _prefs.setStringList(_unreadIdsKey, unreadIds.toList()),
    ]);
  }

  Future<void> markAllRead(Iterable<String> ids) async {
    final readIds = getReadNoticeIds()..addAll(ids);
    await Future.wait<bool>([
      _prefs.setStringList(_readIdsKey, readIds.toList()),
      _prefs.setStringList(_unreadIdsKey, const <String>[]),
    ]);
  }

  Future<void> clearAllReadOverrides() async {
    await Future.wait<bool>([
      _prefs.remove(_readIdsKey),
      _prefs.remove(_unreadIdsKey),
    ]);
  }
}

@Riverpod(keepAlive: true)
PreferencesService preferencesService(Ref ref) {
  throw UnimplementedError(
    'preferencesServiceProvider must be overridden in main.dart',
  );
}
