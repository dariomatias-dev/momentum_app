import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The button that opens the menu to create a task or a habit, above the
/// navigation bar and out of the way of a toast.
class CreateFab extends StatelessWidget {
  /// The create button, shown while [visible].
  const new({
    required this.visible,
    required this.onNewTask,
    required this.onNewHabit,
    super.key,
  });

  /// Whether the button shows.
  final bool visible;

  /// Starts a new task.
  final VoidCallback onNewTask;

  /// Starts a new habit.
  final VoidCallback onNewHabit;

  /// How much it moves up for a toast.
  static const toastClearance = 64.0;

  @override
  Widget build(BuildContext context) {
    final bar =
        AppSizes.navigationBarHeight + MediaQuery.paddingOf(context).bottom;
    final l10n = context.l10n;

    return ValueListenableBuilder<bool>(
      valueListenable: AppToast.visible,
      builder: (context, toast, _) => FabMenu(
        visible: visible,
        tooltip: l10n.commonCreate,
        closeTooltip: l10n.commonClose,
        closeLabel: l10n.commonCloseMenu,
        margin: EdgeInsets.only(
          right: AppSpacing.md,
          bottom: bar + AppSpacing.md + (toast ? toastClearance : 0),
        ),
        // The item closest to the button comes last.
        items: [
          FabMenuItem(
            icon: Icons.self_improvement_rounded,
            label: l10n.commonNewHabit,
            onPressed: onNewHabit,
          ),
          FabMenuItem(
            icon: Icons.add_task_rounded,
            label: l10n.commonNewTask,
            onPressed: onNewTask,
          ),
        ],
      ),
    );
  }
}
