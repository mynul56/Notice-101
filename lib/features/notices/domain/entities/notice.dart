import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

part 'notice.freezed.dart';

/// Domain entity representing a single school notice.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? link,
  }) = _Notice;

  String titleFor(Locale locale) =>
      locale.languageCode == 'bn' ? titleBn : titleEn;

  String bodyFor(Locale locale) =>
      locale.languageCode == 'bn' ? bodyBn : bodyEn;
}
