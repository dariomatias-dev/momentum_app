import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/stats/domain/insights/today_insights.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

final _today = DateTime(2026, 11, 30); // A Monday.
DateTime _ago(int days) => Dates.addDays(_today, -days);

Task _task(String id, {DateTime? due, DateTime? completedAt}) => Task(
  id: id,
  title: id,
  due: due,
  createdAt: _ago(5),
  completedAt: completedAt,
);

void main() {
  final tasks = [
    _task('overdue', due: _ago(2)),
    _task('today', due: _today),
    _task('tomorrow', due: _ago(-1)),
    _task(
      'doneToday',
      due: _ago(3),
      completedAt: _today.add(const Duration(hours: 9)),
    ),
    _task('doneBefore', due: _ago(3), completedAt: _ago(1)),
    _task('someday'),
  ];

  test('today includes overdue, due today and finished today', () {
    expect(TodayInsights.tasksForToday(tasks, _today).map((task) => task.id), [
      'overdue',
      'today',
      'doneToday',
    ]);
    expect(TodayInsights.openUntilToday(tasks, _today).map((task) => task.id), [
      'overdue',
      'today',
    ]);
  });

  test('progress mixes tasks and due habits', () {
    final progress = TodayInsights.todayProgress(
      [_task('a', due: _today, completedAt: _today), _task('b', due: _today)],
      [Habit(id: 'h', name: 'x', createdAt: _ago(30)).toggled(_today)],
      _today,
    );

    expect((progress.done, progress.total), (2, 3));
    expect(progress.isComplete, isFalse);
  });

  test('checklists and counters give partial credit', () {
    final progress = TodayInsights.todayProgress(
      [
        _task('t', due: _today).copyWith(
          subtasks: const [
            Subtask(id: '1', title: 'a', done: true),
            Subtask(id: '2', title: 'b'),
            Subtask(id: '3', title: 'c'),
          ],
        ),
      ],
      [
        Habit(
          id: 'h',
          name: 'x',
          target: 4,
          createdAt: _today,
        ).incremented(_today).incremented(_today),
      ],
      _today,
    );

    expect((progress.done, progress.total), (0, 2));
    expect(progress.score, closeTo(0.25 + 0.5, 1e-9));
    expect(progress.ratio, closeTo(0.375, 1e-9));
  });

  test('an empty day is not complete', () {
    const empty = Progress(0, 0);

    expect(empty.ratio, 0);
    expect(empty.isComplete, isFalse);
    expect(const Progress(2, 2).isComplete, isTrue);
    expect(const Progress(2, 2).ratio, 1);
  });
}
