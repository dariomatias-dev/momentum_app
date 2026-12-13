import 'package:flutter/widgets.dart';
import 'package:momentum/src/core/navigation/app_router.dart';

/// Navigation to a habit.
abstract final class HabitDetailNavigator {
  /// Shows the habit with [id] over the current screen.
  static Future<void> openHabit(BuildContext context, String id) =>
      HabitDetailRoute(id: id).push<void>(context);
}
