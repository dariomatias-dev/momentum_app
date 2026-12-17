import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/task_editor_view_model.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/category_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/checklist_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/notes_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/priority_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/title_field.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/task_editor/when_field.dart';

/// Opens the editor of [task], or of a new task, as a sheet.
Future<void> showTaskEditor(BuildContext context, {Task? task}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => TaskEditorSheet(task: task),
    );

/// Writes a new task or changes one. Closing with something typed asks first.
class TaskEditorSheet extends ConsumerWidget {
  /// The editor of [task], or of a new task.
  const new({super.key, this.task});

  /// The task being changed, when there is one.
  final Task? task;

  void _save(BuildContext context, WidgetRef ref) {
    final provider = taskEditorViewModelProvider(task);
    final draft = ref.read(provider);
    if (!ref.read(provider.notifier).save()) return;
    final l10n = context.l10n;
    final due = draft.due;
    context.haptic(HapticKind.medium);
    AppToast.show(
      context,
      task != null
          ? l10n.taskSaved
          : due == null
          ? l10n.taskAdded
          : l10n.taskAddedFor(
              l10n
                  .relativeDay(due, now: ref.read(clockProvider)())
                  .toLowerCase(),
            ),
      icon: task != null ? Icons.check_rounded : Icons.add_task_rounded,
      tone: ToastTone.success,
    );
    Navigator.pop(context);
  }

  void _delete(BuildContext context, WidgetRef ref, Task task) {
    final l10n = context.l10n;
    context.haptic(HapticKind.heavy);
    final undo = ref.read(taskEditorViewModelProvider(task).notifier).delete();
    AppToast.undoable(
      context,
      l10n.taskDeleted(task.title),
      undo,
      undoLabel: l10n.commonUndo,
      restoredMessage: l10n.commonRestored,
    );
    Navigator.pop(context);
  }

  Future<void> _confirmLeaving(BuildContext context) async {
    final l10n = context.l10n;
    final navigator = Navigator.of(context);
    final discard = await confirmDiscard(
      context,
      title: l10n.commonDiscardTitle,
      message: l10n.commonDiscardMessage,
      discardLabel: l10n.commonDiscard,
      keepEditingLabel: l10n.commonKeepEditing,
    );
    if (discard) navigator.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = taskEditorViewModelProvider(task);
    final draft = ref.watch(provider);
    final editor = ref.read(provider.notifier);
    final l10n = context.l10n;
    final editing = task;

    return PopScope(
      canPop: !draft.differsFrom(task),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmLeaving(context));
      },
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lgXl,
            0,
            AppSpacing.lgXl,
            sheetBottomGap(context),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                editing == null ? l10n.commonNewTask : l10n.taskEditorEditTitle,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              TitleField(
                initial: draft.title,
                autofocus: editing == null,
                onChanged: editor.setTitle,
                onSubmitted: () => _save(context, ref),
              ),
              NotesField(initial: draft.notes, onChanged: editor.setNotes),
              ChecklistField(
                items: draft.subtasks,
                onAdd: editor.addItem,
                onToggle: editor.toggleItem,
                onRemove: editor.removeItem,
              ),
              PriorityField(
                selected: draft.priority,
                onChanged: editor.setPriority,
              ),
              WhenField(
                today: Dates.dayOf(ref.watch(clockProvider)()),
                due: draft.due,
                time: draft.time,
                onDueChanged: editor.setDue,
                onTimeChanged: editor.setTime,
                recurrence: draft.recurrence,
                onRecurrenceChanged: editor.setRecurrence,
                remind: draft.remind,
                onRemindChanged: (on) => editor.setRemind(on: on),
              ),
              CategoryField(
                selected: draft.category,
                onChanged: editor.setCategory,
              ),
              const SizedBox(height: AppSpacing.xl),
              EditorActions(
                primaryLabel: editing == null
                    ? l10n.commonAdd
                    : l10n.commonSave,
                primaryIcon: editing == null
                    ? Icons.add_rounded
                    : Icons.check_rounded,
                onPrimary: draft.canSave ? () => _save(context, ref) : null,
                onDelete: editing == null
                    ? null
                    : () => _delete(context, ref, editing),
                deleteLabel: l10n.commonDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
