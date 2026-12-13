import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_groups.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';

final DateTime _today = Dates.dayOf(testNow);

Task _task(
  String id, {
  int? due,
  int? done,
  Priority priority = Priority.medium,
  TaskCategory category = TaskCategory.personal,
  String notes = '',
}) => Task(
  id: id,
  title: id,
  notes: notes,
  priority: priority,
  category: category,
  due: due == null ? null : Dates.addDays(_today, due),
  completedAt: done == null
      ? null
      : Dates.addDays(_today, done).add(const Duration(hours: 9)),
  createdAt: _today,
);

List<(Object?, List<String>)> _shape(List<TaskSection> sections) => [
  for (final section in sections)
    (
      section.group ?? section.completedOn,
      [for (final task in section.tasks) task.id],
    ),
];

void main() {
  // A day before, the day itself, the next, later in the week, far ahead and
  // without a date.
  final spread = [
    _task('none'),
    _task('far', due: 20),
    _task('week', due: 4),
    _task('tomorrow', due: 1),
    _task('today', due: 0),
    _task('late', due: -1),
    _task('finished', due: 0, done: 0),
  ];

  List<(Object?, List<String>)> show(
    List<Task> tasks, [
    TasksFilter filter = const TasksFilter(),
  ]) => _shape(groupTasks(tasks, filter, _today));

  test('groups the open tasks by how close they are', () {
    expect(
      show(spread).toString(),
      [
        (TaskDueGroup.overdue, ['late']),
        (TaskDueGroup.today, ['today']),
        (TaskDueGroup.tomorrow, ['tomorrow']),
        (TaskDueGroup.nextDays, ['week']),
        (TaskDueGroup.later, ['far']),
        (TaskDueGroup.noDate, ['none']),
      ].toString(),
    );
  });

  test('each status shows its groups', () {
    List<Object?> groups(TaskStatusFilter status) => [
      for (final (group, _) in show(spread, TasksFilter(status: status))) group,
    ];

    expect(groups(TaskStatusFilter.today), [
      TaskDueGroup.overdue,
      TaskDueGroup.today,
    ]);
    expect(groups(TaskStatusFilter.upcoming), [
      TaskDueGroup.tomorrow,
      TaskDueGroup.nextDays,
      TaskDueGroup.later,
    ]);
    expect(groups(TaskStatusFilter.noDate), [TaskDueGroup.noDate]);
  });

  test('orders by day where a group spans several, then by priority', () {
    final sections = show([
      _task('b', due: -1),
      _task('a', due: -2),
      _task('c', due: 0, priority: Priority.low),
      _task('d', due: 0, priority: Priority.urgent),
    ]);

    expect(sections.first.$2, ['a', 'b']);
    expect(sections.last.$2, ['d', 'c']);
  });

  test('lists the finished ones by day, the latest first', () {
    final sections = show([
      _task('old', done: -3),
      _task('new', done: 0),
      _task('open'),
    ], const TasksFilter(status: TaskStatusFilter.done));

    expect(
      sections.toString(),
      [
        (_today, ['new']),
        (Dates.addDays(_today, -3), ['old']),
      ].toString(),
    );
  });

  test('reaches back a limited number of finished tasks', () {
    final many = [
      for (var i = 0; i < doneListLimit + 10; i++) _task('t$i', done: -i),
    ];

    final sections = show(
      many,
      const TasksFilter(status: TaskStatusFilter.done),
    );

    expect(sections, hasLength(doneListLimit));
  });

  test('narrows by search, ignoring case, and by category', () {
    final tasks = [
      _task('Milk', category: TaskCategory.errands),
      _task('report', category: TaskCategory.work, notes: 'buy MILK too'),
      _task('gym', category: TaskCategory.health),
    ];
    List<String> ids(TasksFilter filter) => [
      for (final (_, ids) in show(tasks, filter)) ...ids,
    ];

    expect(ids(const TasksFilter(query: ' milk ')), ['Milk', 'report']);
    expect(ids(const TasksFilter(query: 'milk', category: TaskCategory.work)), [
      'report',
    ]);
    expect(const TasksFilter(query: ' ').isNarrowed, isFalse);
    expect(const TasksFilter(category: TaskCategory.work).isNarrowed, isTrue);
  });

  test('the sections follow the tasks and the chosen filter', () async {
    final container = ProviderContainer(
      overrides: appDataOverrides(
        tasks: [_task('a', due: 0), _task('b', done: 0)],
      ),
    );
    addTearDown(container.dispose);
    container.listen(taskSectionsProvider, (_, _) {});
    await container.read(appDataProvider.future);
    final filtering = container.read(tasksFilteringProvider.notifier);
    List<Object?> headings() => [
      for (final (heading, _) in _shape(container.read(taskSectionsProvider)))
        heading,
    ];

    expect(headings(), [TaskDueGroup.today]);

    filtering.showStatus(TaskStatusFilter.done);
    expect(headings(), [_today]);

    filtering
      ..showStatus(TaskStatusFilter.open)
      ..search('zzz');
    expect(headings(), isEmpty);

    filtering
      ..search('')
      ..showCategory(TaskCategory.work);
    expect(headings(), isEmpty);
    filtering.showCategory(null);
    expect(headings(), [TaskDueGroup.today]);
  });
}
