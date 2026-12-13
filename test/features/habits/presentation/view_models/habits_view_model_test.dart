import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_view_model.dart';

import '../../../../helpers/fake_error_reporter.dart';
import '../../../../helpers/fixed_clock.dart';

const _today = '2026-12-08';
final _yesterday = DateTime(2026, 12, 7);

Habit _habit(String id, {int target = 1}) =>
    Habit(id: id, name: id, target: target, createdAt: DateTime(2026, 12));

void main() {
  late AppDatabase database;
  late HabitRepositoryImpl repository;
  late ProviderContainer container;
  late HabitsViewModel habits;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    final reporter = FakeErrorReporter();
    repository = HabitRepositoryImpl(database.habitDao, reporter);
    container = ProviderContainer(
      overrides: [
        habitRepositoryProvider.overrideWithValue(repository),
        errorReporterProvider.overrideWithValue(reporter),
        clockProvider.overrideWithValue(fixedClock()),
      ],
    );
    addTearDown(container.dispose);
    habits = container.read(habitsViewModelProvider.notifier);
  });
  tearDown(() => database.close());

  List<Habit> state() => container.read(habitsViewModelProvider);
  List<String> ids() => [for (final habit in state()) habit.id];
  Habit habit(String id) => habits.byId(id)!;

  // What the next start of the app would show.
  Future<List<Habit>> reloaded() async {
    await habits.flush();
    return await repository.loadAll();
  }

  test('load reads the stored habits in order', () async {
    await repository.upsertAll([_habit('a'), _habit('b')]);

    await habits.load();

    expect(ids(), ['a', 'b']);
  });

  test('add puts last and update saves in place', () async {
    habits
      ..add(_habit('a'))
      ..add(_habit('b'))
      ..update(_habit('a').copyWith(name: 'new'));

    expect(ids(), ['a', 'b']);
    expect(habit('a').name, 'new');
    expect(habits.byId('missing'), isNull);
    expect(await reloaded(), state());
  });

  test('toggleDay completes and clears today or another day', () async {
    habits.add(_habit('a'));

    expect(habits.toggleDay('a'), isTrue);
    expect(habits.toggleDay('a', _yesterday), isTrue);
    expect(habits.toggleDay('a'), isFalse);
    expect(habits.toggleDay('missing'), isFalse);

    expect(habit('a').completions, {'2026-12-07'});
    expect(await reloaded(), state());
  });

  test('increment and decrement count towards the goal', () async {
    habits.add(_habit('a', target: 2));

    expect(habits.increment('a'), isFalse);
    expect(habits.increment('a'), isTrue);
    habits.decrement('a');
    expect(habit('a').progress, {_today: 1});
    expect(await reloaded(), state());

    habits
      ..decrement('a')
      ..decrement('a');

    expect(habit('a').progress, isEmpty);
    expect(await reloaded(), state());
  });

  test('skip and unskip can be repeated', () async {
    habits
      ..add(_habit('a'))
      ..toggleDay('a')
      ..skip('a')
      ..skip('a');

    expect(habit('a').skips, {_today});
    expect(habit('a').completions, isEmpty);
    expect(await reloaded(), state());

    habits
      ..unskip('a')
      ..unskip('a');

    expect(habit('a').skips, isEmpty);
    expect(await reloaded(), state());
  });

  test('reorder places the listed habits first', () async {
    habits
      ..add(_habit('a'))
      ..add(_habit('b'))
      ..add(_habit('c'))
      ..reorder(['c', 'missing', 'a']);

    expect(ids(), ['c', 'a', 'b']);
    expect(await reloaded(), state());
  });

  test('remove is undone in the same place', () async {
    habits
      ..add(_habit('a'))
      ..add(_habit('b'))
      ..add(_habit('c'));

    final undo = habits.remove('b');
    habits.remove('missing')();

    expect(ids(), ['a', 'c']);
    expect(await reloaded(), state());

    undo();
    undo();

    expect(ids(), ['a', 'b', 'c']);
    expect(await reloaded(), state());
  });
}
