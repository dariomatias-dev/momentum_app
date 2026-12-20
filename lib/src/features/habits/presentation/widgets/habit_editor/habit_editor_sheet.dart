import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/notifications/notification_providers.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habit_editor_view_model.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/frequency_field.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/hue_picker.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/icon_picker.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/name_field.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/reminder_field.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/shape_picker.dart';
import 'package:momentum/src/features/habits/presentation/widgets/habit_editor/target_field.dart';

/// Opens the editor of [habit], or of a new habit, as a sheet.
Future<void> showHabitEditor(BuildContext context, {Habit? habit}) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => HabitEditorSheet(habit: habit),
    );

/// Writes a new habit or changes one, in the palette being picked. Closing
/// with something typed asks first.
class HabitEditorSheet extends ConsumerWidget {
  /// The editor of [habit], or of a new habit.
  const new({super.key, this.habit});

  /// The habit being changed, when there is one.
  final Habit? habit;

  static const _iconSize = 32.0;

  void _save(BuildContext context, WidgetRef ref) {
    final provider = habitEditorViewModelProvider(habit);
    final name = ref.read(provider).name.trim();
    if (!ref.read(provider.notifier).save()) return;
    final l10n = context.l10n;
    context.haptic(HapticKind.medium);
    AppToast.show(
      context,
      habit != null ? l10n.habitSaved : l10n.habitCreated(name),
      icon: habit != null
          ? Icons.check_rounded
          : Icons.self_improvement_rounded,
      tone: ToastTone.success,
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
    final provider = habitEditorViewModelProvider(habit);
    final draft = ref.watch(provider);
    final editor = ref.read(provider.notifier);
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = HabitColors.of(draft.hue, theme.brightness);
    final editing = habit != null;

    return PopScope(
      canPop: !draft.differsFrom(habit),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmLeaving(context));
      },
      child: AnimatedTheme(
        duration: Motion.effects(context).duration,
        data: theme.copyWith(colorScheme: scheme),
        child: Material(
          type: MaterialType.transparency,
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
                  Row(
                    spacing: AppSpacing.md,
                    children: [
                      AnimatedShape(
                        shape: MShape.byName(draft.shapeKey),
                        color: scheme.primaryContainer,
                        size: AppSizes.glyphXl,
                        child: Icon(
                          habitIcons[draft.iconKey],
                          size: _iconSize,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      Expanded(
                        child: NameField(
                          initial: draft.name,
                          autofocus: !editing,
                          onChanged: editor.setName,
                          onSubmitted: () => _save(context, ref),
                        ),
                      ),
                    ],
                  ),
                  IconPicker(
                    selected: draft.iconKey,
                    onChanged: editor.setIcon,
                  ),
                  HuePicker(selected: draft.hue, onChanged: editor.setHue),
                  ShapePicker(
                    selected: draft.shapeKey,
                    onChanged: editor.setShape,
                  ),
                  FrequencyField(
                    selected: draft.weekdays,
                    onChanged: editor.setWeekdays,
                  ),
                  TargetField(
                    target: draft.target,
                    unit: draft.unit,
                    onTargetChanged: editor.setTarget,
                    onUnitChanged: editor.setUnit,
                  ),
                  if (ref.watch(remindersSupportedProvider))
                    ReminderField(
                      time: draft.reminder,
                      onChanged: editor.setReminder,
                    ),
                  const SizedBox(height: AppSpacing.xl),
                  EditorActions(
                    primaryLabel: editing ? l10n.commonSave : l10n.habitCreate,
                    primaryIcon: editing
                        ? Icons.check_rounded
                        : Icons.add_rounded,
                    onPrimary: draft.canSave ? () => _save(context, ref) : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
