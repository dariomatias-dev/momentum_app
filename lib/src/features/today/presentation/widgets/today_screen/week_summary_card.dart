import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/presentation/model_visuals.dart';
import 'package:momentum/src/features/today/presentation/view_models/today_view_model.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/notice_card.dart';
import 'package:momentum/src/features/today/presentation/widgets/today_screen/notice_line.dart';

/// The recap of the week: score, best day and strongest habit. Takes no room
/// when it is not due.
class WeekSummaryCard extends ConsumerWidget {
  /// The recap of the week.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(todayStateProvider.select((day) => day.summary));
    if (summary == null) return const SizedBox.shrink();

    final l10n = context.l10n;
    final delta = summary.delta;
    final bestDay = summary.bestDay;
    final strongest = summary.strongestHabit;

    return NoticeCard(
      icon: Icons.auto_graph_rounded,
      shape: MShape.cookie12,
      title: l10n.todaySummaryTitle,
      onDismiss: () => ref
          .read(settingsActionsProvider)
          .dismissSummary(ref.read(todayStateProvider).summaryKey),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Stat(value: '${summary.score}', label: l10n.todaySummaryMomentum),
          const SizedBox(height: AppSpacing.smMd),
          Row(
            children: [
              Expanded(
                child: _Stat(
                  value: '${summary.tasksDone}',
                  label: l10n.todaySummaryTasks,
                ),
              ),
              Expanded(
                child: _Stat(
                  value: '${summary.habitChecks}',
                  label: l10n.todaySummaryCheckIns,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.smMd),
          // The first week has nothing to be compared with.
          if (delta != null)
            NoticeLine(icon: momentumTrend(delta), text: l10n.momentum(delta)),
          if (bestDay != null)
            NoticeLine(
              icon: Icons.emoji_events_rounded,
              text: l10n.todaySummaryBestDay(
                l10n.weekdayLong(bestDay.weekday),
                l10n.dayMonth(bestDay),
              ),
            ),
          if (strongest != null)
            NoticeLine(
              icon: Icons.local_fire_department_rounded,
              text: l10n.todaySummaryStrongestHabit(
                strongest.name,
                (summary.strongestRate * 100).round(),
              ),
            ),
        ],
      ),
    );
  }
}

/// A headline number over what it counts.
class _Stat extends StatelessWidget {
  const new({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: text.headlineSmall?.copyWith(color: scheme.primary)),
        Text(
          label,
          style: text.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
