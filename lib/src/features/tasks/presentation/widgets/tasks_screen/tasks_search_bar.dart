import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_filter.dart';

/// Searches the titles and notes of the tasks.
class TasksSearchBar extends ConsumerStatefulWidget {
  /// The search field.
  const new({super.key});

  @override
  ConsumerState<TasksSearchBar> createState() => _TasksSearchBarState();
}

class _TasksSearchBarState extends ConsumerState<TasksSearchBar> {
  // Folding the device moves the field to another place in the screen, where it
  // starts again from the search in use.
  late final _text = TextEditingController(
    text: ref.read(tasksFilteringProvider).query,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SearchBar(
    controller: _text,
    hintText: context.l10n.taskSearchHint,
    leading: const Padding(
      padding: EdgeInsets.only(left: AppSpacing.sm),
      child: Icon(Icons.search_rounded),
    ),
    onChanged: ref.read(tasksFilteringProvider.notifier).search,
    onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
  );
}
