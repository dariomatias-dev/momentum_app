import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/task_list_labels.dart';

/// The status filters, then the category ones, in one scrolling row.
class TasksFilterBar extends ConsumerWidget {
  /// The filter chips.
  const new({super.key});

  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.md,
    AppSpacing.md,
    AppSpacing.md,
    AppSpacing.xs,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(tasksFilteringProvider);
    final filtering = ref.read(tasksFilteringProvider.notifier);
    final l10n = context.l10n;
    const gap = SizedBox(width: AppSpacing.sm);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: _padding,
      child: Row(
        children: [
          for (final status in TaskStatusFilter.values) ...[
            ChoiceChip(
              avatar: ChipAvatar(
                status.icon,
                selected: filter.status == status,
              ),
              label: Text(status.label(l10n)),
              selected: filter.status == status,
              onSelected: (_) {
                context.haptic(HapticKind.selection);
                filtering.showStatus(status);
              },
            ),
            gap,
          ],
          const SizedBox(height: AppSpacing.lgXl, child: VerticalDivider()),
          gap,
          for (final category in TaskCategory.values) ...[
            FilterChip(
              avatar: ChipAvatar(
                category.icon,
                selected: filter.category == category,
              ),
              label: Text(category.label(l10n)),
              selected: filter.category == category,
              onSelected: (on) => filtering.showCategory(on ? category : null),
            ),
            gap,
          ],
        ],
      ),
    );
  }
}
