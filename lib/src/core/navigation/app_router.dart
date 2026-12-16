import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/core/widgets/notification_opener.dart';
import 'package:momentum/src/core/widgets/notification_permission_watcher.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_celebration.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_watcher.dart';
import 'package:momentum/src/features/habits/presentation/screens/habit_detail_screen.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// The router of the app. Unknown addresses go home.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final router = GoRouter(
    // Toasts and dialogs without a context of their own use it.
    navigatorKey: AppToast.navigatorKey,
    routes: $appRoutes,
    onException: (_, _, router) => router.go(const HomeRoute().location),
  );
  ref.onDispose(router.dispose);
  return router;
}

/// The four tabs of the app.
@TypedGoRoute<HomeRoute>(path: '/')
class HomeRoute extends GoRouteData with $HomeRoute {
  /// The home.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationOpener(
        child: NotificationPermissionWatcher(
          child: AchievementWatcher(
            onUnlocked: announceAchievement,
            child: HomeShell(),
          ),
        ),
      );
}

/// The settings.
@TypedGoRoute<SettingsRoute>(path: '/settings')
class SettingsRoute extends GoRouteData with $SettingsRoute {
  /// The settings.
  const new();

  /// Identifies the screen.
  static const ValueKey<String> screenKey = ValueKey('settings');

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsScreen(key: screenKey);
}

/// One habit in detail.
@TypedGoRoute<HabitDetailRoute>(path: '/habits/:id')
class HabitDetailRoute extends GoRouteData with $HabitDetailRoute {
  /// The habit with [id].
  const new({required this.id});

  /// The habit shown.
  final String id;

  // A link may arrive before the habits have been read.
  @override
  Future<String?> redirect(BuildContext context, GoRouterState state) async {
    final container = ProviderScope.containerOf(context, listen: false);
    await container.read(appDataProvider.future);
    final habit = container.read(habitsViewModelProvider.notifier).byId(id);
    return habit == null ? const HomeRoute().location : null;
  }

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitDetailScreen(habitId: id);
}
