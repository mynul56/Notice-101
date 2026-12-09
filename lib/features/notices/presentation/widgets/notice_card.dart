import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/time_formatter.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

/// Expandable notice card with multi-cue read/unread distinction,
/// smooth in-place animation, swipe-to-toggle, and optional attachment link.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    required this.notice,
    required this.isExpanded,
    required this.isSaving,
    required this.onTap,
    required this.onSwipeToggleRead,
    this.onOpenLink,
    super.key,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isSaving;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String>? onOpenLink;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final colors = context.semanticColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = context.locale;

    final isUnread = !notice.isRead;
    final title = notice.titleFor(locale);
    final body = notice.bodyFor(locale);
    final categoryLabel = notice.category.translationKey.tr();
    final timeLabel = formatNoticeTime(notice.publishedAt, locale);
    final categoryColor = _categoryColor(notice.category, colors);
    final categoryIcon = _categoryIcon(notice.category);

    final semanticsLabel = 'semantics_notice_card'.tr(
      namedArgs: <String, String>{
        'title': title,
        'category': categoryLabel,
        'time': timeLabel,
        'readStatus': isUnread ? 'status_unread'.tr() : 'status_read'.tr(),
        'expandStatus': isExpanded
            ? 'semantics_expanded'.tr()
            : 'semantics_collapsed'.tr(),
      },
    );

    return Semantics(
      button: true,
      expanded: isExpanded,
      label: semanticsLabel,
      child: Dismissible(
        key: ValueKey<String>('dismiss_${notice.id}'),
        direction: DismissDirection.horizontal,
        confirmDismiss: (_) async {
          onSwipeToggleRead();
          return false;
        },
        background: _SwipeBackground(
          alignment: AlignmentDirectional.centerStart,
          isUnread: isUnread,
        ),
        secondaryBackground: _SwipeBackground(
          alignment: AlignmentDirectional.centerEnd,
          isUnread: isUnread,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: isUnread ? colors.unreadSurface : colors.readSurface,
            borderRadius: BorderRadius.circular(radii.lg),
            border: Border.all(
              color: isUnread ? colors.unreadBorder : colors.readBorder,
              width: isUnread ? 1.5 : 1,
            ),
            boxShadow: isUnread
                ? <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.09),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : const <BoxShadow>[],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radii.lg),
            child: InkWell(
              onTap: isSaving ? null : onTap,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Cue 1: Left accent bar for unread notices.
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: isUnread ? 4 : 0,
                      color: colors.unreadAccent,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(spacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Cue 2: Leading icon + unread dot or read check.
                                _LeadingCategoryIcon(
                                  icon: categoryIcon,
                                  color: categoryColor,
                                  isUnread: isUnread,
                                ),
                                SizedBox(width: spacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            // Cue 3: Bold title weight for unread.
                                            child: Text(
                                              title,
                                              style: textTheme.titleMedium
                                                  ?.copyWith(
                                                    fontWeight: isUnread
                                                        ? FontWeight.w700
                                                        : FontWeight.w400,
                                                    color: isUnread
                                                        ? colors.ink
                                                        : colors.readInk,
                                                  ),
                                            ),
                                          ),
                                          SizedBox(width: spacing.xs),
                                          // Cue 4: Localized "New" label vs check icon.
                                          if (isUnread)
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: spacing.xs,
                                                vertical: 2,
                                              ),
                                              decoration: BoxDecoration(
                                                color: colors.tint,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      radii.pill,
                                                    ),
                                              ),
                                              child: Text(
                                                'status_new'.tr(),
                                                style: textTheme.labelSmall
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme.primary,
                                                    ),
                                              ),
                                            )
                                          else
                                            Icon(
                                              CupertinoIcons
                                                  .checkmark_circle_fill,
                                              size: 16,
                                              color: colors.readInk.withValues(
                                                alpha: 0.7,
                                              ),
                                            ),
                                          SizedBox(width: spacing.xxs),
                                          AnimatedRotation(
                                            turns: isExpanded ? 0.5 : 0,
                                            duration: const Duration(
                                              milliseconds: 220,
                                            ),
                                            curve: Curves.easeOutCubic,
                                            child: Icon(
                                              CupertinoIcons.chevron_down,
                                              size: 18,
                                              color: isUnread
                                                  ? colors.ink
                                                  : colors.readInk,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: spacing.xxs),
                                      Wrap(
                                        spacing: spacing.xs,
                                        runSpacing: spacing.xxs,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            timeLabel,
                                            style: textTheme.bodySmall,
                                          ),
                                          Text('•', style: textTheme.bodySmall),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: spacing.xs,
                                              vertical: 1,
                                            ),
                                            decoration: BoxDecoration(
                                              color: categoryColor.withValues(
                                                alpha: 0.1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    radii.sm,
                                                  ),
                                            ),
                                            child: Text(
                                              categoryLabel,
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                    color: categoryColor,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing.sm),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 260),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.topCenter,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    body,
                                    maxLines: isExpanded ? null : 2,
                                    overflow: isExpanded
                                        ? TextOverflow.visible
                                        : TextOverflow.ellipsis,
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: isUnread
                                          ? colors.ink
                                          : colors.readInk,
                                    ),
                                  ),
                                  if (isExpanded &&
                                      notice.link != null &&
                                      onOpenLink != null) ...[
                                    SizedBox(height: spacing.sm),
                                    ActionChip(
                                      avatar: Icon(
                                        CupertinoIcons
                                            .arrow_up_right_square_fill,
                                        size: 16,
                                        color: colorScheme.primary,
                                      ),
                                      label: Text('attachment_open'.tr()),
                                      backgroundColor: colors.tint,
                                      side: BorderSide(
                                        color: colors.unreadBorder,
                                      ),
                                      onPressed: () =>
                                          onOpenLink!(notice.link!),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _categoryColor(NoticeCategory category, AppSemanticColors colors) {
    return switch (category) {
      NoticeCategory.classes => colors.categoryClasses,
      NoticeCategory.exams => colors.categoryExams,
      NoticeCategory.general => colors.categoryGeneral,
      NoticeCategory.events => colors.categoryEvents,
      NoticeCategory.fees => colors.categoryFees,
    };
  }

  IconData _categoryIcon(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.classes => CupertinoIcons.book_fill,
      NoticeCategory.exams => CupertinoIcons.doc_text_fill,
      NoticeCategory.general => CupertinoIcons.bell_fill,
      NoticeCategory.events => CupertinoIcons.calendar_today,
      NoticeCategory.fees => CupertinoIcons.creditcard_fill,
    };
  }
}

class _LeadingCategoryIcon extends StatelessWidget {
  const _LeadingCategoryIcon({
    required this.icon,
    required this.color,
    required this.isUnread,
  });

  final IconData icon;
  final Color color;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final radii = context.radii;
    final colors = context.semanticColors;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isUnread
                ? color.withValues(alpha: 0.14)
                : colors.readBorder.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(radii.md),
          ),
          child: Icon(icon, size: 22, color: isUnread ? color : colors.readInk),
        ),
        if (isUnread)
          PositionedDirectional(
            top: -2,
            end: -2,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: colors.unreadAccent,
                shape: BoxShape.circle,
                border: Border.all(color: colors.unreadSurface, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.alignment, required this.isUnread});

  final AlignmentGeometry alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final colors = context.semanticColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      decoration: BoxDecoration(
        color: colors.tint,
        borderRadius: BorderRadius.circular(radii.lg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnread
                ? CupertinoIcons.envelope_open_fill
                : CupertinoIcons.envelope_badge_fill,
            color: colorScheme.primary,
          ),
          SizedBox(width: spacing.xs),
          Text(
            isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
            style: textTheme.labelMedium?.copyWith(color: colorScheme.primary),
          ),
        ],
      ),
    );
  }
}
