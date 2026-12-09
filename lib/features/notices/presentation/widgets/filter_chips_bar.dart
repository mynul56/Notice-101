import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/bangla_numerals.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

/// Horizontal bar with All / Unread filter chips and bonus Category chips.
class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    required this.activeFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onFilterChanged,
    required this.onCategoryChanged,
    super.key,
  });

  final NoticeFilter activeFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onFilterChanged;
  final ValueChanged<NoticeCategory?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.semanticColors;
    final locale = context.locale;
    final unreadDigits = localizeDigits('$unreadCount', locale);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(
        horizontal: spacing.md,
        vertical: spacing.xxs,
      ),
      child: Row(
        children: [
          _FilterPill(
            label: 'filter_all'.tr(),
            selected: activeFilter == NoticeFilter.all,
            onTap: () => onFilterChanged(NoticeFilter.all),
          ),
          SizedBox(width: spacing.xs),
          _FilterPill(
            label: unreadCount > 0
                ? '${'filter_unread'.tr()} ($unreadDigits)'
                : 'filter_unread'.tr(),
            selected: activeFilter == NoticeFilter.unread,
            onTap: () => onFilterChanged(NoticeFilter.unread),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing.xs),
            child: SizedBox(
              height: 22,
              child: VerticalDivider(
                width: 1,
                thickness: 1,
                color: colors.readBorder,
              ),
            ),
          ),
          ...NoticeCategory.values.map((category) {
            final isSelected = selectedCategory == category;
            return Padding(
              padding: EdgeInsetsDirectional.only(end: spacing.xs),
              child: _FilterPill(
                label: category.translationKey.tr(),
                selected: isSelected,
                onTap: () => onCategoryChanged(category),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.semanticColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Center(
          child: Material(
            color: selected ? colorScheme.primary : colors.unreadSurface,
            shape: StadiumBorder(
              side: BorderSide(
                color: selected ? colorScheme.primary : colors.readBorder,
              ),
            ),
            child: InkWell(
              onTap: onTap,
              customBorder: const StadiumBorder(),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.md,
                  vertical: spacing.xs + 1,
                ),
                child: Text(
                  label,
                  style: textTheme.labelMedium?.copyWith(
                    color: selected ? colorScheme.onPrimary : colors.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
