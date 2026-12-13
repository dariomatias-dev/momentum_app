import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/subtask.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

part 'task.freezed.dart';

/// Something to do, once or repeatedly.
@freezed
abstract class Task with _$Task {
  /// A task.
  const factory({
    required String id,
    required String title,
    required DateTime createdAt,
    @Default('') String notes,
    @Default(Priority.medium) Priority priority,
    @Default(TaskCategory.personal) TaskCategory category,

    /// Day it is due, at midnight.
    DateTime? due,

    /// Time it is due, in minutes after midnight.
    int? time,
    Recurrence? recurrence,

    /// Shared by the occurrences of a recurring task.
    String? seriesId,
    @Default(<Subtask>[]) List<Subtask> subtasks,

    /// Whether to notify about it.
    @Default(false) bool remind,

    /// Place in the order chosen by hand.
    double? position,
    DateTime? completedAt,
  }) = _Task;

  const new _();

  /// Reads the stored form; unknown values fall back to the defaults.
  // A block body keeps freezed from generating its own serialization.
  factory fromJson(Map<String, Object?> json) {
    final due = json['due'] as String?;
    final completedAt = json['completedAt'] as String?;
    return Task(
      id: json['id']! as String,
      title: json['title']! as String,
      notes: json['notes'] as String? ?? '',
      priority:
          Priority.values.asNameMap()[json['priority']] ?? Priority.medium,
      category:
          TaskCategory.values.asNameMap()[json['category']] ??
          TaskCategory.personal,
      due: due == null ? null : Dates.parseKey(due),
      time: (json['time'] as num?)?.toInt(),
      recurrence: Recurrence.fromJson(json['recurrence']),
      seriesId: json['seriesId'] as String?,
      subtasks: [
        for (final item in (json['subtasks'] as List<Object?>? ?? const []))
          Subtask.fromJson(
            (item! as Map<Object?, Object?>).cast<String, Object?>(),
          ),
      ],
      remind: json['remind'] as bool? ?? false,
      position: (json['position'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['createdAt']! as String),
      completedAt: completedAt == null ? null : DateTime.parse(completedAt),
    );
  }

  /// Whether it has been completed.
  bool get isDone => completedAt != null;

  /// Whether it is open past its due day.
  bool isOverdue(DateTime today) {
    final due = this.due;
    return !isDone && due != null && due.isBefore(Dates.dayOf(today));
  }

  /// How many checklist items are done.
  int get subtasksDone => subtasks.where((item) => item.done).length;

  /// Progress from 0 to 1. The checklist counts partially: only completing
  /// the task itself reaches 1.
  double get completion {
    if (isDone) return 1;
    return subtasks.isEmpty ? 0 : subtasksDone / (subtasks.length + 1);
  }

  /// Due day and time together, when both are set.
  DateTime? get dueAt {
    final (due, time) = (this.due, this.time);
    if (due == null || time == null) return null;
    return DateTime(due.year, due.month, due.day, 0, time);
  }

  /// The stored form. Empty optional values are left out.
  Map<String, Object?> toJson() {
    final due = this.due;
    return {
      'id': id,
      'title': title,
      'notes': notes,
      'priority': priority.name,
      'category': category.name,
      'due': due == null ? null : Dates.key(due),
      'time': ?time,
      'recurrence': ?recurrence?.toJson(),
      'seriesId': ?seriesId,
      if (subtasks.isNotEmpty)
        'subtasks': [for (final item in subtasks) item.toJson()],
      if (remind) 'remind': true,
      'position': ?position,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }
}
