import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';

/// What greets a new install: what the app is for and how to start.
class WelcomeCard extends ConsumerWidget {
  /// The welcome.
  const new({required this.onNewTask, required this.onNewHabit, super.key});

  /// Starts a new task.
  final VoidCallback onNewTask;

  /// Starts a new habit.
  final VoidCallback onNewHabit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return EmptyState(
      icon: Icons.rocket_launch_rounded,
      title: l10n.todayWelcomeTitle,
      graphic: AppLogo(size: AppSizes.glyphXxl, semanticsLabel: l10n.appTitle),
      message: l10n.todayWelcomeMessage,
      shape: MShape.cookie12,
      action: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        alignment: WrapAlignment.center,
        children: [
          FilledButton.icon(
            clipBehavior: Clip.antiAlias,
            onPressed: onNewTask,
            icon: const Icon(Icons.add_task_rounded),
            label: Text(l10n.todayWelcomeFirstTask),
          ),
          FilledButton.tonalIcon(
            clipBehavior: Clip.antiAlias,
            onPressed: onNewHabit,
            icon: const Icon(Icons.self_improvement_rounded),
            label: Text(l10n.commonNewHabit),
          ),
          TextButton(
            clipBehavior: Clip.antiAlias,
            onPressed: () {
              ref.read(sampleLoaderProvider)(sampleTexts(l10n));
              AppToast.show(
                context,
                l10n.todayWelcomeSampleLoaded,
                icon: Icons.auto_awesome_rounded,
                tone: ToastTone.success,
              );
            },
            child: Text(l10n.todayWelcomeSample),
          ),
        ],
      ),
    );
  }
}
