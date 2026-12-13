import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_draft.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_editor_view_model.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fixed_clock.dart';
import '../../../../helpers/sequential_id_generator.dart';

final DateTime _today = Dates.dayOf(testNow);
final _old = Task(
  id: 'old',
  title: 'old',
  due: _today,
  completedAt: testNow,
  createdAt: _today,
);

void main() {
  late ProviderContainer container;

  Future<TaskEditorViewModel> open([Task? task]) async {
    container = ProviderContainer(
      overrides: [
        ...appDataOverrides(tasks: [_old]),
        idGeneratorProvider.overrideWithValue(SequentialIdGenerator()),
      ],
    );
    addTearDown(container.dispose);
    await container.read(appDataProvider.future);
    final provider = taskEditorViewModelProvider(task);
    container.listen(provider, (_, _) {});
    final editor = container.read(provider.notifier);
    return editor;
  }

  TaskDraft draft([Task? task]) =>
      container.read(taskEditorViewModelProvider(task));
  List<Task> tasks() => container.read(allTasksProvider);

  test('a new task starts due today and needs a title', () async {
    final editor = await open();

    expect(draft(), TaskDraft(due: _today));
    expect(draft().differsFrom(null), isFalse);
    editor.setTitle('  ');
    expect(draft().canSave, isFalse);
    expect(editor.save(), isFalse);
    expect(tasks(), [_old]);
  });

  test('saves a new task with everything chosen', () async {
    final editor = await open()
      ..setTitle(' call ')
      ..setNotes(' soon ')
      ..setPriority(Priority.high)
      ..setCategory(TaskCategory.work)
      ..setDue(testNow)
      ..setTime(600)
      ..setRecurrence(const Recurrence.daily())
      ..addItem(' one ')
      ..addItem(' ')
      ..addItem('two')
      ..addItem('three');
    final items = draft().subtasks;
    editor
      ..toggleItem(items.first.id)
      ..removeItem(items.last.id);
    final reminded = editor.setRemind(on: true);
    expect(reminded, isTrue);
    expect(draft().differsFrom(null), isTrue);

    expect(editor.save(), isTrue);

    final saved = tasks().first;
    expect(
      (saved.title, saved.notes, saved.priority, saved.category),
      ('call', 'soon', Priority.high, TaskCategory.work),
    );
    expect((saved.due, saved.time, saved.remind), (_today, 600, true));
    expect(saved.recurrence, const Recurrence.daily());
    expect(saved.createdAt, testNow);
    expect(
      [for (final item in saved.subtasks) (item.title, item.done)],
      [('one', true), ('two', false)],
    );
  });

  test('without a day there is no time, repetition or reminder', () async {
    final editor = await open()
      ..setTime(600)
      ..setRecurrence(const Recurrence.daily())
      ..setRemind(on: true)
      ..setDue(null);

    expect(draft(), const TaskDraft());
    expect(editor.setRemind(on: true), isFalse);
    expect(draft().remind, isFalse);
    expect(editor.setRemind(on: false), isTrue);
  });

  test('repeating gives a day to a task without one', () async {
    (await open())
      ..setDue(null)
      ..setRecurrence(const Recurrence.daily());

    expect(draft().due, _today);
  });

  test('editing keeps what the editor does not show', () async {
    final editor = await open(_old);
    expect(draft(_old), TaskDraft.of(_old));
    expect(draft(_old).differsFrom(_old), isFalse);

    editor.setTitle('new');
    expect(draft(_old).differsFrom(_old), isTrue);
    editor.save();

    expect(tasks(), [_old.copyWith(title: 'new')]);
  });

  test('deletes the edited task with undo', () async {
    final editor = await open(_old);

    final undo = editor.delete();
    expect(tasks(), isEmpty);
    undo();

    expect(tasks(), [_old]);
  });

  test('a new task has nothing to delete', () async {
    (await open()).delete()();

    expect(tasks(), [_old]);
  });
}
