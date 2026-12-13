import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// The heading of a group of tasks, with how many it holds.
class TasksGroupHeader extends StatelessWidget {
  /// The heading of [count] tasks.
  const new({
    required this.title,
    required this.count,
    super.key,
    this.late = false,
  });

  /// Name of the group.
  final String title;

  /// How many tasks are in it.
  final int count;

  /// Whether the group is past its day.
  final bool late;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SectionHeader(
      title,
      color: late ? scheme.error : null,
      trailing: StatusPill(
        size: PillSize.small,
        foreground: scheme.onSecondaryContainer,
        background: scheme.secondaryContainer,
        child: RollingText('$count'),
      ),
    );
  }
}
