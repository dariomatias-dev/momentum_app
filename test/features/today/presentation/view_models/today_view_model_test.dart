import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_state.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';

import '../../../../helpers/fake_habit_repository.dart';
import '../../../../helpers/fake_key_value_storage.dart';
import '../../../../helpers/fake_task_repository.dart';
import '../../../../helpers/fixed_clock.dart';

final _sunday = DateTime(2026, 12, 6);
DateTime _day(int offset) => Dates.addDays(_sunday, offset);

Task _task(String id, {int due = 0, DateTime? completedAt}) => Task(
  id: id,
  title: id,
  due: _day(due),
  completedAt: completedAt,
  createdAt: _sunday,
);

void main() {
  late DateTime now;
  late ProviderContainer container;

  Future<void> start(List<Task> tasks, List<Habit> habits) async {
    container = ProviderContainer(
      overrides: [
        taskRepositoryProvider.overrideWithValue(FakeTaskRepository(tasks)),
        habitRepositoryProvider.overrideWithValue(FakeHabitRepository(habits)),
        keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    addTearDown(container.dispose);
    container.listen(todayStateProvider, (_, _) {});
    await container.read(appDataProvider.future);
  }

  TodayState state() => container.read(todayStateProvider);
  TodayState at(DateTime instant) {
    now = instant;
    container
      ..invalidate(currentDayProvider)
      ..invalidate(todayStateProvider);
    return state();
  }

  DateTime hour(int hour, {int day = 0}) =>
      _day(day).add(Duration(hours: hour));
  SettingsViewModel settings() =>
      container.read(settingsViewModelProvider.notifier);
  TasksViewModel tasks() => container.read(tasksViewModelProvider.notifier);

  setUp(() => now = testNow);

  final habit = Habit(id: 'h', name: 'h', createdAt: _day(-7));
  Future<void> sample() =>
      start([_task('a'), _task('b', due: -1, completedAt: _day(-1))], [habit]);

  test('plan tomorrow only in the evening and until dismissed', () async {
    await sample();

    expect(at(hour(10)).planCandidates, isEmpty);
    expect(at(hour(19)).planCandidates.map((task) => task.id), ['a']);
    settings().dismissPlan(Dates.key(_sunday));
    expect(at(hour(19)).planCandidates, isEmpty);
  });

  test('weekly recap on Sunday until dismissed', () async {
    await sample();
    final summary = at(hour(10));
    expect(summary.summary, isNotNull);

    settings().dismissSummary(summary.summaryKey);

    expect(at(hour(10)).summary, isNull);
    // It comes back the week after.
    expect(at(hour(10, day: 7)).summaryKey, isNot(summary.summaryKey));
    expect(at(hour(10, day: 2)).summary, isNull);
  });

  test('manual order wins over default sorting', () async {
    await sample();
    tasks().add(_task('c').copyWith(priority: Priority.urgent));
    expect(at(hour(10)).open.map((task) => task.id), ['c', 'a']);

    tasks().reorder(['a', 'c']);

    expect(state().open.map((task) => task.id), ['a', 'c']);
  });

  test('progress gives partial credit to a checklist', () async {
    await start(
      [
        _task('a'),
        _task('b').copyWith(
          subtasks: const [Subtask(id: 's', title: 's', done: true)],
        ),
      ],
      [habit.toggled(_sunday)],
    );

    final progress = at(hour(10)).progress;

    expect(progress.ratio, closeTo((0 + 0.5 + 1) / 3, 1e-9));
    expect((progress.done, progress.total), (1, 3));
  });

  test('moving everything to tomorrow ends the offer', () async {
    await start([_task('a'), _task('b', due: -2), _task('c')], []);
    final offered = at(hour(21)).planCandidates;
    expect(offered, hasLength(3));

    tasks().moveToTomorrow({for (final task in offered) task.id});

    expect(state().planCandidates, isEmpty);
    expect(state().open, isEmpty);
    expect(container.read(allTasksProvider).map((task) => task.due).toSet(), {
      _day(1),
    });
  });

  test(
    'tells the open, the finished and the habits of the day apart',
    () async {
      await start(
        [_task('a'), _task('b', completedAt: hour(9))],
        [
          habit,
          habit.copyWith(id: 'off', weekdays: {DateTime.monday}),
        ],
      );

      final day = at(hour(10));

      expect(day.today, _sunday);
      expect(day.open.map((task) => task.id), ['a']);
      expect(day.done.map((task) => task.id), ['b']);
      expect(day.habits.map((habit) => habit.id), ['h']);
      expect(day.isEmpty, isFalse);
    },
  );

  test('a new install is empty and has no recap', () async {
    await start([], []);

    final day = at(hour(10));

    expect(day.isEmpty, isTrue);
    expect(day.summary, isNull);
  });
}
