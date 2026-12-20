import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';

/// Searches the names of the habits.
class HabitsSearchBar extends ConsumerStatefulWidget {
  /// The search field.
  const new({super.key});

  @override
  ConsumerState<HabitsSearchBar> createState() => _HabitsSearchBarState();
}

class _HabitsSearchBarState extends ConsumerState<HabitsSearchBar> {
  // Folding the device moves the field to another place in the screen, where it
  // starts again from the search in use.
  late final _text = TextEditingController(
    text: ref.read(habitsFilteringProvider).query,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SearchBar(
    controller: _text,
    hintText: context.l10n.habitSearchHint,
    leading: const Padding(
      padding: EdgeInsets.only(left: AppSpacing.sm),
      child: Icon(Icons.search_rounded),
    ),
    onChanged: ref.read(habitsFilteringProvider.notifier).search,
    onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
  );
}
