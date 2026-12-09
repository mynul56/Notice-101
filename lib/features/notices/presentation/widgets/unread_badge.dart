import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/bangla_numerals.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';

/// Animated pill badge displaying the current unread notice count.
class UnreadBadge extends StatelessWidget {
  const UnreadBadge({required this.count, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final colors = context.semanticColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final locale = context.locale;
    final localizedCount = localizeDigits('$count', locale);

    return Semantics(
      label: 'unread_badge_label'.tr(namedArgs: {'count': localizedCount}),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.xs + 2,
          vertical: spacing.xxs,
        ),
        decoration: BoxDecoration(
          color: count > 0 ? colorScheme.primary : colors.readSurface,
          borderRadius: BorderRadius.circular(radii.pill),
          border: count > 0 ? null : Border.all(color: colors.readBorder),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: animation,
            child: FadeTransition(opacity: animation, child: child),
          ),
          child: Text(
            localizedCount,
            key: ValueKey<int>(count),
            style: textTheme.labelSmall?.copyWith(
              color: count > 0 ? colorScheme.onPrimary : colors.readInk,
            ),
          ),
        ),
      ),
    );
  }
}
