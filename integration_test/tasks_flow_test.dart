import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import 'helpers/app_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a daily task comes back and reopening takes it back', (
    tester,
  ) async {
    final container = await launchApp(tester);

    Future<List<Task>> stored() async {
      await container.read(tasksViewModelProvider.notifier).flush();
      return await container.read(taskRepositoryProvider).loadAll();
    }

    await tester.create('Nova tarefa');
    await tester.enterText(find.byType(TextField).first, 'Regar as plantas');
    await tester.enterText(
      find.widgetWithText(TextField, 'Adicionar item'),
      'Varanda',
    );
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.settle();
    await tester.tapOn(find.text('Repetir'));
    await tester.tapOn(find.widgetWithText(ListTile, 'Todo dia'));
    await tester.tapOn(find.text('Aplicar'));
    await tester.tapOn(find.text('Adicionar'));

    await tester.openTab('Tarefas');
    await tester.tapOn(find.text('Varanda'));
    expect((await stored()).single.subtasks.single.done, isTrue);

    await tester.tapOn(find.byType(ShapeCheck));

    final both = await stored();
    expect(both, hasLength(2));
    final next = both.singleWhere((task) => !task.isDone);
    expect(next.subtasks.single.done, isFalse);
    expect(next.due!.isAfter(both.singleWhere((t) => t.isDone).due!), isTrue);

    await tester.tapOn(find.text('Concluídas'));
    await tester.tapOn(find.byType(ShapeCheck));

    final reopened = await stored();
    expect(reopened.single.isDone, isFalse);
    expect(reopened.single.id, isNot(next.id));
  });
}
