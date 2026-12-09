import 'package:flutter/widgets.dart';
import 'package:notice_101/core/l10n/bangla_numerals.dart';

/// Formats `HH:mm:ss` timestamps from the mock JSON into a compact
/// 12-hour string and localizes digits for Bangla.
String formatNoticeTime(String rawTime, Locale locale) {
  final parts = rawTime.split(':');
  if (parts.length < 2) {
    return localizeDigits(rawTime, locale);
  }

  final hour24 = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour24 == null || minute == null) {
    return localizeDigits(rawTime, locale);
  }

  final isPm = hour24 >= 12;
  final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
  final minutePadded = minute.toString().padLeft(2, '0');

  if (locale.languageCode == 'bn') {
    final period = switch (hour24) {
      < 5 => 'রাত',
      < 12 => 'সকাল',
      < 16 => 'দুপুর',
      < 18 => 'বিকাল',
      < 20 => 'সন্ধ্যা',
      _ => 'রাত',
    };
    final digits = localizeDigits('$hour12:$minutePadded', locale);
    return '$period $digits';
  }

  final suffix = isPm ? 'PM' : 'AM';
  return '$hour12:$minutePadded $suffix';
}
