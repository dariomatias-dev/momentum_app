import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

/// How a priority looks. Shape, color and name together tell it, never the
/// color alone.
extension PriorityVisuals on Priority {
  /// The shape of the marker.
  MShape get shape => switch (this) {
    Priority.low => MShape.circle,
    Priority.medium => MShape.softSquare,
    Priority.high => MShape.cookie4,
    Priority.urgent => MShape.burst,
  };

  /// The color of the marker in [scheme].
  Color color(ColorScheme scheme) => switch (this) {
    Priority.low => scheme.outline,
    Priority.medium => scheme.secondary,
    Priority.high => scheme.tertiary,
    Priority.urgent => scheme.error,
  };
}

/// How a category looks.
extension TaskCategoryVisuals on TaskCategory {
  /// Its icon.
  IconData get icon => switch (this) {
    TaskCategory.personal => Icons.person_rounded,
    TaskCategory.work => Icons.work_rounded,
    TaskCategory.study => Icons.school_rounded,
    TaskCategory.health => Icons.favorite_rounded,
    TaskCategory.home => Icons.home_rounded,
    TaskCategory.errands => Icons.shopping_bag_rounded,
  };
}

/// The icons a habit can use, by stored key.
const habitIcons = <String, IconData>{
  'water': Icons.water_drop_rounded,
  'run': Icons.directions_run_rounded,
  'book': Icons.menu_book_rounded,
  'meditate': Icons.self_improvement_rounded,
  'sleep': Icons.bedtime_rounded,
  'food': Icons.restaurant_rounded,
  'fitness': Icons.fitness_center_rounded,
  'walk': Icons.directions_walk_rounded,
  'code': Icons.code_rounded,
  'music': Icons.music_note_rounded,
  'write': Icons.edit_note_rounded,
  'plant': Icons.eco_rounded,
  'sun': Icons.wb_sunny_rounded,
  'language': Icons.translate_rounded,
  'bike': Icons.directions_bike_rounded,
  'pill': Icons.medication_rounded,
  'phone_off': Icons.phonelink_erase_rounded,
  'heart': Icons.favorite_rounded,
  'brush': Icons.brush_rounded,
  'money': Icons.savings_rounded,
  'clean': Icons.cleaning_services_rounded,
  'pets': Icons.pets_rounded,
  'tea': Icons.emoji_food_beverage_rounded,
  'star': Icons.star_rounded,
};

/// How a habit looks.
extension HabitVisuals on Habit {
  /// The icon of its key; a star for a key not known.
  IconData get icon => habitIcons[iconKey] ?? Icons.star_rounded;

  /// The shape of its key; the default shape for a key not known.
  MShape get shape => MShape.byName(shapeKey);

  /// How far [count] is from the goal, such as "3/8 glasses".
  String countLabel(int count) =>
      '$count/$target${unit.isEmpty ? '' : ' $unit'}';
}

/// The icons of a tab of the home.
extension HomeDestinationVisuals on HomeDestination {
  /// Its icon while another tab is shown.
  IconData get icon => switch (this) {
    HomeDestination.today => Icons.wb_sunny_outlined,
    HomeDestination.tasks => Icons.check_circle_outline_rounded,
    HomeDestination.habits => Icons.spa_outlined,
    HomeDestination.stats => Icons.insights_outlined,
  };

  /// Its icon while the tab is shown.
  IconData get selectedIcon => switch (this) {
    HomeDestination.today => Icons.wb_sunny_rounded,
    HomeDestination.tasks => Icons.check_circle_rounded,
    HomeDestination.habits => Icons.spa_rounded,
    HomeDestination.stats => Icons.insights_rounded,
  };
}

/// How the milestones of a kind look.
extension AchievementKindVisuals on AchievementKind {
  /// Its icon once reached.
  IconData get icon => switch (this) {
    AchievementKind.streak => Icons.local_fire_department_rounded,
    AchievementKind.tasks => Icons.task_alt_rounded,
    AchievementKind.perfectDays => Icons.wb_sunny_rounded,
    AchievementKind.habits => Icons.self_improvement_rounded,
  };

  /// The shape of its badge.
  MShape get shape => switch (this) {
    AchievementKind.streak => MShape.sunny,
    AchievementKind.tasks => MShape.cookie12,
    AchievementKind.perfectDays => MShape.flower,
    AchievementKind.habits => MShape.clover8,
  };
}

/// The arrow of a change of momentum, flat when it did not move.
IconData momentumTrend(int delta) => switch (delta) {
  0 => Icons.trending_flat_rounded,
  > 0 => Icons.trending_up_rounded,
  _ => Icons.trending_down_rounded,
};
