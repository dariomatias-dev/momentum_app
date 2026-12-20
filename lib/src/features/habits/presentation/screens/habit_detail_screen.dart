import 'package:app_ui/app_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/bottom_clearance.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_detail_stats.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/detail_actions.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/history_calendar.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/stats_row.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/streak_section.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_detail_screen/weekday_section.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/habit_editor_sheet.dart';

/// One habit, the whole screen in its own palette.
class HabitDetailScreen extends ConsumerStatefulWidget {
  /// The habit with [habitId].
  const new({required this.habitId, super.key});

  /// Which habit is shown.
  final String habitId;

  @override
  ConsumerState<HabitDetailScreen> createState() => _HabitDetailScreenState();
}

class _HabitDetailScreenState extends ConsumerState<HabitDetailScreen> {
  static const _summaryFlex = 5;
  static const _historyFlex = 6;

  final GlobalKey _bar = GlobalKey();
  final GlobalKey _streak = GlobalKey();
  bool _avatarInSight = true;
  bool _measuring = false;

  String get habitId => widget.habitId;

  // A hero flies from where its widget is laid out, even under the pinned
  // bar or past the edge, and is drawn over everything on the way back.
  bool _onScroll(Notification notification) {
    if (notification is! ScrollNotification &&
        notification is! ScrollMetricsNotification) {
      return false;
    }
    if (!_measuring) {
      _measuring = true;
      // Scrolling is reported before the new layout.
      WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    }
    return false;
  }

  void _measure() {
    _measuring = false;
    if (!mounted) return;
    final bar = _bar.currentContext?.findRenderObject() as RenderSliver?;
    final streak = _streak.currentContext?.findRenderObject() as RenderBox?;
    var inSight = false;
    if (bar?.geometry != null && streak != null && streak.attached) {
      final viewport = RenderAbstractViewport.of(streak) as RenderBox;
      final barBottom =
          viewport.localToGlobal(Offset.zero).dy + bar!.geometry!.paintExtent;
      inSight = streak.localToGlobal(Offset.zero).dy >= barBottom;
    }
    if (inSight != _avatarInSight) setState(() => _avatarInSight = inSight);
  }

  @override
  Widget build(BuildContext context) {
    final habit = ref.watch(
      habitsViewModelProvider.select(
        (habits) => habits.where((habit) => habit.id == habitId).firstOrNull,
      ),
    );
    final stats = ref.watch(habitDetailStatsProvider(habitId));
    // Deleted while open: nothing left to show.
    if (habit == null || stats == null) return const Scaffold();
    final base = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    const gap = SizedBox(height: AppSpacing.smMd);
    final wide = TwoPaneSliver.fits(context);
    final historyHeader = wide ? SectionHeader.top : SectionHeader.new;
    final summary = [
      StreakSection(
        key: _streak,
        habit: habit,
        stats: stats,
        avatarFlies: _avatarInSight,
      ),
      gap,
      DetailActions(habit: habit, stats: stats),
      gap,
      StatsRow(stats: stats),
    ];
    final history = [
      historyHeader(l10n.habitHistoryTitle),
      HistoryCalendar(habit: habit, stats: stats),
      SectionHeader(l10n.habitWeekdayTitle),
      WeekdaySection(stats: stats),
    ];

    return Theme(
      data: AppTheme.accented(base, HabitColors.of(habit.hue, base.brightness)),
      child: Builder(
        builder: (context) => Scaffold(
          backgroundColor: Theme.of(context).colorScheme.canvas,
          body: ReadableWidth(
            maxWidth: wide ? AppBreakpoints.page : AppBreakpoints.readable,
            child: NotificationListener(
              onNotification: _onScroll,
              child: CustomScrollView(
                slivers: [
                  SliverAppBar.medium(
                    key: _bar,
                    title: Text(habit.name),
                    actions: [
                      IconButton.filledTonal(
                        tooltip: l10n.habitEditTooltip,
                        icon: const Icon(Icons.edit_rounded),
                        onPressed: () => showHabitEditor(context, habit: habit),
                      ),
                      OverflowMenuButton(
                        tooltip: l10n.commonMoreOptions,
                        items: [
                          OverflowMenuItem(
                            icon: Icons.delete_outline_rounded,
                            label: l10n.habitDelete,
                            destructive: true,
                            onPressed: () async {
                              final navigator = Navigator.of(context);
                              final gone = await deleteHabit(
                                context,
                                ref,
                                habit,
                              );
                              if (gone) await navigator.maybePop();
                            },
                          ),
                        ],
                      ),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                  ),
                  if (wide)
                    TwoPaneSliver(
                      startFlex: _summaryFlex,
                      endFlex: _historyFlex,
                      start: SliverList.list(children: summary),
                      end: SliverList.list(children: history),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      sliver: SliverList.list(
                        children: [...summary, ...history],
                      ),
                    ),
                  const BottomClearance(fab: false),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
