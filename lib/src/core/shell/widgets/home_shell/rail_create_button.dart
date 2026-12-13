import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The create button at the head of the navigation rail, with a menu for a
/// new task or habit.
class RailCreateButton extends StatelessWidget {
  /// The create button of the rail.
  const new({required this.onNewTask, required this.onNewHabit, super.key});

  /// Starts a new task.
  final VoidCallback onNewTask;

  /// Starts a new habit.
  final VoidCallback onNewHabit;

  static const _menuOffset = Offset(AppSpacing.sm, 0);
  static const _itemSize = Size(200, 56);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final item = MenuItemButton.styleFrom(
      foregroundColor: scheme.onPrimaryContainer,
      iconColor: scheme.onPrimaryContainer,
      textStyle: Theme.of(context).textTheme.titleSmall,
      minimumSize: _itemSize,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    );

    return MenuAnchor(
      alignmentOffset: _menuOffset,
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(scheme.primaryContainer),
        shape: const WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(AppRadius.large)),
          ),
        ),
      ),
      menuChildren: [
        MenuItemButton(
          style: item,
          leadingIcon: const Icon(Icons.add_task_rounded),
          onPressed: onNewTask,
          child: Text(l10n.commonNewTask),
        ),
        MenuItemButton(
          style: item,
          leadingIcon: const Icon(Icons.self_improvement_rounded),
          onPressed: onNewHabit,
          child: Text(l10n.commonNewHabit),
        ),
      ],
      builder: (context, menu, _) => Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.sm,
          bottom: AppSpacing.md,
        ),
        child: FloatingActionButton(
          heroTag: null,
          tooltip: l10n.commonCreate,
          elevation: AppElevations.none,
          onPressed: () => menu.isOpen ? menu.close() : menu.open(),
          child: const Icon(Icons.add_rounded),
        ),
      ),
    );
  }
}
