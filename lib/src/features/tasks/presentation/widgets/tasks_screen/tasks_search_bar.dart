import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';

/// Searches the titles and notes of the tasks.
class TasksSearchBar extends ConsumerWidget {
  /// The search field.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => SearchBar(
    hintText: context.l10n.taskSearchHint,
    leading: const Padding(
      padding: EdgeInsets.only(left: AppSpacing.sm),
      child: Icon(Icons.search_rounded),
    ),
    onChanged: ref.read(tasksFilteringProvider.notifier).search,
    onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
  );
}
