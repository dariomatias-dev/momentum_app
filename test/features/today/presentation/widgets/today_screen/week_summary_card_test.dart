import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/week_summary_card.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/pump_with_data.dart';

final _sunday = DateTime(2026, 12, 6, 10);
DateTime _day(int offset) => Dates.addDays(_sunday, offset);

void main() {
  const card = Scaffold(body: SingleChildScrollView(child: WeekSummaryCard()));

  testWidgets('recaps the week until dismissed', (tester) async {
    final habit = Habit(
      id: 'h',
      name: 'walk',
      createdAt: _day(-7),
    ).toggled(_day(-1)).toggled(_day(-2));
    final container = await pumpWithData(
      tester,
      card,
      overrides: appDataOverrides(
        tasks: [
          Task(id: 't', title: 'x', completedAt: _day(-1), createdAt: _day(-3)),
        ],
        habits: [habit],
        now: _sunday,
      ),
    );

    expect(find.text('Your week'), findsOneWidget);
    expect(find.text('tasks'), findsOneWidget);
    expect(find.text('check-ins'), findsOneWidget);
    expect(find.textContaining('from last week'), findsOneWidget);
    expect(find.textContaining('Best day: Saturday'), findsOneWidget);
    expect(find.textContaining('Strongest habit: walk ('), findsOneWidget);

    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pump();

    expect(find.text('Your week'), findsNothing);
    expect(
      container.read(currentSettingsProvider).dismissedSummary,
      '2026-11-30',
    );
  });

  testWidgets('says when the momentum did not change', (tester) async {
    Task done(String id, int day) =>
        Task(id: id, title: id, completedAt: _day(day), createdAt: _day(-20));
    await pumpWithData(
      tester,
      card,
      overrides: appDataOverrides(
        tasks: [done('a', 0), done('b', -7)],
        now: _sunday,
      ),
    );

    expect(find.text('Same as last week'), findsOneWidget);
  });

  testWidgets('the first week is not compared', (tester) async {
    await pumpWithData(
      tester,
      card,
      overrides: appDataOverrides(
        tasks: [
          Task(id: 'a', title: 'a', completedAt: _day(-1), createdAt: _day(-2)),
        ],
        now: _sunday,
      ),
    );

    expect(find.text('momentum'), findsOneWidget);
    expect(find.textContaining('last week'), findsNothing);
  });

  testWidgets('does not show during the week', (tester) async {
    await pumpWithData(tester, card, overrides: appDataOverrides());

    expect(find.text('Your week'), findsNothing);
  });
}
