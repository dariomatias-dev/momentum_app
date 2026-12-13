import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// The first items of a task's checklist, checked in place.
class TaskChecklist extends StatelessWidget {
  /// The checklist of [task].
  const new({required this.task, required this.onToggle, super.key});

  /// The task.
  final Task task;

  /// Checks or unchecks the item with the given id.
  final void Function(String itemId) onToggle;

  /// How many items show on the row.
  static const listed = 4;

  static const double _indent = AppSizes.iconLg + AppSpacing.sm;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final muted = scheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xsPlus),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in task.subtasks.take(listed))
            Semantics(
              checked: item.done,
              button: true,
              label: item.title,
              onTap: () => onToggle(item.id),
              excludeSemantics: true,
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.small),
                onTap: () => onToggle(item.id),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Row(
                    children: [
                      Icon(
                        item.done
                            ? Icons.check_box_rounded
                            : Icons.check_box_outline_blank_rounded,
                        size: AppSizes.iconLg,
                        color: item.done ? scheme.primary : muted,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodyMedium?.copyWith(
                            color: item.done ? muted : scheme.onSurface,
                            decoration: item.done
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (task.subtasks.length > listed)
            Padding(
              padding: const EdgeInsets.only(
                left: _indent,
                top: AppSpacing.xxs,
              ),
              child: Text(
                context.l10n.taskMoreItems(task.subtasks.length - listed),
                style: text.labelMedium?.copyWith(color: muted),
              ),
            ),
        ],
      ),
    );
  }
}
