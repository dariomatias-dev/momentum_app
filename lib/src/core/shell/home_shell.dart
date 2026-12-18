import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/navigation/navigators/habit_detail_navigator.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/create_fab.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/nav_destination.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/rail_create_button.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/sheet_warm_up.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievements_grid.dart';
import 'package:momentum/src/features/habits/presentation/screens/habits_screen.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/habit_editor_sheet.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_pebble.dart';
import 'package:momentum/src/features/stats/presentation/screens/stats_screen.dart';
import 'package:momentum/src/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/task_editor_sheet.dart';
import 'package:momentum/src/features/today/presentation/screens/today_screen.dart';

/// The home: one page per [HomeDestination], swiped between. A page is kept
/// once built, so coming back to it costs nothing and keeps its scroll.
///
/// Compact windows navigate with a bar at the bottom; wider ones with a rail
/// at the side.
class HomeShell extends ConsumerStatefulWidget {
  /// The home with [pages], one for each destination.
  const new({
    super.key,
    this.pages,
    this.sheets = const [],
    this.onNewTask,
    this.onNewHabit,
  });

  /// What to build ahead, so it opens smoothly later.
  final List<Widget> sheets;

  /// Starts a new task; opens the task editor when null.
  final VoidCallback? onNewTask;

  /// Starts a new habit.
  final VoidCallback? onNewHabit;

  /// The pages, in the order of the destinations. The app's own when null.
  final List<Widget>? pages;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  // Below this height the rail no longer fits and scrolls.
  static const _scrollingRailHeight = 560.0;
  static const _railAlignment = -0.6;

  // Distance from the end of a list at which the button comes back.
  static const _endOfList = 8.0;

  bool _fabShown = true;
  late final VoidCallback _newTask =
      widget.onNewTask ?? () => unawaited(showTaskEditor(context));
  late final VoidCallback _newHabit =
      widget.onNewHabit ?? () => unawaited(showHabitEditor(context));
  void _openHabit(String id) =>
      unawaited(HabitDetailNavigator.openHabit(context, id));
  // Kept, so rebuilding the shell doesn't rebuild the pages.
  late final List<Widget> _screens =
      widget.pages ??
      [
        TodayScreen(
          onNewTask: _newTask,
          onNewHabit: _newHabit,
          habitBuilder: (habit) =>
              HabitPebble(habit: habit, onOpen: () => _openHabit(habit.id)),
        ),
        TasksScreen(onNewTask: _newTask),
        HabitsScreen(onNewHabit: _newHabit, onOpenHabit: _openHabit),
        StatsScreen(
          onOpenHabit: _openHabit,
          achievementsBuilder: (achievements) =>
              AchievementsGrid(achievements: achievements),
        ),
      ];
  late int _index = ref.read(homeTabProvider).index;
  late final _pages = PageController(initialPage: _index);
  late final _position = ValueNotifier<double>(_index.toDouble());

  @override
  void initState() {
    super.initState();
    _pages.addListener(_followPages);
  }

  @override
  void dispose() {
    _pages.dispose();
    _position.dispose();
    super.dispose();
  }

  void _followPages() => _position.value = _pages.page ?? _position.value;

  void _select(int index) =>
      ref.read(homeTabProvider.notifier).select(HomeDestination.values[index]);

  void _onPageChanged(int index) {
    if (index == _index) return;
    setState(() {
      _index = index;
      _fabShown = true;
    });
    context.haptic(HapticKind.selection);
    FocusManager.instance.primaryFocus?.unfocus();
    ref.read(homeTabProvider.notifier).select(HomeDestination.values[index]);
  }

  // The create button gets out of the way of a list being read and comes back
  // on scrolling up or at its end.
  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    var shown = _fabShown;
    if (notification is UserScrollNotification) {
      shown = switch (notification.direction) {
        ScrollDirection.reverse => false,
        ScrollDirection.forward => true,
        ScrollDirection.idle => shown,
      };
    }
    if (notification.metrics.extentAfter < _endOfList) shown = true;
    if (shown != _fabShown) setState(() => _fabShown = shown);
    return false;
  }

  // Sliding across several pages would build each one on the way.
  void _show(int index) {
    if (index == _index) return;
    if (Motion.reduced(context) || (index - _index).abs() > 1) {
      _pages.jumpToPage(index);
    } else {
      _pages.animateToPage(
        index,
        duration: Durations.medium4,
        curve: Easing.emphasizedDecelerate,
      );
    }
  }

  // Lists of one column stay at reading width; the others may grow further.
  static double _maxWidth(HomeDestination destination) =>
      destination == HomeDestination.tasks
      ? AppBreakpoints.readable
      : AppBreakpoints.page;

  @override
  Widget build(BuildContext context) {
    ref.listen(homeTabProvider, (_, next) => _show(next.index));

    final size = MediaQuery.sizeOf(context);
    final wide = !WindowClass.of(size.width).isCompact;
    List<NavDestination> destinations(BuildContext context) => [
      for (final destination in HomeDestination.values)
        NavDestination(
          label: destination.label(context.l10n),
          icon: destination.icon,
          selectedIcon: destination.selectedIcon,
        ),
    ];

    final pages = NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: PageView(
        controller: _pages,
        onPageChanged: _onPageChanged,
        children: [
          for (final destination in HomeDestination.values)
            PageKeepAlive(
              child: ReadableWidth(
                maxWidth: _maxWidth(destination),
                child: _screens[destination.index],
              ),
            ),
        ],
      ),
    );

    // Only the bar and the rail follow the selection, so the pages aren't
    // rebuilt. The pages keep their place in the tree when the window changes
    // size, and with it their state.
    final scaffold = Scaffold(
      bottomNavigationBar: wide
          ? null
          : Consumer(
              builder: (context, ref, _) => AppNavigationBar(
                destinations: destinations(context),
                position: _position,
                selectedIndex: ref.watch(homeTabProvider).index,
                onSelected: _select,
              ),
            ),
      body: Row(
        children: [
          if (wide)
            Consumer(
              builder: (context, ref, _) => NavigationRail(
                selectedIndex: ref.watch(homeTabProvider).index,
                onDestinationSelected: _select,
                groupAlignment: _railAlignment,
                scrollable: size.height < _scrollingRailHeight,
                leading: SafeArea(
                  bottom: false,
                  child: RailCreateButton(
                    onNewTask: _newTask,
                    onNewHabit: _newHabit,
                  ),
                ),
                destinations: [
                  for (final item in destinations(context))
                    NavigationRailDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.selectedIcon),
                      label: Text(item.label),
                    ),
                ],
              ),
            ),
          Expanded(key: const ValueKey('pages'), child: pages),
        ],
      ),
    );

    return Stack(
      children: [
        SheetWarmUp(sheets: widget.sheets),
        scaffold,
        // The rail has its own create button.
        if (!wide)
          CreateFab(
            // There is nothing to create from the statistics.
            visible: _fabShown && _index != HomeDestination.stats.index,
            onNewTask: _newTask,
            onNewHabit: _newHabit,
          ),
      ],
    );
  }
}
