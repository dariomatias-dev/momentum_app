import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/settings/presentation/view_models/notification_permission_view_model.dart';

/// Makes sure reminders can be delivered before one is set, walking the user
/// through the permission. Returns whether they can right now.
Future<bool> ensureNotifications(BuildContext context) async {
  final permission = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(notificationPermissionViewModelProvider.notifier);
  final outcome = await permission.ensureNotifications(
    explain: () => _explain(context),
  );
  if (!context.mounted) return false;
  final l10n = context.l10n;

  switch (outcome) {
    case NotificationSetup.turnedOn:
      announceRemindersOn(context);
      return true;
    case NotificationSetup.alreadyOn:
      return true;
    case NotificationSetup.declined:
      return false;
    case NotificationSetup.denied:
      AppToast.show(
        context,
        l10n.reminderDeniedToast,
        icon: Icons.notifications_off_rounded,
        actionLabel: l10n.commonRetry,
        onAction: () {
          // The screen that asked may be gone by now.
          final current = context.mounted
              ? context
              : AppToast.navigatorKey.currentContext;
          if (current != null) unawaited(ensureNotifications(current));
        },
      );
      return false;
    case NotificationSetup.blocked:
      final open = await showConfirmDialog(
        context,
        title: l10n.reminderBlockedTitle,
        message: l10n.reminderBlockedMessage,
        confirmLabel: l10n.reminderOpenSettings,
        cancelLabel: l10n.commonNotNow,
        confirmIcon: Icons.open_in_new_rounded,
        icon: Icons.notifications_off_rounded,
      );
      if (open) await permission.openSystemSettings();
      return false;
  }
}

/// Says that reminders were turned on.
void announceRemindersOn(BuildContext context) => AppToast.show(
  context,
  context.l10n.reminderEnabled,
  icon: Icons.notifications_active_rounded,
  tone: ToastTone.success,
);

/// Says why before the system asks, so the request has context.
Future<bool> _explain(BuildContext context) async {
  final accepted = await showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    builder: (sheet) {
      final scheme = Theme.of(sheet).colorScheme;
      final text = Theme.of(sheet).textTheme;
      final l10n = sheet.l10n;

      return Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lgXl,
          0,
          AppSpacing.lgXl,
          sheetBottomGap(sheet),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShapeIcon(
              shape: MShape.cookie9,
              color: scheme.primaryContainer,
              icon: Icons.notifications_active_rounded,
              iconColor: scheme.onPrimaryContainer,
              size: AppSizes.glyphXl,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.reminderPromptTitle,
              style: text.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.reminderPromptMessage,
              style: text.bodyMedium!.copyWith(color: scheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lgXl),
            Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(
                  child: TextButton(
                    clipBehavior: Clip.antiAlias,
                    onPressed: () => Navigator.pop(sheet, false),
                    child: Text(l10n.commonNotNow),
                  ),
                ),
                Expanded(
                  child: FilledButton(
                    clipBehavior: Clip.antiAlias,
                    onPressed: () => Navigator.pop(sheet, true),
                    child: Text(l10n.commonContinue),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
  return accepted ?? false;
}
