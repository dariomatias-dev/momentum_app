import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// Seven round toggles for the days of the week, Monday first.
class WeekdayPicker extends StatelessWidget {
  /// The days, with [selected] filled.
  const new({required this.selected, required this.onChanged, super.key});

  /// The chosen days, from [DateTime.monday].
  final Set<int> selected;

  /// Told the days after a tap.
  final ValueChanged<Set<int>> onChanged;

  static const double _size = AppSizes.glyphSm;
  static const double _touchRadius = AppSpacing.lgXl;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var day = DateTime.monday; day <= DateTime.sunday; day++)
          Semantics(
            button: true,
            selected: selected.contains(day),
            label: l10n.weekdayLong(day),
            onTap: () => _toggle(day),
            excludeSemantics: true,
            child: InkResponse(
              onTap: () => _toggle(day),
              radius: _touchRadius,
              child: AnimatedContainer(
                duration: Durations.short3,
                width: _size,
                height: _size,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected.contains(day)
                      ? scheme.primary
                      : scheme.recessed,
                ),
                child: Text(
                  l10n.weekdayLetter(day),
                  style: text.labelLarge?.copyWith(
                    color: selected.contains(day)
                        ? scheme.onPrimary
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  void _toggle(int day) => onChanged(
    selected.contains(day) ? ({...selected}..remove(day)) : {...selected, day},
  );
}
