import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';

/// The icons a habit can have, in one scrolling row.
class IconPicker extends StatelessWidget {
  /// The icons, with [selected] marked.
  const new({required this.selected, required this.onChanged, super.key});

  /// Key of the chosen icon.
  final String selected;

  /// Told the key tapped.
  final ValueChanged<String> onChanged;

  static const _rowHeight = 56.0;
  static const _buttonSize = 52.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.habitIconTitle),
        SizedBox(
          height: _rowHeight,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final (index, MapEntry(:key, :value))
                  in habitIcons.entries.indexed)
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: IconButton(
                    isSelected: key == selected,
                    tooltip: l10n.habitIconOption(index + 1),
                    style: IconButton.styleFrom(
                      minimumSize: const Size.square(_buttonSize),
                      backgroundColor: key == selected
                          ? scheme.primary
                          : scheme.surfaceContainerHighest,
                      foregroundColor: key == selected
                          ? scheme.onPrimary
                          : scheme.onSurfaceVariant,
                    ),
                    onPressed: () {
                      context.haptic(HapticKind.selection);
                      onChanged(key);
                    },
                    icon: Icon(value),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
