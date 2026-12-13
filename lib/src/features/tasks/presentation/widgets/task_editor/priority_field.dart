import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';

/// How urgent the task is, each level with its shape.
class PriorityField extends StatelessWidget {
  /// The levels, with [selected] marked.
  const new({required this.selected, required this.onChanged, super.key});

  /// The chosen level.
  final Priority selected;

  /// Told the level tapped.
  final ValueChanged<Priority> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.taskEditorPriority),
        ConnectedButtonGroup<Priority>(
          selected: selected,
          onChanged: onChanged,
          items: [
            for (final priority in Priority.values)
              ButtonGroupItem(
                value: priority,
                label: priority.label(l10n),
                icon: _Glyph(priority: priority),
              ),
          ],
        ),
      ],
    );
  }
}

/// The shape of a priority, in the color its button gives to icons.
class _Glyph extends StatelessWidget {
  const new({required this.priority});

  static const double _size = AppSizes.iconXxs;

  final Priority priority;

  @override
  Widget build(BuildContext context) => ShapeBlob(
    shape: priority.shape,
    color: IconTheme.of(context).color!,
    size: _size,
  );
}
