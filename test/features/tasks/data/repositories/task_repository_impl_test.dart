import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/repositories/task_repository.dart';

import '../../../../helpers/fake_error_reporter.dart';
import '../../../../helpers/fake_task_repository.dart';

Task _task(String id, [String title = 'x']) =>
    Task(id: id, title: title, createdAt: DateTime(2026, 12, 8));

void main() {
  late AppDatabase database;
  late FakeErrorReporter reporter;
  late TaskRepositoryImpl repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    reporter = FakeErrorReporter();
    repository = TaskRepositoryImpl(database.taskDao, reporter);
  });
  tearDown(() => database.close());

  // The fake has to behave as the real one, or tests built on it lie.
  for (final (kind, create) in <(String, TaskRepository Function())>[
    ('database', () => repository),
    ('fake', FakeTaskRepository.new),
  ]) {
    group('$kind repository', () {
      late TaskRepository subject;
      setUp(() => subject = create());

      Future<List<String>> stored() async => [
        for (final task in await subject.loadAll()) '${task.id}:${task.title}',
      ];

      test('keeps the order, replacing in place and adding last', () async {
        await subject.upsertAll([_task('b'), _task('a')]);

        await subject.upsertAll([_task('c'), _task('b', 'new')]);

        expect(await stored(), ['b:new', 'a:x', 'c:x']);
      });

      test('deletes, replaces and clears', () async {
        await subject.upsertAll([_task('a'), _task('b')]);

        await subject.deleteByIds({'a'});
        expect(await stored(), ['b:x']);
        await subject.replaceAll([_task('c'), _task('a')]);
        expect(await stored(), ['c:x', 'a:x']);
        await subject.clear();
        expect(await stored(), isEmpty);
      });
    });
  }

  test('skips and reports an unreadable row', () async {
    await repository.upsertAll([_task('a'), _task('b')]);
    await (database.update(database.tasksTable)
          ..where((row) => row.id.equals('b')))
        .write(const TasksTableCompanion(due: Value('never')));

    final loaded = await repository.loadAll();

    expect(loaded, [_task('a')]);
    expect(reporter.reports.single.context, 'Reading task b');
  });

  test('the app keeps tasks in its database', () {
    final container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
    );
    addTearDown(container.dispose);

    expect(container.read(taskRepositoryProvider), isA<TaskRepositoryImpl>());
  });
}
