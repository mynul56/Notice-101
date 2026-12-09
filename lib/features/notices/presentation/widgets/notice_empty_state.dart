import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';

/// Friendly empty state supporting both "no notices yet" and "all caught up".
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({
    required this.isAllCaughtUp,
    this.onViewAll,
    super.key,
  });

  final bool isAllCaughtUp;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.semanticColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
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
                  color: colors.tint,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isAllCaughtUp
                      ? CupertinoIcons.checkmark_seal_fill
                      : CupertinoIcons.bell_slash_fill,
                  size: 38,
                  color: colorScheme.primary,
                ),
              ),
              SizedBox(height: spacing.lg),
              Text(
                isAllCaughtUp ? 'all_caught_up_title'.tr() : 'empty_title'.tr(),
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.xs),
              Text(
                isAllCaughtUp
                    ? 'all_caught_up_subtitle'.tr()
                    : 'empty_subtitle'.tr(),
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              if (isAllCaughtUp && onViewAll != null) ...[
                SizedBox(height: spacing.lg),
                FilledButton.tonal(
                  onPressed: onViewAll,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    padding: EdgeInsets.symmetric(horizontal: spacing.lg),
                  ),
                  child: Text('view_all_notices'.tr()),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
