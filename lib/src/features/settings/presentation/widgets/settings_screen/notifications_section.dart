import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/permissions/notification_permission_status.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/notification_prompt.dart';
import 'package:momentum/src/features/settings/presentation/view_models/notification_permission_view_model.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';

/// Reminders, the weekly summary and the warning that they are blocked.
class NotificationsSection extends ConsumerWidget {
  /// The notification choices.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    final intents = ref.read(settingsViewModelProvider.notifier);
    final status = ref.watch(notificationPermissionViewModelProvider);
    final error = Theme.of(context).colorScheme.error;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(l10n.settingsNotificationsTitle),
        SegmentedGroup(
          children: [
            SwitchTile(
              icon: Icons.notifications_rounded,
              title: l10n.settingsReminders,
              subtitle: l10n.settingsRemindersHint,
              value: settings.notifications,
              // Turning on goes through the permission, which sets it.
              onChanged: (on) => on
                  ? unawaited(ensureNotifications(context))
                  : intents.setNotifications(value: false),
            ),
            SwitchTile(
              icon: Icons.auto_graph_rounded,
              title: l10n.settingsWeeklySummary,
              subtitle: l10n.settingsWeeklySummaryHint,
              value: settings.weeklySummary,
              onChanged: settings.notifications
                  ? (on) => intents.setWeeklySummary(value: on)
                  : null,
            ),
            if (settings.notifications && !status.allowed)
              ListTile(
                leading: Icon(Icons.notifications_off_rounded, color: error),
                title: Text(
                  l10n.settingsNotificationsBlocked,
                  style: TextStyle(color: error),
                ),
                subtitle: Text(
                  status == NotificationPermissionStatus.permanentlyDenied
                      ? l10n.settingsNotificationsOpenSettings
                      : l10n.settingsNotificationsAllow,
                ),
                trailing: const Icon(Icons.open_in_new_rounded),
                onTap: () => unawaited(ensureNotifications(context)),
              ),
          ],
        ),
      ],
    );
  }
}
