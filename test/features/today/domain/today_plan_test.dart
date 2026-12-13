import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/settings/domain/entities/app_settings.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/domain/today_plan.dart';

final _today = DateTime(2026, 12, 2); // A Wednesday.
DateTime _day(int offset) => Dates.addDays(_today, offset);
DateTime _at(int hour) => DateTime(2026, 12, 2, hour);

Task _task(
  String id, {
  int due = 0,
  int? time,
  Priority priority = Priority.medium,
  double? position,
}) => Task(
  id: id,
  title: id,
  due: _day(due),
  time: time,
  priority: priority,
  position: position,
  createdAt: _today,
);

Iterable<String> _ids(List<Task> tasks) => tasks.map((task) => task.id);

void main() {
  test('overdue goes first, then time, then priority', () {
    final tasks = [
      _task('low', priority: Priority.low),
      _task('urgent', priority: Priority.urgent),
      _task('late', time: 900),
      _task('early', time: 600),
      _task('overdue', due: -1),
      _task('tomorrow', due: 1),
    ];

    expect(_ids(TodayPlan.open(tasks, _today)), [
      'overdue',
      'early',
      'late',
      'urgent',
      'low',
    ]);
  });

  test('the manual order wins over the automatic one', () {
    final tasks = [
      _task('a'),
      _task('c', priority: Priority.urgent),
      _task('new', due: -1),
    ];
    expect(_ids(TodayPlan.open(tasks, _today)), ['new', 'c', 'a']);

    final ordered = TodayPlan.reorder(tasks, ['a', 'c']);

    // What was never placed by hand goes after what was.
    expect(_ids(TodayPlan.open(ordered, _today)), ['a', 'c', 'new']);
    expect(_ids(ordered), ['a', 'c', 'new']);
  });

  test('done holds what was finished today', () {
    final tasks = [
      _task('a').copyWith(completedAt: _at(9)),
      _task('b'),
      _task('c').copyWith(completedAt: _day(-1)),
    ];

    expect(_ids(TodayPlan.done(tasks, _today)), ['a']);
  });

  test('rescheduling moves the tasks out of the manual order', () {
    final tasks = [_task('a', position: 0), _task('b', position: 1)];

    final moved = TodayPlan.reschedule(tasks, {'a'}, _at(25));

    expect((moved.first.due, moved.first.position), (_day(1), null));
    expect(moved.last, tasks.last);
  });

  test('tomorrow is offered in the evening until dismissed', () {
    final tasks = [_task('a')];
    const settings = AppSettings();

    expect(TodayPlan.planCandidates(tasks, settings, _at(10)), isEmpty);
    expect(_ids(TodayPlan.planCandidates(tasks, settings, _at(19))), ['a']);
    expect(
      TodayPlan.planCandidates(
        tasks,
        settings.copyWith(dismissedPlan: Dates.key(_today)),
        _at(19),
      ),
      isEmpty,
    );
  });

  test('the recap shows on Sunday and Monday until dismissed', () {
    final sunday = DateTime(2026, 12, 6);
    final monday = DateTime(2026, 12, 7);
    const settings = AppSettings();

    expect(TodayPlan.showsSummary(settings, _today), isFalse);
    expect(TodayPlan.showsSummary(settings, sunday), isTrue);
    expect(TodayPlan.showsSummary(settings, monday), isTrue);
    expect(TodayPlan.summaryKey(sunday), '2026-11-30');
    expect(TodayPlan.summaryKey(monday), '2026-11-30');
    expect(
      TodayPlan.showsSummary(
        settings.copyWith(dismissedSummary: '2026-11-30'),
        monday,
      ),
      isFalse,
    );
  });
}
