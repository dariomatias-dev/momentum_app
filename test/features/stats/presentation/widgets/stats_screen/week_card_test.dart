import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/week_summary.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/week_card.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  Future<void> pump(WidgetTester tester, {DateTime? day, Habit? habit}) =>
      pumpApp(
        tester,
        Scaffold(
          body: WeekCard(
            summary: WeekSummary(
              score: 0,
              delta: 0,
              tasksDone: 0,
              habitChecks: 0,
              bestDay: day,
              strongestHabit: habit,
              strongestRate: 0.857,
            ),
          ),
        ),
      );

  testWidgets('names the best day and the strongest habit', (tester) async {
    await pump(
      tester,
      day: DateTime(2026, 12, 7),
      habit: Habit(id: 'h', name: 'Water', createdAt: DateTime(2026)),
    );

    expect(find.text('Best day: Monday'), findsOneWidget);
    expect(find.text('Strongest habit: Water · 86%'), findsOneWidget);
  });

  testWidgets('leaves out what the week does not have', (tester) async {
    await pump(tester);

    expect(find.byType(IconLabel), findsNothing);
  });
}
