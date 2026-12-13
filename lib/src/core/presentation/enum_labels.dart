import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/today/domain/day_stage.dart';

/// The name of a priority.
extension PriorityLabel on Priority {
  /// The name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    Priority.low => l10n.priorityLow,
    Priority.medium => l10n.priorityMedium,
    Priority.high => l10n.priorityHigh,
    Priority.urgent => l10n.priorityUrgent,
  };
}

/// The name of a category.
extension TaskCategoryLabel on TaskCategory {
  /// The name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    TaskCategory.personal => l10n.categoryPersonal,
    TaskCategory.work => l10n.categoryWork,
    TaskCategory.study => l10n.categoryStudy,
    TaskCategory.health => l10n.categoryHealth,
    TaskCategory.home => l10n.categoryHome,
    TaskCategory.errands => l10n.categoryErrands,
  };
}

/// The name of a theme color.
extension SeedPaletteLabel on SeedPalette {
  /// The name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    SeedPalette.blue => l10n.paletteBlue,
    SeedPalette.indigo => l10n.paletteIndigo,
    SeedPalette.teal => l10n.paletteTeal,
    SeedPalette.violet => l10n.paletteViolet,
    SeedPalette.rose => l10n.paletteRose,
    SeedPalette.amber => l10n.paletteAmber,
  };
}

/// The name of a palette style.
extension PaletteStyleLabel on PaletteStyle {
  /// The name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    PaletteStyle.fidelity => l10n.styleFidelity,
    PaletteStyle.tonal => l10n.styleTonal,
    PaletteStyle.vibrant => l10n.styleVibrant,
    PaletteStyle.expressive => l10n.styleExpressive,
  };
}

/// The name of a brightness choice.
extension ThemePreferenceLabel on ThemePreference {
  /// The name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    ThemePreference.system => l10n.themeSystem,
    ThemePreference.light => l10n.themeLight,
    ThemePreference.dark => l10n.themeDark,
  };
}

/// The name of a tab of the home.
extension HomeDestinationLabel on HomeDestination {
  /// The name in the language of [l10n].
  String label(AppLocalizations l10n) => switch (this) {
    HomeDestination.today => l10n.shellTodayTab,
    HomeDestination.tasks => l10n.shellTasksTab,
    HomeDestination.habits => l10n.shellHabitsTab,
    HomeDestination.stats => l10n.shellStatsTab,
  };
}

/// What is said about a day.
extension DayStageMessage on DayStage {
  /// The words in the language of [l10n].
  String message(AppLocalizations l10n) => switch (this) {
    DayStage.nothingPlanned => l10n.todayStageNothingPlanned,
    DayStage.notStarted => l10n.todayStageNotStarted,
    DayStage.started => l10n.todayStageStarted,
    DayStage.steady => l10n.todayStageSteady,
    DayStage.closing => l10n.todayStageClosing,
    DayStage.complete => l10n.todayStageComplete,
  };
}

/// What a milestone is called and what reaches it.
extension MilestoneLabel on Milestone {
  /// The name in the language of [l10n].
  String title(AppLocalizations l10n) => switch (this) {
    Milestone.habits3 => l10n.achievementHabits3Title,
    Milestone.tasks10 => l10n.achievementTasks10Title,
    Milestone.streak7 => l10n.achievementStreak7Title,
    Milestone.perfect1 => l10n.achievementPerfect1Title,
    Milestone.tasks100 => l10n.achievementTasks100Title,
    Milestone.streak30 => l10n.achievementStreak30Title,
    Milestone.perfect7 => l10n.achievementPerfect7Title,
    Milestone.streak100 => l10n.achievementStreak100Title,
    Milestone.tasks500 => l10n.achievementTasks500Title,
  };

  /// What it takes, in the language of [l10n].
  String description(AppLocalizations l10n) => switch (this) {
    Milestone.habits3 => l10n.achievementHabits3Description,
    Milestone.tasks10 => l10n.achievementTasks10Description,
    Milestone.streak7 => l10n.achievementStreak7Description,
    Milestone.perfect1 => l10n.achievementPerfect1Description,
    Milestone.tasks100 => l10n.achievementTasks100Description,
    Milestone.streak30 => l10n.achievementStreak30Description,
    Milestone.perfect7 => l10n.achievementPerfect7Description,
    Milestone.streak100 => l10n.achievementStreak100Description,
    Milestone.tasks500 => l10n.achievementTasks500Description,
  };
}
