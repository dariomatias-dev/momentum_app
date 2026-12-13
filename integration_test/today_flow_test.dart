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
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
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

  testWidgets('a task of today is completed, undone and left for tomorrow', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    // In the evening, when the day offers to plan the next one.
    final evening = DateTime(2026, 12, 8, 19);
    // Real storage code on a database in memory: the data of whoever uses
    // this device is left alone.
    final container = await bootstrap(
      overrides: [
        clockProvider.overrideWithValue(() => evening),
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

    Future<Task> stored() async {
      await container.read(tasksViewModelProvider.notifier).flush();
      return (await container.read(taskRepositoryProvider).loadAll()).single;
    }

    await tap(find.byTooltip('Criar'));
    await tap(
      find.descendant(
        of: find.byType(FabMenu),
        matching: find.text('Nova tarefa'),
      ),
    );
    await tester.enterText(find.byType(TextField).first, 'Regar as plantas');
    // Saved from the keyboard, which covers the button.
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settle(tester);
    expect(Dates.key((await stored()).due!), Dates.key(evening));

    await tap(find.byType(ShapeCheck));
    expect((await stored()).isDone, isTrue);

    await tap(find.text('Desfazer'));
    expect((await stored()).isDone, isFalse);

    await tap(find.text('Mover para amanhã'));

    final moved = await stored();
    expect(moved.isDone, isFalse);
    expect(Dates.key(moved.due!), Dates.key(DateTime(2026, 12, 9)));
  });
}
