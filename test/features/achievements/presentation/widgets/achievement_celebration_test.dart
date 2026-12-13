import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_celebration.dart';
import 'package:momentum/src/features/achievements/presentation/widgets/achievement_watcher.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/pump_with_data.dart';
import '../../../../helpers/settle_toast.dart';

Task _task(int number, {bool done = true}) => Task(
  id: '$number',
  title: 'task $number',
  createdAt: Dates.dayOf(testNow),
  completedAt: done ? testNow : null,
);

void main() {
  testWidgets('the tenth finished task is celebrated once', (tester) async {
    final container = await pumpWithData(
      tester,
      const AchievementWatcher(
        onUnlocked: announceAchievement,
        child: Scaffold(),
      ),
      overrides: appDataOverrides(
        tasks: [for (var i = 0; i < 9; i++) _task(i), _task(9, done: false)],
      ),
    );
    final tasks = container.read(tasksViewModelProvider.notifier)..toggle('9');
    await tester.pump(AchievementWatcher.settle);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Achievement: First steps'), findsOneWidget);
    await settleToast(tester);

    tasks
      ..toggle('9')
      ..toggle('9');
    await tester.pump(AchievementWatcher.settle);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Achievement: First steps'), findsNothing);
  });
}
