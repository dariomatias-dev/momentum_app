import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/today_habits_section.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fixed_clock.dart';
import '../../../../../helpers/pump_with_data.dart';
import '../../../../../helpers/use_window.dart';

Habit _habit(String id, {Set<int> weekdays = const {1, 2, 3, 4, 5, 6, 7}}) =>
    Habit(id: id, name: id, weekdays: weekdays, createdAt: testNow);

void main() {
  final section = Scaffold(
    body: TodayHabitsSection(habitBuilder: (habit) => Text(habit.name)),
  );

  Future<void> pump(WidgetTester tester, List<Habit> habits) => pumpWithData(
    tester,
    section,
    overrides: appDataOverrides(habits: habits),
  );

  testWidgets('shows the habits due today, in a strip on a phone', (
    tester,
  ) async {
    useWindow(tester);

    await pump(tester, [
      _habit('walk'),
      _habit('rest', weekdays: {DateTime.sunday}),
    ]);

    expect(find.text("Today's habits"), findsOneWidget);
    expect(find.text('walk'), findsOneWidget);
    expect(find.text('rest'), findsNothing);
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('wraps them when there is room', (tester) async {
    useWindow(tester, const Size(1000, 800));

    await pump(tester, [_habit('walk')]);

    expect(find.byType(Wrap), findsOneWidget);
    expect(find.byType(ListView), findsNothing);
  });

  testWidgets('hides without habits', (tester) async {
    await pump(tester, []);

    expect(find.text("Today's habits"), findsNothing);
  });
}
