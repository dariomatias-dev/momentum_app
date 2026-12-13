import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/daos/task_dao.dart';

TaskRecord _record(
  String id, {
  String title = 'x',
  List<String> items = const [],
}) => (
  task: TaskRow(
    id: id,
    title: title,
    notes: '',
    priority: 'medium',
    category: 'personal',
    remind: false,
    createdAt: 0,
  ),
  subtasks: [
    for (final (index, item) in items.indexed)
      SubtaskRow(
        taskId: id,
        id: item,
        title: item,
        done: false,
        sortIndex: index,
      ),
  ],
);

void main() {
  late AppDatabase database;
  late TaskDao dao;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    dao = database.taskDao;
  });
  tearDown(() => database.close());

  String describe(TaskRecord record) {
    final items = record.subtasks.map((item) => item.id).join(',');
    return '${record.task.id}:${record.task.title}:$items';
  }

  Future<List<String>> stored() async => [
    for (final record in await dao.loadAll()) describe(record),
  ];

  test('loads the tasks as written, with their checklists', () async {
    await dao.upsertAll([
      _record('b', items: ['z', 'a']),
      _record('a', items: ['z']),
    ]);

    expect(await stored(), ['b:x:z,a', 'a:x:z']);
  });

  test('upserting replaces a task and its checklist in place', () async {
    await dao.upsertAll([
      _record('a', items: ['1', '2']),
      _record('b'),
    ]);

    await dao.upsertAll([
      _record('a', title: 'new', items: ['2']),
    ]);

    expect(await stored(), ['a:new:2', 'b:x:']);
  });

  test('upserting clears what became empty', () async {
    final record = _record('a');
    await dao.upsertAll([
      (task: record.task.copyWith(position: const Value(1)), subtasks: []),
    ]);

    await dao.upsertAll([record]);

    expect((await dao.loadAll()).single.task.position, isNull);
  });

  test('deletes by id', () async {
    await dao.upsertAll([_record('a'), _record('b')]);

    await dao.deleteByIds({'a', 'missing'});

    expect(await stored(), ['b:x:']);
  });

  test('replacing leaves only the given tasks, in their order', () async {
    await dao.upsertAll([_record('a'), _record('b')]);

    await dao.replaceAll([_record('c'), _record('a')]);

    expect(await stored(), ['c:x:', 'a:x:']);
  });

  test('a replacement that fails changes nothing', () async {
    await dao.upsertAll([_record('a')]);

    await expectLater(
      dao.replaceAll([
        _record('b', items: ['1', '1']),
      ]),
      throwsA(anything),
    );

    expect(await stored(), ['a:x:']);
  });

  test('clears', () async {
    await dao.upsertAll([_record('a')]);

    await dao.clear();

    expect(await dao.loadAll(), isEmpty);
  });
}
