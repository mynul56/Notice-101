import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/presentation/widgets/unread_badge.dart';

/// Luxury header with spaced brand label, light-weight title, unread badge,
/// Mark all read pill, and circular translucent language/theme controls.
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
    final textTheme = Theme.of(context).textTheme;
    final isBangla =
        context.locale.languageCode == AppLocales.bangla.languageCode;
    final canMarkAll = unreadCount > 0 && !isMarkingAllRead;

    final themeIcon = switch (themeMode) {
      ThemeMode.system => CupertinoIcons.circle_lefthalf_fill,
      ThemeMode.light => CupertinoIcons.sun_max_fill,
      ThemeMode.dark => CupertinoIcons.moon_stars_fill,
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
        spacing.md,
        spacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'brand_subtitle'.tr().toUpperCase(),
                      style: textTheme.labelSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: spacing.xxs),
                    Row(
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
                  ],
                ),
              ),
              if (kDebugMode && onOpenDebugSheet != null) ...[
                _GlassCircleButton(
                  tooltip: 'debug_title'.tr(),
                  onTap: onOpenDebugSheet!,
                  child: Icon(
                    CupertinoIcons.wrench_fill,
                    size: 18,
                    color: colors.readInk,
                  ),
                ),
                SizedBox(width: spacing.xs),
              ],
              _GlassCircleButton(
                tooltip: 'language_toggle_tooltip'.tr(),
                onTap: onToggleLanguage,
                child: Text(
                  isBangla ? 'EN' : 'বাং',
                  style: textTheme.labelMedium?.copyWith(color: colors.ink),
                ),
              ),
              SizedBox(width: spacing.xs),
              _GlassCircleButton(
                tooltip: 'theme_toggle_tooltip'.tr(
                  namedArgs: <String, String>{'mode': themeModeLabel},
                ),
                onTap: onCycleThemeMode,
                child: Icon(themeIcon, size: 18, color: colors.ink),
              ),
            ],
          ),
          SizedBox(height: spacing.xs),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Center(
                widthFactor: 1,
                child: Material(
                  color: canMarkAll ? colors.tint : Colors.transparent,
                  shape: StadiumBorder(
                    side: BorderSide(
                      color: canMarkAll
                          ? colors.unreadBorder
                          : colors.readBorder,
                    ),
                  ),
                  child: InkWell(
                    onTap: canMarkAll ? onMarkAllRead : null,
                    customBorder: const StadiumBorder(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: spacing.md,
                        vertical: spacing.xs,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isMarkingAllRead)
                            SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.ink,
                              ),
                            )
                          else
                            Icon(
                              CupertinoIcons.checkmark_alt_circle_fill,
                              size: 16,
                              color: canMarkAll
                                  ? colors.ink
                                  : colors.readInk.withValues(alpha: 0.45),
                            ),
                          SizedBox(width: spacing.xs),
                          Text(
                            'mark_all_read'.tr(),
                            style: textTheme.labelMedium?.copyWith(
                              color: canMarkAll
                                  ? colors.ink
                                  : colors.readInk.withValues(alpha: 0.45),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: spacing.xxs),
          Divider(height: 1, thickness: 1, color: colors.readBorder),
          // Keep radii referenced cleanly
          SizedBox(height: radii.sm * 0),
        ],
      ),
    );
  }
}

class _GlassCircleButton extends StatelessWidget {
  const _GlassCircleButton({
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.semanticColors;

    return Tooltip(
      message: tooltip,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        child: Center(
          child: Material(
            color: colors.tint,
            shape: CircleBorder(side: BorderSide(color: colors.unreadBorder)),
            child: InkWell(
              onTap: onTap,
              customBorder: const CircleBorder(),
              child: SizedBox(
                width: 42,
                height: 42,
                child: Center(child: child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
