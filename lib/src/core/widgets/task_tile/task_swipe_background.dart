import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// What shows behind a row being swiped: the action it is about to take.
class TaskSwipeBackground extends StatelessWidget {
  /// The action named [label], at the [alignment] side.
  const new({
    required this.color,
    required this.onColor,
    required this.icon,
    required this.label,
    required this.alignment,
    super.key,
  });

  /// Fill behind the row.
  final Color color;

  /// Color of the icon and the name.
  final Color onColor;

  /// Icon of the action.
  final IconData icon;

  /// Name of the action.
  final String label;

  /// The side being uncovered.
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: color,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lgXl),
      child: Row(
        mainAxisAlignment: alignment == Alignment.centerLeft
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        children: [
          Icon(icon, color: onColor),
          const SizedBox(width: AppSpacing.sm),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: onColor),
          ),
        ],
      ),
    ),
  );
}
