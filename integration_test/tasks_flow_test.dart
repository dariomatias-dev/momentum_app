import 'package:app_ui/app_ui.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/app_navigation_bar.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import '../test/helpers/fake_key_value_storage.dart';

// Some shapes never stop moving, so fixed frames instead of settling.
Future<void> _settle(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a daily task comes back and reopening takes it back', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    // Real storage code on a database in memory: the data of whoever uses
    // this device is left alone.
    final container = await bootstrap(
      overrides: [
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase(NativeDatabase.memory());
          ref.onDispose(database.close);
          return database;
        }),
        keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await _settle(tester);

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await _settle(tester);
      await tester.tap(finder);
      await _settle(tester);
    }

    Future<List<Task>> stored() async {
      await container.read(tasksViewModelProvider.notifier).flush();
      return await container.read(taskRepositoryProvider).loadAll();
    }

    await tap(find.byTooltip('Criar'));
    await tap(
      find.descendant(
        of: find.byType(FabMenu),
        matching: find.text('Nova tarefa'),
      ),
    );
    await tester.enterText(find.byType(TextField).first, 'Regar as plantas');
    await tester.enterText(
      find.widgetWithText(TextField, 'Adicionar item'),
      'Varanda',
    );
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await _settle(tester);
    await tap(find.text('Repetir'));
    await tap(find.widgetWithText(ListTile, 'Todo dia'));
    await tap(find.text('Aplicar'));
    await tap(find.text('Adicionar'));

    await tap(
      find.descendant(
        of: find.byType(AppNavigationBar),
        matching: find.text('Tarefas'),
      ),
    );
    await tap(find.text('Varanda'));
    expect((await stored()).single.subtasks.single.done, isTrue);

    await tap(find.byType(ShapeCheck));

    final both = await stored();
    expect(both, hasLength(2));
    final next = both.singleWhere((task) => !task.isDone);
    expect(next.subtasks.single.done, isFalse);
    expect(next.due!.isAfter(both.singleWhere((t) => t.isDone).due!), isTrue);

    await tap(find.text('Concluídas'));
    await tap(find.byType(ShapeCheck));

    final reopened = await stored();
    expect(reopened.single.isDone, isFalse);
    expect(reopened.single.id, isNot(next.id));
  });
}
