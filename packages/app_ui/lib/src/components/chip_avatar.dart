import 'package:material_ui/material_ui.dart';

/// Leading icon of a chip that switches to the on-primary color when the
/// chip is selected, since chip icon themes are not state-aware.
class ChipAvatar extends StatelessWidget {
  /// [icon], colored for a chip that is [selected] or not.
  const new(this.icon, {required this.selected, super.key});

  /// The icon.
  final IconData icon;

  /// Whether the chip is selected.
  final bool selected;

  @override
  Widget build(BuildContext context) => Icon(
    icon,
    color: selected ? Theme.of(context).colorScheme.onPrimary : null,
  );
}
