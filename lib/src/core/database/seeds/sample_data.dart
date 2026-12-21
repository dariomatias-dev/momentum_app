import 'dart:math' as math;

import 'package:momentum/src/core/services/id_generator/id_generator.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

/// The words of the example data, in the language of the user.
typedef SampleTexts = ({
  String habitWater,
  String habitRead,
  String habitMeditate,
  String habitWorkout,
  String habitNoPhone,
  String unitGlasses,
  String taskGroceries,
  String taskGroceriesNotes,
  String checklistRice,
  String checklistFruit,
  String checklistCleaning,
  String taskDentist,
  String taskPharmacy,
  String taskExam,
  String taskPlanWeek,
  String taskAirFilter,
  String taskLicense,
  String taskPhotos,
  String taskCourse,
  String taskSchedule,
  String doneRegister,
  String doneLaundry,
  String doneRun,
  String doneLesson,
  String doneBills,
  String doneFamily,
  String doneMeeting,
  String donePlants,
});

/// Example tasks and habits with some history, so there is something to look
/// at. The same instant always gives the same content.
class SampleData {
  /// Example data as of [now], written with [texts].
  const new({required this.now, required this.ids, required this.texts});

  /// The instant the history leads up to.
  final DateTime now;

  /// Names the new tasks and habits.
  final IdGenerator ids;

  /// What they are called.
  final SampleTexts texts;

  static const _historyDays = 75;

  // How much less often each habit was done before the last two weeks, over
  // which it climbs back to its adherence: enough for the momentum to rise
  // by ten points or more, which reads at a glance. The floor keeps every
  // habit with some early history.
  static const _slip = 0.7;
  static const _floor = 0.25;
  static const _climbDays = 14;

  /// The example habits.
  List<Habit> habits() {
    final today = Dates.dayOf(now);
    final random = math.Random(7);

    Habit habit(
      String name,
      String icon,
      double hue,
      String shape,
      Set<int> weekdays,
      double adherence, {
      int target = 1,
      String unit = '',
      int doneToday = 0,
      int? reminder,
    }) {
      final completions = <String>{};
      // A draw for each day would make two weeks differ by chance. Doing a
      // day whenever the owed rate adds up to one spreads the misses evenly,
      // and the rate rising over the last weeks makes the momentum climb.
      var owed = random.nextDouble();
      for (var ago = _historyDays; ago >= 1; ago--) {
        final day = Dates.addDays(today, -ago);
        if (!weekdays.contains(day.weekday)) continue;
        final slip = _slip * math.min(ago, _climbDays) / _climbDays;
        owed += math.max(adherence - slip, _floor);
        if (owed >= 1) {
          owed -= 1;
          completions.add(Dates.key(day));
        }
      }
      return Habit(
        id: ids.newId(),
        name: name,
        iconKey: icon,
        hue: hue,
        shapeKey: shape,
        weekdays: weekdays,
        completions: completions,
        target: target,
        unit: unit,
        progress: doneToday > 0 ? {Dates.key(today): doneToday} : const {},
        reminder: reminder,
        createdAt: Dates.addDays(today, -_historyDays),
      );
    }

    const every = {1, 2, 3, 4, 5, 6, 7};
    return [
      habit(
        texts.habitWater,
        'water',
        215,
        'cookie9',
        every,
        0.9,
        target: 8,
        unit: texts.unitGlasses,
        // A glass every two waking hours, one still left for the evening.
        doneToday: ((now.hour - 6) ~/ 2).clamp(0, 7),
      ),
      habit(texts.habitRead, 'book', 32, 'clover4', every, 0.8),
      habit(
        texts.habitMeditate,
        'meditate',
        285,
        'flower',
        every,
        0.7,
        reminder: 7 * 60,
      ),
      habit(texts.habitWorkout, 'fitness', 150, 'sunny', {1, 3, 5}, 0.85),
      habit(texts.habitNoPhone, 'phone_off', 330, 'gem', {1, 2, 3, 4, 5}, 0.65),
    ];
  }

  /// The example tasks: the open ones, then two months of finished ones.
  List<Task> tasks() {
    final today = Dates.dayOf(now);
    final random = math.Random(11);

    Task task(
      String title,
      Priority priority,
      TaskCategory category, {
      int? dueIn,
      String notes = '',
      int? doneAgo,
      int? time,
      Recurrence? recurrence,
      List<String> checklist = const [],
      int checked = 0,
    }) => Task(
      id: ids.newId(),
      title: title,
      notes: notes,
      priority: priority,
      category: category,
      due: dueIn == null ? null : Dates.addDays(today, dueIn),
      time: time,
      recurrence: recurrence,
      subtasks: [
        for (final (index, item) in checklist.indexed)
          Subtask(id: ids.newId(), title: item, done: index < checked),
      ],
      createdAt: Dates.addDays(today, -(doneAgo ?? 0) - 3),
      completedAt: switch (doneAgo) {
        null => null,
        // Halfway through today, which has not reached its end.
        0 => today.add(now.difference(today) ~/ 2),
        _ => Dates.addDays(today, -doneAgo).add(
          Duration(hours: 9 + random.nextInt(10), minutes: random.nextInt(60)),
        ),
      },
    );

    final tasks = [
      task(
        texts.taskGroceries,
        Priority.urgent,
        TaskCategory.errands,
        dueIn: 0,
        time: 14 * 60,
        notes: texts.taskGroceriesNotes,
        checklist: [
          texts.checklistRice,
          texts.checklistFruit,
          texts.checklistCleaning,
        ],
        checked: 1,
      ),
      task(texts.taskDentist, Priority.high, TaskCategory.health, dueIn: -1),
      task(texts.taskPharmacy, Priority.low, TaskCategory.errands, dueIn: 0),
      task(texts.taskExam, Priority.medium, TaskCategory.study, dueIn: 0),
      task(
        texts.taskPlanWeek,
        Priority.high,
        TaskCategory.personal,
        dueIn: 1,
        recurrence: Recurrence.weekly({Dates.addDays(today, 1).weekday}),
      ),
      task(
        texts.taskAirFilter,
        Priority.low,
        TaskCategory.home,
        dueIn: 3,
        recurrence: Recurrence.monthly(Dates.addDays(today, 3).day),
      ),
      task(texts.taskLicense, Priority.high, TaskCategory.personal, dueIn: 5),
      task(texts.taskPhotos, Priority.low, TaskCategory.personal),
      task(texts.taskCourse, Priority.medium, TaskCategory.study),
      task(
        texts.taskSchedule,
        Priority.medium,
        TaskCategory.work,
        dueIn: 0,
        doneAgo: 0,
      ),
    ];

    final history = [
      (texts.doneRegister, TaskCategory.work),
      (texts.doneLaundry, TaskCategory.home),
      (texts.doneRun, TaskCategory.health),
      (texts.doneLesson, TaskCategory.study),
      (texts.doneBills, TaskCategory.errands),
      (texts.doneFamily, TaskCategory.personal),
      (texts.doneMeeting, TaskCategory.work),
      (texts.donePlants, TaskCategory.home),
    ];
    for (var ago = 1; ago <= 60; ago++) {
      final count = random.nextInt(ago < 10 ? 5 : 4);
      for (var index = 0; index < count; index++) {
        final (title, category) = history[random.nextInt(history.length)];
        tasks.add(
          task(
            title,
            Priority.values[random.nextInt(Priority.values.length)],
            category,
            dueIn: -ago,
            doneAgo: ago,
          ),
        );
      }
    }
    return tasks;
  }
}
