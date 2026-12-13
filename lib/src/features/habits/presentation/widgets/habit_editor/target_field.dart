import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// How many times a day completes a habit and, past one, what is counted.
class TargetField extends StatefulWidget {
  /// The goal of [target] times, counting [unit].
  const new({
    required this.target,
    required this.unit,
    required this.onTargetChanged,
    required this.onUnitChanged,
    super.key,
  });

  /// The highest goal.
  static const max = 99;

  /// Times a day.
  final int target;

  /// The unit it opens with.
  final String unit;

  /// Told the goal after a tap.
  final ValueChanged<int> onTargetChanged;

  /// Told every change of the unit.
  final ValueChanged<String> onUnitChanged;

  @override
  State<TargetField> createState() => _TargetFieldState();
}

class _TargetFieldState extends State<TargetField> {
  static const _unitLength = 16;

  // Kept while the field is hidden, so going back up brings it back.
  late final _unit = TextEditingController(text: widget.unit);

  @override
  void dispose() {
    _unit.dispose();
    super.dispose();
  }

  void _change(int target) {
    context.haptic(HapticKind.selection);
    widget.onTargetChanged(target);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final target = widget.target;
    final spec = Motion.spatial(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader.compact(l10n.habitTargetTitle),
        Row(
          children: [
            IconButton.filledTonal(
              tooltip: l10n.habitTargetDecrease,
              onPressed: target > 1 ? () => _change(target - 1) : null,
              icon: const Icon(Icons.remove_rounded),
            ),
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  l10n.habitTargetTimes(target),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            IconButton.filledTonal(
              tooltip: l10n.habitTargetIncrease,
              onPressed: target < TargetField.max
                  ? () => _change(target + 1)
                  : null,
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
        AnimatedSize(
          duration: spec.duration,
          curve: spec.curve,
          alignment: Alignment.topCenter,
          child: target > 1
              ? Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.smMd),
                  child: TextField(
                    controller: _unit,
                    onChanged: widget.onUnitChanged,
                    onTapOutside: (_) =>
                        FocusManager.instance.primaryFocus?.unfocus(),
                    maxLength: _unitLength,
                    decoration: InputDecoration(
                      hintText: l10n.habitUnitHint,
                      prefixIcon: const Icon(Icons.straighten_rounded),
                      counterText: '',
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
