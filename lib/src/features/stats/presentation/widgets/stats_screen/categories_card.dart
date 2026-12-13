import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

/// The tasks completed by category, as shares of one bar.
class CategoriesCard extends StatelessWidget {
  /// The shares of [categories].
  const new({required this.categories, super.key});

  /// Tasks completed per category.
  final Map<TaskCategory, int> categories;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final colors = [
      scheme.primary,
      scheme.primaryFixedDim,
      scheme.secondary,
      scheme.tertiary,
      scheme.secondaryFixedDim,
      scheme.outline,
    ];
    final entries = [
      for (final (index, MapEntry(:key, :value)) in categories.entries.indexed)
        (key, value, colors[index % colors.length]),
    ];
    final total = categories.values.fold(0, (sum, count) => sum + count);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.md,
          children: [
            Text(
              total == 0
                  ? l10n.statsNoCompletions
                  : l10n.statsCompletedTotal(total),
              style: text.titleMedium,
            ),
            StackedBar(
              parts: [
                for (final (_, count, color) in entries)
                  (count.toDouble(), color),
              ],
            ),
            Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              children: [
                for (final (category, count, color) in entries)
                  if (count > 0)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpacing.xsPlus,
                      children: [
                        Icon(
                          category.icon,
                          size: AppSizes.iconSm,
                          color: color,
                        ),
                        Text(
                          '${category.label(l10n)} $count',
                          style: text.labelLarge,
                        ),
                      ],
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
