import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/plan_tomorrow_card.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/pump_with_data.dart';
import '../../../../../helpers/settle_toast.dart';

final _today = DateTime(2026, 12, 8);
final _evening = DateTime(2026, 12, 8, 21);

List<Task> _tasks(int count) => [
  for (var i = 0; i < count; i++)
    Task(id: 't$i', title: 'task $i', due: _today, createdAt: _today),
];

void main() {
  const card = Scaffold(body: PlanTomorrowCard());

  testWidgets('moves everything to tomorrow, with undo', (tester) async {
    final container = await pumpWithData(
      tester,
      card,
      overrides: appDataOverrides(tasks: _tasks(5), now: _evening),
    );
    Set<DateTime?> dues() => {
      for (final task in container.read(allTasksProvider)) task.due,
    };
    expect(find.text('5 tasks were left open today.'), findsOneWidget);
    expect(find.text('and 2 more'), findsOneWidget);

    await tester.tap(find.text('Move 5 to tomorrow'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(dues(), {Dates.addDays(_today, 1)});
    expect(find.text('Plan tomorrow'), findsNothing);
    expect(find.text('5 tasks moved to tomorrow'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump();

    expect(dues(), {_today});
    await settleToast(tester);
  });

  for (final label in ['Not now', null]) {
    testWidgets('dismissing by ${label ?? 'the close button'} ends the '
        'offer of the day', (tester) async {
      final container = await pumpWithData(
        tester,
        card,
        overrides: appDataOverrides(tasks: _tasks(1), now: _evening),
      );
      expect(find.text('1 task was left open today.'), findsOneWidget);

      await tester.tap(
        label == null ? find.byTooltip('Dismiss') : find.text(label),
      );
      await tester.pump();

      expect(find.text('Plan tomorrow'), findsNothing);
      expect(
        container.read(currentSettingsProvider).dismissedPlan,
        '2026-12-08',
      );
    });
  }

  testWidgets('does not show during the day', (tester) async {
    await pumpWithData(
      tester,
      card,
      overrides: appDataOverrides(tasks: _tasks(1)),
    );

    expect(find.text('Plan tomorrow'), findsNothing);
  });
}
