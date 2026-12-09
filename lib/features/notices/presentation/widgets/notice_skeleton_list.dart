import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:shimmer/shimmer.dart';

/// Skeleton placeholder list matching the real [NoticeCard] geometry.
class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final colors = context.semanticColors;

    return Shimmer.fromColors(
      baseColor: colors.skeletonBase,
      highlightColor: colors.skeletonHighlight,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(spacing.md),
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(spacing.md),
            decoration: BoxDecoration(
              color: colors.unreadSurface,
              borderRadius: BorderRadius.circular(radii.lg),
              border: Border.all(color: colors.readBorder),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.skeletonBase,
                    borderRadius: BorderRadius.circular(radii.md),
                  ),
                ),
                SizedBox(width: spacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 16,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: colors.skeletonBase,
                          borderRadius: BorderRadius.circular(radii.sm),
                        ),
                      ),
                      SizedBox(height: spacing.xs),
                      Container(
                        height: 12,
                        width: 140,
                        decoration: BoxDecoration(
                          color: colors.skeletonBase,
                          borderRadius: BorderRadius.circular(radii.sm),
                        ),
                      ),
                      SizedBox(height: spacing.sm),
                      Container(
                        height: 12,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: colors.skeletonBase,
                          borderRadius: BorderRadius.circular(radii.sm),
                        ),
                      ),
                      SizedBox(height: spacing.xxs + 2),
                      Container(
                        height: 12,
                        width: 200,
                        decoration: BoxDecoration(
                          color: colors.skeletonBase,
                          borderRadius: BorderRadius.circular(radii.sm),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
