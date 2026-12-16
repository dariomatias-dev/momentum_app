import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/permissions/permission_watcher.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/widgets/notification_prompt.dart';
import 'package:momentum/src/features/settings/presentation/view_models/notification_permission_view_model.dart';

/// Keeps the notification permission up to date over [child], and says how a
/// trip to the system settings ended.
class NotificationPermissionWatcher extends ConsumerStatefulWidget {
  /// Watches over [child].
  const new({required this.child, super.key});

  /// The app being used.
  final Widget child;

  @override
  ConsumerState<NotificationPermissionWatcher> createState() =>
      _NotificationPermissionWatcherState();
}

class _NotificationPermissionWatcherState
    extends ConsumerState<NotificationPermissionWatcher> {
  @override
  void initState() {
    super.initState();
    // After the first frame: providers can't change while the tree builds.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(
        ref.read(notificationPermissionViewModelProvider.notifier).refresh(),
      );
    });
  }

  Future<void> _resume() async {
    final outcome = await ref
        .read(notificationPermissionViewModelProvider.notifier)
        .resume();
    if (!mounted) return;
    switch (outcome) {
      case NotificationSetup.turnedOn:
        announceRemindersOn(context);
      case NotificationSetup.blocked:
        AppToast.show(
          context,
          context.l10n.reminderStillBlocked,
          icon: Icons.notifications_off_rounded,
        );
      case _:
        break;
    }
  }

  @override
  Widget build(BuildContext context) => PermissionWatcher(
    onResume: () => unawaited(_resume()),
    child: widget.child,
  );
}
