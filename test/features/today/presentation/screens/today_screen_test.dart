import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/screens/today_screen.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/plan_tomorrow_card.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_hero.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/week_summary_card.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/welcome_card.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/use_window.dart';

final _tuesday = DateTime(2026, 12, 8, 10);
final _sunday = DateTime(2026, 12, 6, 19);

Task _task(DateTime now) =>
    Task(id: 't', title: 'a task', due: Dates.dayOf(now), createdAt: now);
Habit _habit(DateTime now) => Habit(
  id: 'h',
  name: 'a habit',
  createdAt: Dates.addDays(now, -7),
).toggled(Dates.addDays(now, -1));

void main() {
  Widget screen() => Scaffold(
    body: TodayScreen(
      onNewTask: () {},
      onNewHabit: () {},
      habitBuilder: (habit) => Text(habit.name),
    ),
  );

  Future<void> pump(
    WidgetTester tester, {
    required DateTime now,
    bool data = true,
    Widget? widget,
  }) async {
    await pumpWithData(
      tester,
      widget ?? screen(),
      overrides: appDataOverrides(
        tasks: data ? [_task(now)] : [],
        habits: data ? [_habit(now)] : [],
        now: now,
      ),
    );
  }

  testWidgets('greets a new install', (tester) async {
    useWindow(tester);

    await pump(tester, now: _tuesday, data: false);

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Tuesday, December 8'), findsOneWidget);
    expect(find.byType(WelcomeCard), findsOneWidget);
    expect(find.byType(TodayHero), findsNothing);
  });

  testWidgets('shows the progress, the habits and the tasks', (tester) async {
    useWindow(tester);

    await pump(tester, now: _tuesday);

    expect(find.byType(TodayHero), findsOneWidget);
    expect(find.text('a habit'), findsOneWidget);
    expect(find.text('a task'), findsOneWidget);
    expect(find.byType(WelcomeCard), findsNothing);
    expect(find.byType(PlanTomorrowCard), findsNothing);
    expect(find.byType(WeekSummaryCard), findsNothing);
  });

  testWidgets('offers the plan and the recap on a Sunday evening', (
    tester,
  ) async {
    useWindow(tester, const Size(412, 2000));

    await pump(tester, now: _sunday);

    expect(find.byType(PlanTomorrowCard), findsOneWidget);
    expect(find.byType(WeekSummaryCard), findsOneWidget);
  });

  testWidgets('puts the tasks beside the overview when wide', (tester) async {
    useWindow(tester, const Size(1200, 900));

    await pump(tester, now: _tuesday);

    expect(
      tester.getTopLeft(find.text('a task')).dx,
      greaterThan(tester.getTopRight(find.byType(TodayHero)).dx),
    );
  });

  testWidgets('marking a habit does not rebuild the page', (tester) async {
    useWindow(tester);
    final page = screen();
    final container = await pumpWithData(
      tester,
      page,
      overrides: appDataOverrides(habits: [_habit(_tuesday)], now: _tuesday),
    );
    final scroll = tester.widget<CustomScrollView>(
      find.byType(CustomScrollView),
    );
    final hero = tester.widget<HeroSurface>(find.byType(HeroSurface));

    container.read(habitsViewModelProvider.notifier).toggleDay('h');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(
      tester.widget<CustomScrollView>(find.byType(CustomScrollView)),
      same(scroll),
    );
    // The card is redrawn: the day became complete.
    expect(
      tester.widget<HeroSurface>(find.byType(HeroSurface)),
      isNot(same(hero)),
    );
  });
}
