import 'package:app_ui/app_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/features/habits/presentation/view_models/habits_filter.dart';

/// Searches the names of the habits.
class HabitsSearchBar extends ConsumerWidget {
  /// The search field.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => SearchBar(
    hintText: context.l10n.habitSearchHint,
    leading: const Padding(
      padding: EdgeInsets.only(left: AppSpacing.sm),
      child: Icon(Icons.search_rounded),
    ),
    onChanged: ref.read(habitsFilteringProvider.notifier).search,
    onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
  );
}
