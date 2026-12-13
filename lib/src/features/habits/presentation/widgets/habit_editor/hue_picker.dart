import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/theme_visuals.dart';

/// The colors a habit can have.
class HuePicker extends StatelessWidget {
  /// The swatches, with [selected] marked.
  const new({required this.selected, required this.onChanged, super.key});

  /// The chosen hue.
  final double selected;

  /// Told the hue tapped.
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.habitColorTitle),
        Wrap(
          spacing: AppSpacing.xsPlus,
          runSpacing: AppSpacing.xsPlus,
          children: [
            for (final (index, hue) in HabitColors.hues.indexed)
              SwatchButton(
                color: HabitColors.of(hue, brightness).primary,
                onColor: HabitColors.of(hue, brightness).onPrimary,
                selected: hue == selected,
                label: l10n.habitColorOption(index + 1),
                onTap: () {
                  context.haptic(HapticKind.selection);
                  onChanged(hue);
                },
              ),
          ],
        ),
      ],
    );
  }
}
