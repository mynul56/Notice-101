import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';

/// Friendly localized error state with a Retry button.
class NoticeErrorState extends StatelessWidget {
  const NoticeErrorState({
    required this.failure,
    required this.onRetry,
    super.key,
  });

  final NoticeFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.semanticColors;
    final textTheme = Theme.of(context).textTheme;

    final message = switch (failure) {
      NetworkFailure() => 'error_network'.tr(),
      SaveFailure() => 'error_unknown'.tr(),
      UnknownFailure() => 'error_unknown'.tr(),
    };

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(spacing.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: colors.alert.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  CupertinoIcons.exclamationmark_triangle_fill,
                  size: 38,
                  color: colors.alert,
                ),
              ),
              SizedBox(height: spacing.lg),
              Text(
                'error_title'.tr(),
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.xs),
              Text(
                message,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.lg),
              FilledButton(
                onPressed: onRetry,
                style: FilledButton.styleFrom(
                  minimumSize: const Size(120, 48),
                  padding: EdgeInsets.symmetric(horizontal: spacing.lg),
                ),
                child: Text('retry'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
