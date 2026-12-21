import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/stats/domain/insights/momentum_score.dart';

/// Explains what the momentum score is made of, with the weights the score
/// itself uses.
Future<void> showMomentumInfo(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      // Taller than half a short window, as on a phone turned sideways.
      isScrollControlled: true,
      builder: (_) => const MomentumInfoSheet(),
    );

/// The parts of the momentum score and what each one measures.
class MomentumInfoSheet extends StatelessWidget {
  /// The explanation.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lgXl,
        0,
        AppSpacing.lgXl,
        sheetBottomGap(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Center(
            child: ShapeIcon(
              shape: MShape.cookie9,
              color: scheme.primaryContainer,
              icon: Icons.bolt_rounded,
              iconColor: scheme.onPrimaryContainer,
              size: AppSizes.glyphXl,
            ),
          ),
          Text(
            l10n.statsMomentumInfo,
            style: text.headlineSmall,
            textAlign: TextAlign.center,
          ),
          Text(
            l10n.statsMomentumInfoMessage,
            style: text.bodyMedium!.copyWith(color: scheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          _Part(
            icon: Icons.repeat_rounded,
            name: l10n.statsMomentumHabits,
            weight: MomentumScore.habitWeight,
            hint: l10n.statsMomentumHabitsHint,
          ),
          _Part(
            icon: Icons.task_alt_rounded,
            name: l10n.statsMomentumTasks,
            weight: MomentumScore.taskWeight,
            hint: l10n.statsMomentumTasksHint,
          ),
          _Part(
            icon: Icons.calendar_month_rounded,
            name: l10n.statsMomentumConsistency,
            weight: MomentumScore.consistencyWeight,
            hint: l10n.statsMomentumConsistencyHint,
          ),
          Text(l10n.statsMomentumInfoNote, style: text.bodySmall),
          FilledButton(
            clipBehavior: Clip.antiAlias,
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.commonGotIt),
          ),
        ],
      ),
    );
  }
}

/// A part of the score, its weight and what it measures.
class _Part extends StatelessWidget {
  const new({
    required this.icon,
    required this.name,
    required this.weight,
    required this.hint,
  });

  final IconData icon;
  final String name;
  final double weight;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        Icon(icon, size: AppSizes.iconLg, color: scheme.primary),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.statsMomentumPart(name, (weight * 100).round()),
                style: text.titleSmall,
              ),
              Text(
                hint,
                style: text.bodyMedium!.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
