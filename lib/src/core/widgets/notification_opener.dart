import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/navigation/navigators/habit_detail_navigator.dart';
import 'package:momentum/src/core/navigation/navigators/home_navigator.dart';
import 'package:momentum/src/core/notifications/notification_payload.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';

/// Takes the user to what a tapped notification is about, whether it started
/// the app or came while it was open. Sits over the home.
class NotificationOpener extends ConsumerStatefulWidget {
  /// Opens what is tapped, over [child].
  const new({required this.child, super.key});

  /// The home.
  final Widget child;

  @override
  ConsumerState<NotificationOpener> createState() => _NotificationOpenerState();
}

class _NotificationOpenerState extends ConsumerState<NotificationOpener> {
  @override
  void initState() {
    super.initState();
    // After the first frame, when there is somewhere to navigate from.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_listen());
    });
  }

  Future<void> _listen() async {
    try {
      await ref.read(notificationServiceProvider).listen(_open);
    } on Object catch (error, stackTrace) {
      if (!mounted) return;
      ref
          .read(errorReporterProvider)
          .report(error, stackTrace, context: 'Listening to notifications');
    }
  }

  void _open(NotificationPayload payload) {
    if (!mounted) return;
    final tabs = ref.read(homeTabProvider.notifier);
    switch (payload) {
      case HabitPayload(:final id):
        unawaited(HabitDetailNavigator.openHabit(context, id));
      case TaskPayload():
        tabs.select(HomeDestination.tasks);
        HomeNavigator.goToHome(context);
      case SummaryPayload():
        tabs.select(HomeDestination.stats);
        HomeNavigator.goToHome(context);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
