import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/presentation/widgets/stats_screen/habit_consistency_card.dart';

import '../../../../../helpers/pump_app.dart';

Habit _habit(String id) => Habit(id: id, name: id, createdAt: DateTime(2026));

void main() {
  testWidgets('shows the rate of each habit and opens the one tapped', (
    tester,
  ) async {
    final opened = <String>[];
    await pumpApp(
      tester,
      Scaffold(
        body: HabitConsistencyCard(
          rates: [(_habit('Water'), 0.9), (_habit('Read'), 0.5)],
          onOpenHabit: opened.add,
        ),
      ),
    );
    // The wavy bars never stop.
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('90%'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(
      [
        for (final bar in tester.widgetList<WavyLinearProgress>(
          find.byType(WavyLinearProgress),
        ))
          (bar.value, bar.semanticsLabel),
      ],
      [(0.9, 'Consistency of Water'), (0.5, 'Consistency of Read')],
    );

    await tester.tap(find.text('Read'));
    expect(opened, ['Read']);
  });
}
