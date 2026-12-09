import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/controllers/settings_controller.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_mock_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/filter_chips_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_empty_state.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_error_state.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_header.dart';
import 'package:url_launcher/url_launcher.dart';

/// Main single-screen notice board.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final noticesAsync = ref.watch(noticesControllerProvider);
    final themeMode = ref.watch(themeModeControllerProvider);
    final spacing = context.spacing;

    final currentState = noticesAsync.asData?.value;

    final colors = context.semanticColors;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[colors.backdropTop, colors.backdropBottom],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -90,
              right: -70,
              child: IgnorePointer(
                child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: <Color>[
                        colors.backdropGlow.withValues(alpha: 0.28),
                        colors.backdropGlow.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NoticesHeader(
                    unreadCount: currentState?.unreadCount ?? 0,
                    isMarkingAllRead: currentState?.isMarkingAllRead ?? false,
                    themeMode: themeMode,
                    onMarkAllRead: () => _handleMarkAllRead(context, ref),
                    onToggleLanguage: () => _handleToggleLanguage(context, ref),
                    onCycleThemeMode: () {
                      HapticFeedback.selectionClick();
                      ref
                          .read(themeModeControllerProvider.notifier)
                          .cycleThemeMode();
                    },
                    onOpenDebugSheet: kDebugMode
                        ? () => _showDebugSheet(context)
                        : null,
                  ),
                  Expanded(
                    child: noticesAsync.when(
                      loading: () => const NoticeSkeletonList(),
                      error: (error, _) {
                        final failure = error is NoticeFailure
                            ? error
                            : const NoticeFailure.unknown();
                        return NoticeErrorState(
                          failure: failure,
                          onRetry: () {
                            HapticFeedback.selectionClick();
                            ref
                                .read(noticesControllerProvider.notifier)
                                .reload();
                          },
                        );
                      },
                      data: (state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            FilterChipsBar(
                              activeFilter: state.filter,
                              selectedCategory: state.selectedCategory,
                              unreadCount: state.unreadCount,
                              onFilterChanged: (filter) {
                                HapticFeedback.selectionClick();
                                ref
                                    .read(noticesControllerProvider.notifier)
                                    .setFilter(filter);
                              },
                              onCategoryChanged: (category) {
                                HapticFeedback.selectionClick();
                                ref
                                    .read(noticesControllerProvider.notifier)
                                    .setCategory(category);
                              },
                            ),
                            Expanded(
                              child: RefreshIndicator(
                                onRefresh: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .refresh(),
                                child: _buildListContent(
                                  context,
                                  ref,
                                  state,
                                  spacing,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListContent(
    BuildContext context,
    WidgetRef ref,
    NoticesState state,
    AppSpacing spacing,
  ) {
    if (state.notices.isEmpty) {
      return const NoticeEmptyState(isAllCaughtUp: false);
    }

    final visible = state.visibleNotices;
    if (visible.isEmpty) {
      return NoticeEmptyState(
        isAllCaughtUp: true,
        onViewAll: () {
          final controller = ref.read(noticesControllerProvider.notifier);
          controller.setFilter(NoticeFilter.all);
          if (state.selectedCategory != null) {
            controller.setCategory(null);
          }
        },
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.sm,
        spacing.md,
        spacing.lg,
      ),
      itemCount: visible.length,
      separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
      itemBuilder: (context, index) {
        final notice = visible[index];
        final isExpanded = state.expandedIds.contains(notice.id);
        final isSaving = state.savingIds.contains(notice.id);

        return NoticeCard(
          key: ValueKey<String>(notice.id),
          notice: notice,
          isExpanded: isExpanded,
          isSaving: isSaving,
          onTap: () => _handleTapNotice(context, ref, notice.id),
          onSwipeToggleRead: () => _handleSwipeToggle(
            context,
            ref,
            notice.id,
            targetRead: !notice.isRead,
          ),
          onOpenLink: (url) => _handleOpenLink(context, url),
        );
      },
    );
  }

  Future<void> _handleTapNotice(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    HapticFeedback.selectionClick();
    final failure = await ref
        .read(noticesControllerProvider.notifier)
        .toggleNotice(id);
    if (failure != null && context.mounted) {
      _showSaveFailedSnackbar(
        context,
        message: 'save_failed_single'.tr(),
        onRetry: () async {
          final retryFailure = await ref
              .read(noticesControllerProvider.notifier)
              .retryMarkAsRead(id);
          if (retryFailure != null && context.mounted) {
            _showSaveFailedSnackbar(
              context,
              message: 'save_failed_single'.tr(),
              onRetry: () => ref
                  .read(noticesControllerProvider.notifier)
                  .retryMarkAsRead(id),
            );
          }
        },
      );
    }
  }

  Future<void> _handleMarkAllRead(BuildContext context, WidgetRef ref) async {
    HapticFeedback.lightImpact();
    final failure = await ref
        .read(noticesControllerProvider.notifier)
        .markAllRead();
    if (failure != null && context.mounted) {
      _showSaveFailedSnackbar(
        context,
        message: 'save_failed_all'.tr(),
        onRetry: () => _handleMarkAllRead(context, ref),
      );
    }
  }

  Future<void> _handleSwipeToggle(
    BuildContext context,
    WidgetRef ref,
    String id, {
    required bool targetRead,
  }) async {
    HapticFeedback.lightImpact();
    final failure = await ref
        .read(noticesControllerProvider.notifier)
        .setReadFromSwipe(id, isRead: targetRead);

    if (!context.mounted) return;
    if (failure != null) {
      _showSaveFailedSnackbar(
        context,
        message: 'save_failed_single'.tr(),
        onRetry: () =>
            _handleSwipeToggle(context, ref, id, targetRead: targetRead),
      );
      return;
    }

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          targetRead ? 'marked_read_undo'.tr() : 'marked_unread_undo'.tr(),
        ),
        action: SnackBarAction(
          label: 'undo'.tr(),
          onPressed: () {
            ref
                .read(noticesControllerProvider.notifier)
                .setReadFromSwipe(id, isRead: !targetRead);
          },
        ),
      ),
    );
  }

  Future<void> _handleToggleLanguage(
    BuildContext context,
    WidgetRef ref,
  ) async {
    HapticFeedback.selectionClick();
    final nextLocale =
        context.locale.languageCode == AppLocales.bangla.languageCode
        ? AppLocales.english
        : AppLocales.bangla;
    await context.setLocale(nextLocale);
    await ref.read(localeControllerProvider.notifier).setLocale(nextLocale);
  }

  Future<void> _handleOpenLink(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null ||
        !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        final messenger = ScaffoldMessenger.of(context);
        messenger.clearSnackBars();
        messenger.showSnackBar(
          SnackBar(content: Text('attachment_open_failed'.tr())),
        );
      }
    }
  }

  void _showSaveFailedSnackbar(
    BuildContext context, {
    required String message,
    required VoidCallback onRetry,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(label: 'retry'.tr(), onPressed: onRetry),
      ),
    );
  }

  void _showDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => const DebugMockSheet(),
    );
  }
}
