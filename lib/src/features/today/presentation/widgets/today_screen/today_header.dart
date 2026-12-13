import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/clock/midnight_ticker.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/settings_action.dart';

/// The head of the day: its date, a greeting and the way to the settings.
class TodayHeader extends ConsumerWidget {
  /// The header of today.
  const new({super.key});

  // The settings button brings its own space on the right.
  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.md,
    AppSpacing.sm,
    AppSpacing.lg,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watched so the date turns over at midnight.
    ref.watch(currentDayProvider);
    final now = ref.watch(clockProvider)();
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Padding(
      padding: _padding,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.heroDate(now),
                  style: text.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxs),
                Semantics(
                  header: true,
                  child: Text(l10n.greeting(now), style: text.headlineMedium),
                ),
              ],
            ),
          ),
          const SettingsAction(),
        ],
      ),
    );
  }
}
