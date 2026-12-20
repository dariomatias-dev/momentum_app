import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tasks_filter.freezed.dart';
part 'tasks_filter.g.dart';

/// Which tasks the list is about.
enum TaskStatusFilter {
  /// Every open task.
  open,

  /// The open tasks of today and before.
  today,

  /// The open tasks ahead.
  upcoming,

  /// The open tasks without a date.
  noDate,

  /// The finished tasks.
  done,
}

/// What narrows the list of tasks.
@freezed
abstract class TasksFilter with _$TasksFilter {
  /// Everything open, unless said otherwise.
  const factory({
    @Default(TaskStatusFilter.open) TaskStatusFilter status,
    TaskCategory? category,
    @Default('') String query,
  }) = _TasksFilter;

  const new _();

  /// Whether a search or a category is narrowing the list.
  bool get isNarrowed => query.trim().isNotEmpty || category != null;

  /// Whether [task] passes the category and the search, which looks at the
  /// title and the notes, ignoring case.
  bool matches(Task task) {
    if (category != null && task.category != category) return false;
    final wanted = query.trim().toLowerCase();
    return wanted.isEmpty ||
        task.title.toLowerCase().contains(wanted) ||
        task.notes.toLowerCase().contains(wanted);
  }
}

/// The filter chosen on the tasks screen.
@Riverpod(keepAlive: true)
class TasksFiltering extends _$TasksFiltering {
  @override
  TasksFilter build() => const TasksFilter();

  /// Shows the tasks of [status].
  void showStatus(TaskStatusFilter status) =>
      state = state.copyWith(status: status);

  /// Narrows to [category], or to none when null.
  void showCategory(TaskCategory? category) =>
      state = state.copyWith(category: category);

  /// Narrows to what matches [query].
  void search(String query) => state = state.copyWith(query: query);
}
