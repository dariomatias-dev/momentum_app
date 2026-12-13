import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

/// The area of life the task belongs to.
class CategoryField extends StatelessWidget {
  /// The categories, with [selected] marked.
  const new({required this.selected, required this.onChanged, super.key});

  /// The chosen category.
  final TaskCategory selected;

  /// Told the category tapped.
  final ValueChanged<TaskCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.taskEditorCategory),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final category in TaskCategory.values)
              ChoiceChip(
                avatar: ChipAvatar(
                  category.icon,
                  selected: category == selected,
                ),
                label: Text(category.label(l10n)),
                selected: category == selected,
                onSelected: (_) => onChanged(category),
              ),
          ],
        ),
      ],
    );
  }
}
