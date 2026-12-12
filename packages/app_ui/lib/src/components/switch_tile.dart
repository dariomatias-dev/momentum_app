import 'package:app_ui/src/components/app_switch.dart';
import 'package:app_ui/src/feedback/haptics.dart';
import 'package:material_ui/material_ui.dart';

/// A list row with an [AppSwitch], where the whole row toggles.
class SwitchTile extends StatelessWidget {
  /// A row titled [title] showing [value]; disabled when [onChanged] is
  /// null.
  const new({
    required this.title,
    required this.value,
    required this.onChanged,
    super.key,
    this.subtitle,
    this.icon,
  });

  /// Main text.
  final String title;

  /// Secondary text below the title.
  final String? subtitle;

  /// Leading icon.
  final IconData? icon;

  /// Whether the switch is on.
  final bool value;

  /// Called with the new value, or null to disable the row.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    // One node for screen readers: the row and its switch are one control.
    return MergeSemantics(
      child: ListTile(
        leading: icon == null ? null : Icon(icon),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: AppSwitch(value: value, onChanged: onChanged),
        enabled: onChanged != null,
        onTap: onChanged == null
            ? null
            : () {
                context.haptic(HapticKind.selection);
                onChanged!(!value);
              },
      ),
    );
  }
}
