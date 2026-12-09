import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/network/dio_provider.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

/// Debug-only bottom sheet to arm one-shot mock failures, empty state, or reset.
class DebugMockSheet extends ConsumerStatefulWidget {
  const DebugMockSheet({super.key});

  @override
  ConsumerState<DebugMockSheet> createState() => _DebugMockSheetState();
}

class _DebugMockSheetState extends ConsumerState<DebugMockSheet> {
  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final colors = context.semanticColors;
    final textTheme = Theme.of(context).textTheme;
    final config = ref.watch(mockConfigProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(spacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('debug_title'.tr(), style: textTheme.titleLarge),
            SizedBox(height: spacing.sm),
            SwitchListTile(
              title: Text('debug_fail_next_load'.tr()),
              subtitle: config.failNextLoadOnce
                  ? Text(
                      'debug_armed'.tr(),
                      style: textTheme.bodySmall?.copyWith(color: colors.alert),
                    )
                  : null,
              value: config.failNextLoadOnce,
              onChanged: (value) {
                setState(() {
                  if (value) {
                    config.armFailNextLoad();
                  } else {
                    config.disarmAll();
                  }
                });
              },
            ),
            SwitchListTile(
              title: Text('debug_fail_next_save'.tr()),
              subtitle: config.failNextSaveOnce
                  ? Text(
                      'debug_armed'.tr(),
                      style: textTheme.bodySmall?.copyWith(color: colors.alert),
                    )
                  : null,
              value: config.failNextSaveOnce,
              onChanged: (value) {
                setState(() {
                  if (value) {
                    config.armFailNextSave();
                  } else {
                    config.disarmAll();
                  }
                });
              },
            ),
            SwitchListTile(
              title: Text('debug_empty_response'.tr()),
              subtitle: config.returnEmptyNextLoadOnce
                  ? Text(
                      'debug_armed'.tr(),
                      style: textTheme.bodySmall?.copyWith(color: colors.alert),
                    )
                  : null,
              value: config.returnEmptyNextLoadOnce,
              onChanged: (value) {
                setState(() {
                  if (value) {
                    config.armEmptyNextLoad();
                  } else {
                    config.disarmAll();
                  }
                });
              },
            ),
            SizedBox(height: spacing.xs),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  ref
                      .read(noticesControllerProvider.notifier)
                      .resetAllReadState();
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 48),
                ),
                icon: const Icon(CupertinoIcons.arrow_counterclockwise),
                label: Text('debug_reset_read_state'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
