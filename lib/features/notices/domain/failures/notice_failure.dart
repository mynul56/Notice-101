import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_failure.freezed.dart';

/// Typed domain failures mapped to friendly localized messages in presentation.
@freezed
sealed class NoticeFailure with _$NoticeFailure implements Exception {
  const factory NoticeFailure.network() = NetworkFailure;
  const factory NoticeFailure.save() = SaveFailure;
  const factory NoticeFailure.unknown() = UnknownFailure;
}
