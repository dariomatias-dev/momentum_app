import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The shapes the avatar of a habit can have.
class ShapePicker extends StatelessWidget {
  /// The shapes, with [selected] marked.
  const new({required this.selected, required this.onChanged, super.key});

  /// Name of the chosen shape.
  final String selected;

  /// Told the name of the shape tapped.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final chosen = MShape.byName(selected);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.habitShapeTitle),
        Wrap(
          spacing: AppSpacing.xsPlus,
          runSpacing: AppSpacing.xsPlus,
          children: [
            for (final (index, shape) in MShape.avatarShapes.indexed)
              SwatchButton(
                shape: shape,
                color: shape == chosen
                    ? scheme.primary
                    : scheme.surfaceContainerHighest,
                onColor: scheme.onPrimary,
                selected: shape == chosen,
                label: l10n.habitShapeOption(index + 1),
                onTap: () {
                  context.haptic(HapticKind.selection);
                  onChanged(shape.name);
                },
              ),
          ],
        ),
      ],
    );
  }
}
