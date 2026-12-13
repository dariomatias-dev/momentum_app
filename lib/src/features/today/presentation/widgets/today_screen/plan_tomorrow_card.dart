import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/notice_card.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/notice_line.dart';

/// The evening offer to move what is still open to tomorrow. Takes no room
/// when the offer is not due.
class PlanTomorrowCard extends ConsumerWidget {
  /// The offer of the day.
  const new({super.key});

  /// How many tasks the card names.
  static const listed = 3;

  void _move(BuildContext context, WidgetRef ref, List<Task> tasks) {
    final l10n = context.l10n;
    final undo = ref.read(taskActionsProvider).moveToTomorrow({
      for (final task in tasks) task.id,
    });
    context.haptic(HapticKind.medium);
    AppToast.show(
      context,
      l10n.todayPlanMoved(tasks.length),
      icon: Icons.event_repeat_rounded,
      tone: ToastTone.success,
      actionLabel: l10n.commonUndo,
      onAction: undo,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(
      todayStateProvider.select((day) => day.planCandidates),
    );
    if (tasks.isEmpty) return const SizedBox.shrink();

    final text = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final l10n = context.l10n;
    void dismiss() => ref
        .read(settingsActionsProvider)
        .dismissPlan(Dates.key(ref.read(todayStateProvider).today));

    return NoticeCard(
      icon: Icons.nightlight_round,
      shape: MShape.cookie9,
      title: l10n.todayPlanTitle,
      onDismiss: dismiss,
      actions: [
        TextButton(
          clipBehavior: Clip.antiAlias,
          onPressed: dismiss,
          child: Text(l10n.commonNotNow),
        ),
        FilledButton.icon(
          clipBehavior: Clip.antiAlias,
          icon: const Icon(Icons.east_rounded),
          label: Text(l10n.todayPlanMove(tasks.length)),
          onPressed: () => _move(context, ref, tasks),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.todayPlanMessage(tasks.length),
            style: text.bodyMedium?.copyWith(color: muted),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final task in tasks.take(listed))
            NoticeLine(icon: task.category.icon, text: task.title),
          if (tasks.length > listed)
            Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.xs,
                left: NoticeLine.indent,
              ),
              child: Text(
                l10n.todayPlanMore(tasks.length - listed),
                style: text.labelMedium?.copyWith(color: muted),
              ),
            ),
        ],
      ),
    );
  }
}
