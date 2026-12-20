import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/task_list_labels.dart';

/// The status filters, then the category ones: in one scrolling row, or over
/// as many lines as they need.
class TasksFilterBar extends ConsumerWidget {
  /// The filter chips.
  const new({super.key}) : _wrapped = false;

  /// The filter chips, all in sight.
  const new wrapped({super.key}) : _wrapped = true;

  final bool _wrapped;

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

    final statuses = [
      for (final status in TaskStatusFilter.values)
        ChoiceChip(
          avatar: ChipAvatar(status.icon, selected: filter.status == status),
          label: Text(status.label(l10n)),
          selected: filter.status == status,
          onSelected: (_) {
            context.haptic(HapticKind.selection);
            filtering.showStatus(status);
          },
        ),
    ];
    final categories = [
      for (final category in TaskCategory.values)
        FilterChip(
          avatar: ChipAvatar(
            category.icon,
            selected: filter.category == category,
          ),
          label: Text(category.label(l10n)),
          selected: filter.category == category,
          onSelected: (on) => filtering.showCategory(on ? category : null),
        ),
    ];

    if (_wrapped) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(spacing: AppSpacing.sm, children: statuses),
          const Divider(height: AppSpacing.lg),
          Wrap(spacing: AppSpacing.sm, children: categories),
        ],
      );
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: _padding,
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          ...statuses,
          const SizedBox(height: AppSpacing.lgXl, child: VerticalDivider()),
          ...categories,
          // The room the last chip leaves before the margin.
          const SizedBox.shrink(),
        ],
      ),
    );
  }
}
