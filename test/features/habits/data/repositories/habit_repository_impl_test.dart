import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/features/habits/data/providers/habit_data_providers.dart';
import 'package:momentum/src/features/habits/data/repositories/habit_repository_impl.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/domain/repositories/habit_repository.dart';

import '../../../../helpers/fake_error_reporter.dart';
import '../../../../helpers/fake_habit_repository.dart';

Habit _habit(String id, [String title = 'x']) =>
    Habit(id: id, name: title, createdAt: DateTime(2026, 12, 8));

void main() {
  late AppDatabase database;
  late FakeErrorReporter reporter;
  late HabitRepositoryImpl repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    reporter = FakeErrorReporter();
    repository = HabitRepositoryImpl(database.habitDao, reporter);
  });
  tearDown(() => database.close());

  // The fake has to behave as the real one, or tests built on it lie.
  for (final (kind, create) in <(String, HabitRepository Function())>[
    ('database', () => repository),
    ('fake', FakeHabitRepository.new),
  ]) {
    group('$kind repository', () {
      late HabitRepository subject;
      setUp(() => subject = create());

      Future<List<String>> stored() async => [
        for (final habit in await subject.loadAll())
          '${habit.id}:${habit.name}',
      ];

      test('keeps the order, replacing in place and adding last', () async {
        await subject.upsertAll([_habit('b'), _habit('a')]);

        await subject.upsertAll([_habit('c'), _habit('b', 'new')]);

        expect(await stored(), ['b:new', 'a:x', 'c:x']);
      });

      test('deletes, replaces and clears', () async {
        await subject.upsertAll([_habit('a'), _habit('b')]);

        await subject.deleteByIds({'a'});
        expect(await stored(), ['b:x']);
        await subject.replaceAll([_habit('c'), _habit('a')]);
        expect(await stored(), ['c:x', 'a:x']);
        await subject.clear();
        expect(await stored(), isEmpty);
      });
    });
  }

  test('skips and reports an unreadable row', () async {
    await repository.upsertAll([_habit('a'), _habit('b')]);
    await (database.update(
      database.habitsTable,
    )..where((row) => row.id.equals('b'))).write(
      const HabitsTableCompanion(createdAt: Value(9000000000000000000)),
    );

    final loaded = await repository.loadAll();

    expect(loaded, [_habit('a')]);
    expect(reporter.reports.single.context, 'Reading habit b');
  });

  test('the app keeps habits in its database', () {
    final container = ProviderContainer(
      overrides: [appDatabaseProvider.overrideWithValue(database)],
    );
    addTearDown(container.dispose);

    expect(container.read(habitRepositoryProvider), isA<HabitRepositoryImpl>());
  });
}
