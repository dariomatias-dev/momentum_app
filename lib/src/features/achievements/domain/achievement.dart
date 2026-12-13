/// What an achievement counts.
enum AchievementKind {
  /// Longest run of a habit.
  streak,

  /// Tasks completed.
  tasks,

  /// Days with every due habit done.
  perfectDays,

  /// Habits created.
  habits,
}

/// The milestones, in the order they are listed.
///
/// The names are the stored ids.
enum Milestone {
  /// Create 3 habits.
  habits3(AchievementKind.habits, 3),

  /// Complete 10 tasks.
  tasks10(AchievementKind.tasks, 10),

  /// Keep a habit for 7 days.
  streak7(AchievementKind.streak, 7),

  /// Have one perfect day.
  perfect1(AchievementKind.perfectDays, 1),

  /// Complete 100 tasks.
  tasks100(AchievementKind.tasks, 100),

  /// Keep a habit for 30 days.
  streak30(AchievementKind.streak, 30),

  /// Have 7 perfect days.
  perfect7(AchievementKind.perfectDays, 7),

  /// Keep a habit for 100 days.
  streak100(AchievementKind.streak, 100),

  /// Complete 500 tasks.
  tasks500(AchievementKind.tasks, 500);

  new(this.kind, this.goal);

  /// What it counts.
  final AchievementKind kind;

  /// Count that unlocks it.
  final int goal;
}

/// A milestone with the progress made towards it.
class Achievement {
  /// [milestone] at [value].
  const new(this.milestone, this.value);

  /// The milestone.
  final Milestone milestone;

  /// Count reached so far.
  final int value;

  /// Stable identifier, kept in the settings once celebrated.
  String get id => milestone.name;

  /// Whether the goal was reached.
  bool get unlocked => value >= milestone.goal;

  /// Progress from 0 to 1.
  double get ratio => (value / milestone.goal).clamp(0, 1);
}
