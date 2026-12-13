import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/repositories/task_repository.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import '../../../../helpers/fake_error_reporter.dart';
import '../../../../helpers/fake_task_repository.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/sequential_id_generator.dart';

final _today = DateTime(2026, 12, 8);

Task _task(String id, {Recurrence? recurrence}) => Task(
  id: id,
  title: id,
  due: _today,
  recurrence: recurrence,
  createdAt: _today,
);

class _BrokenRepository extends FakeTaskRepository {
  bool broken = true;

  @override
  Future<void> upsertAll(List<Task> tasks) async {
    if (broken) {
      broken = false;
      throw StateError('disk full');
    }
    await super.upsertAll(tasks);
  }
}

void main() {
  late AppDatabase database;
  late TaskRepositoryImpl repository;
  late FakeErrorReporter reporter;

  ProviderContainer containerWith(TaskRepository stored) {
    final container = ProviderContainer(
      overrides: [
        taskRepositoryProvider.overrideWithValue(stored),
        errorReporterProvider.overrideWithValue(reporter),
        clockProvider.overrideWithValue(fixedClock()),
        idGeneratorProvider.overrideWithValue(SequentialIdGenerator()),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  late ProviderContainer container;
  late TasksViewModel tasks;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    reporter = FakeErrorReporter();
    repository = TaskRepositoryImpl(database.taskDao, reporter);
    container = containerWith(repository);
    tasks = container.read(tasksViewModelProvider.notifier);
  });
  tearDown(() => database.close());

  List<Task> state() => container.read(tasksViewModelProvider);
  List<String> ids() => [for (final task in state()) task.id];

  // What the next start of the app would show.
  Future<List<Task>> reloaded() async {
    await tasks.flush();
    return (await repository.loadAll()).reversed.toList();
  }

  group('load', () {
    test('reads the stored tasks, newest first', () async {
      await repository.upsertAll([_task('old'), _task('new')]);

      await tasks.load();

      expect(ids(), ['new', 'old']);
    });
  });

  group('add', () {
    test('shows the task in the same frame and then stores it', () async {
      tasks
        ..add(_task('a'))
        ..add(_task('b'));

      expect(ids(), ['b', 'a']);
      expect(await reloaded(), state());
    });
  });

  group('update', () {
    test('saves the changes in place', () async {
      tasks
        ..add(_task('a'))
        ..add(_task('b'))
        ..update(_task('a').copyWith(title: 'new'));

      expect(tasks.byId('a')!.title, 'new');
      expect(tasks.byId('missing'), isNull);
      expect(await reloaded(), state());
    });
  });

  group('toggle', () {
    test('completes and reopens', () async {
      tasks
        ..add(_task('a'))
        ..toggle('a');
      expect(tasks.byId('a')!.completedAt, testNow);
      expect(tasks.byId('a')!.seriesId, isNull);
      expect(await reloaded(), state());

      tasks
        ..toggle('a')
        ..toggle('missing');

      expect(state(), [_task('a')]);
      expect(await reloaded(), state());
    });

    test('a recurring task leaves its next occurrence, and reopening it '
        'takes that back', () async {
      tasks
        ..add(_task('other'))
        ..add(_task('a', recurrence: const Recurrence.daily()))
        ..toggle('a');

      expect(ids(), ['id-1', 'a', 'other']);
      expect(tasks.byId('id-1')!.due, DateTime(2026, 12, 9));
      expect(tasks.byId('id-1')!.seriesId, 'a');
      expect(tasks.byId('a')!.seriesId, 'a');
      expect(await reloaded(), state());

      tasks.toggle('a');

      expect(ids(), ['a', 'other']);
      expect(tasks.byId('a')!.isDone, isFalse);
      expect(await reloaded(), state());
    });

    test('reopening keeps an occurrence already completed', () {
      tasks
        ..add(_task('a', recurrence: const Recurrence.daily()))
        ..toggle('a')
        ..toggle('id-1')
        ..toggle('a');

      expect(ids(), containsAll(['a', 'id-1']));
    });
  });

  group('toggleSubtask', () {
    test('checks only that item', () async {
      const items = [
        Subtask(id: '1', title: 'one'),
        Subtask(id: '2', title: 'two'),
      ];
      tasks
        ..add(_task('a').copyWith(subtasks: items))
        ..toggleSubtask('a', '2')
        ..toggleSubtask('missing', '2');

      expect(tasks.byId('a')!.subtasks.map((item) => item.done), [false, true]);
      expect(await reloaded(), state());
    });
  });

  group('reorder', () {
    test('places the tasks by hand', () async {
      tasks
        ..add(_task('a'))
        ..add(_task('b'))
        ..reorder(['a', 'b']);

      expect(tasks.byId('a')!.position, 0);
      expect(tasks.byId('b')!.position, 1);
      expect(await reloaded(), state());
    });
  });

  group('moveToTomorrow', () {
    test('moves the tasks and undoes only that', () async {
      tasks
        ..add(_task('a').copyWith(position: 3))
        ..add(_task('b'));

      final undo = tasks.moveToTomorrow({'a'});

      expect(tasks.byId('a')!.due, DateTime(2026, 12, 9));
      expect(tasks.byId('a')!.position, isNull);
      expect(tasks.byId('b')!.due, _today);
      expect(await reloaded(), state());

      tasks.update(tasks.byId('b')!.copyWith(title: 'kept'));
      undo();

      expect(tasks.byId('a'), _task('a').copyWith(position: 3));
      expect(tasks.byId('b')!.title, 'kept');
      expect(await reloaded(), state());
    });
  });

  group('remove', () {
    test('removes and restores in the same place', () async {
      tasks
        ..add(_task('a'))
        ..add(_task('b'))
        ..add(_task('c'));

      final undo = tasks.remove('b');

      expect(ids(), ['c', 'a']);
      expect(await reloaded(), state());

      undo();
      undo();

      expect(ids(), ['c', 'b', 'a']);
      expect(await reloaded(), state());
    });

    test('ignores an unknown task', () {
      tasks.add(_task('a'));

      tasks.remove('missing')();

      expect(ids(), ['a']);
    });
  });

  group('replaceAll', () {
    test('leaves only the given tasks, in their order', () async {
      tasks
        ..add(_task('a'))
        ..replaceAll([_task('c'), _task('b')]);

      expect(ids(), ['c', 'b']);
      expect(await reloaded(), state());
    });
  });

  group('writing', () {
    test('ten intents in a row end up stored as shown', () async {
      tasks
        ..add(_task('a', recurrence: const Recurrence.daily()))
        ..add(_task('b'))
        ..add(_task('c'))
        ..toggle('a')
        ..update(_task('b').copyWith(title: 'new'))
        ..remove('c')
        ..reorder(['b', 'id-1'])
        ..moveToTomorrow({'b'})
        ..toggle('a')
        ..add(_task('d'));

      expect(await reloaded(), state());
    });

    test('a failed write is reported and the next ones still happen', () async {
      final broken = _BrokenRepository();
      final other = containerWith(broken);
      final subject = other.read(tasksViewModelProvider.notifier)
        ..add(_task('a'))
        ..add(_task('b'));

      await subject.flush();

      expect(broken.stored, [_task('b')]);
      expect(reporter.reports.single.context, 'Saving tasks');
    });
  });
}
