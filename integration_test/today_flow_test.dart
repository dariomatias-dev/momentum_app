import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import 'helpers/app_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a task of today is completed, undone and left for tomorrow', (
    tester,
  ) async {
    // In the evening, when the day offers to plan the next one.
    final evening = DateTime(2026, 12, 8, 19);
    final container = await launchApp(tester, clock: () => evening);

    Future<Task> stored() async {
      await container.read(tasksViewModelProvider.notifier).flush();
      return (await container.read(taskRepositoryProvider).loadAll()).single;
    }

    await tester.create('Nova tarefa');
    await tester.enterText(find.byType(TextField).first, 'Regar as plantas');
    // Saved from the keyboard, which covers the button.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.settle();
    expect(Dates.key((await stored()).due!), Dates.key(evening));

    await tester.tapOn(find.byType(ShapeCheck));
    expect((await stored()).isDone, isTrue);

    await tester.tapOn(find.text('Desfazer'));
    expect((await stored()).isDone, isFalse);

    await tester.tapOn(find.text('Mover para amanhã'));

    final moved = await stored();
    expect(moved.isDone, isFalse);
    expect(Dates.key(moved.due!), Dates.key(DateTime(2026, 12, 9)));
  });
}
