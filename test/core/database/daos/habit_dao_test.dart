import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/daos/habit_dao.dart';

HabitRecord _record(
  String id, {
  int sortIndex = 0,
  List<String> days = const [],
}) => (
  habit: HabitRow(
    id: id,
    name: id,
    iconKey: 'star',
    hue: 1,
    shapeKey: 'gem',
    weekdays: 127,
    target: 2,
    unit: '',
    createdAt: 0,
    sortIndex: sortIndex,
  ),
  completions: [
    for (final day in days) HabitCompletionRow(habitId: id, day: day),
  ],
  progress: [
    for (final day in days) HabitProgressRow(habitId: id, day: day, count: 1),
  ],
  skips: [for (final day in days) HabitSkipRow(habitId: id, day: day)],
);

void main() {
  late AppDatabase database;
  late HabitDao dao;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    dao = database.habitDao;
  });
  tearDown(() => database.close());

  Future<List<String>> ids() async => [
    for (final record in await dao.loadAll()) record.habit.id,
  ];

  test('loads the habits by place, with their history by day', () async {
    await dao.upsertAll([
      _record('b', sortIndex: 1),
      _record('a', days: ['2026-12-08', '2026-12-07']),
    ]);

    final loaded = await dao.loadAll();

    expect(await ids(), ['a', 'b']);
    const days = ['2026-12-07', '2026-12-08'];
    expect(loaded.first.completions.map((row) => row.day), days);
    expect(loaded.first.progress.map((row) => row.day), days);
    expect(loaded.first.skips.map((row) => row.day), days);
    expect(loaded.last.completions, isEmpty);
  });

  test('upserting replaces the history of a habit', () async {
    await dao.upsertAll([
      _record('a', days: ['2026-12-07', '2026-12-08']),
    ]);

    await dao.upsertAll([
      _record('a', days: ['2026-12-08']),
    ]);

    final record = (await dao.loadAll()).single;
    expect(record.completions.single.day, '2026-12-08');
    expect(record.progress.single.day, '2026-12-08');
    expect(record.skips.single.day, '2026-12-08');
  });

  test('upserting clears what became empty', () async {
    final record = _record('a');
    await dao.upsertAll([
      (
        habit: record.habit.copyWith(reminder: const Value(540)),
        completions: record.completions,
        progress: record.progress,
        skips: record.skips,
      ),
    ]);

    await dao.upsertAll([record]);

    expect((await dao.loadAll()).single.habit.reminder, isNull);
  });

  test('deletes by id', () async {
    await dao.upsertAll([_record('a'), _record('b', sortIndex: 1)]);

    await dao.deleteByIds({'a', 'missing'});

    expect(await ids(), ['b']);
  });

  test('replacing leaves only the given habits', () async {
    await dao.upsertAll([_record('a')]);

    await dao.replaceAll([_record('c')]);

    expect(await ids(), ['c']);
  });

  test('a replacement that fails changes nothing', () async {
    await dao.upsertAll([_record('a')]);

    await expectLater(
      dao.replaceAll([
        _record('b', days: ['2026-12-08', '2026-12-08']),
      ]),
      throwsA(anything),
    );

    expect(await ids(), ['a']);
  });

  test('clears', () async {
    await dao.upsertAll([_record('a')]);

    await dao.clear();

    expect(await dao.loadAll(), isEmpty);
  });
}
