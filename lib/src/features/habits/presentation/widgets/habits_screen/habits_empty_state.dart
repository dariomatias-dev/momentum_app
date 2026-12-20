import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// What the screen says when there is no habit to list.
class HabitsEmptyState extends StatelessWidget {
  /// Nothing created yet.
  const new({required VoidCallback this.onNewHabit, super.key});

  /// Nothing passes the search and the filter.
  const new noMatch({super.key}) : onNewHabit = null;

  /// Starts a new habit; null when habits exist but none matches.
  final VoidCallback? onNewHabit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final create = onNewHabit;
    if (create == null) {
      return EmptyState(
        icon: Icons.search_off_rounded,
        title: l10n.habitNoResultsTitle,
        message: l10n.habitNoResultsMessage,
        shape: MShape.pentagon,
      );
    }
    return EmptyState(
      icon: Icons.self_improvement_rounded,
      title: l10n.habitEmptyTitle,
      message: l10n.habitEmptyMessage,
      shape: MShape.clover8,
      action: FilledButton.icon(
        clipBehavior: Clip.antiAlias,
        onPressed: create,
        icon: const Icon(Icons.add_rounded),
        label: Text(l10n.habitCreate),
      ),
    );
  }
}
