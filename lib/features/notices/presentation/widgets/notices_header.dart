import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/presentation/widgets/unread_badge.dart';

/// Top header with title, unread badge, Mark all read, language & theme toggles.
class NoticesHeader extends StatelessWidget {
  const NoticesHeader({
    required this.unreadCount,
    required this.isMarkingAllRead,
    required this.themeMode,
    required this.onMarkAllRead,
    required this.onToggleLanguage,
    required this.onCycleThemeMode,
    this.onOpenDebugSheet,
    super.key,
  });

  final int unreadCount;
  final bool isMarkingAllRead;
  final ThemeMode themeMode;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleLanguage;
  final VoidCallback onCycleThemeMode;
  final VoidCallback? onOpenDebugSheet;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final radii = context.radii;
    final colors = context.semanticColors;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isBangla =
        context.locale.languageCode == AppLocales.bangla.languageCode;
    final canMarkAll = unreadCount > 0 && !isMarkingAllRead;

    final themeIcon = switch (themeMode) {
      ThemeMode.system => Icons.brightness_auto_rounded,
      ThemeMode.light => Icons.light_mode_rounded,
      ThemeMode.dark => Icons.dark_mode_rounded,
    };

    final themeModeLabel = switch (themeMode) {
      ThemeMode.system => 'theme_system'.tr(),
      ThemeMode.light => 'theme_light'.tr(),
      ThemeMode.dark => 'theme_dark'.tr(),
    };

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.sm,
        spacing.sm,
        spacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        'notices_title'.tr(),
                        style: textTheme.headlineMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: spacing.xs),
                    UnreadBadge(count: unreadCount),
                  ],
                ),
              ),
              if (kDebugMode && onOpenDebugSheet != null)
                IconButton(
                  onPressed: onOpenDebugSheet,
                  tooltip: 'debug_title'.tr(),
                  icon: Icon(Icons.bug_report_outlined, color: colors.readInk),
                ),
              Tooltip(
                message: 'language_toggle_tooltip'.tr(),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 48,
                    minHeight: 48,
                  ),
                  child: Center(
                    child: InkWell(
                      onTap: onToggleLanguage,
                      borderRadius: BorderRadius.circular(radii.pill),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: spacing.sm,
                          vertical: spacing.xxs + 2,
                        ),
                        decoration: BoxDecoration(
                          color: colors.tint,
                          borderRadius: BorderRadius.circular(radii.pill),
                          border: Border.all(color: colors.unreadBorder),
                        ),
                        child: Text(
                          isBangla ? 'EN' : 'বাং',
                          style: textTheme.labelMedium?.copyWith(
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: onCycleThemeMode,
                tooltip: 'theme_toggle_tooltip'.tr(
                  namedArgs: {'mode': themeModeLabel},
                ),
                icon: Icon(themeIcon, color: colors.ink),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: canMarkAll ? onMarkAllRead : null,
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                padding: EdgeInsets.symmetric(horizontal: spacing.sm),
              ),
              icon: isMarkingAllRead
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colorScheme.primary,
                      ),
                    )
                  : Icon(
                      Icons.done_all_rounded,
                      size: 18,
                      color: canMarkAll
                          ? colorScheme.primary
                          : colors.readInk.withValues(alpha: 0.45),
                    ),
              label: Text(
                'mark_all_read'.tr(),
                style: textTheme.labelLarge?.copyWith(
                  color: canMarkAll
                      ? colorScheme.primary
                      : colors.readInk.withValues(alpha: 0.45),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
