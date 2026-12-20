import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_filter_bar.dart';
import 'package:momentum/src/features/tasks/presentation/widgets/tasks_screen/tasks_search_bar.dart';

/// The search and the filters beside the list, which stay in place while it
/// scrolls.
class TasksFilterPane extends StatelessWidget {
  /// A sliver for the side of the list.
  const new({required this.headerHeight, super.key});

  /// Height of the pinned header above, without the system bar.
  final double headerHeight;

  @override
  Widget build(BuildContext context) {
    final system = MediaQuery.paddingOf(context);

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        // The pinned sliver takes the overlap off its room too, besides the
        // padding below.
        final available =
            constraints.viewportMainAxisExtent -
            headerHeight -
            system.vertical -
            constraints.overlap;
        return PinnedHeaderSliver(
          child: Padding(
            // What the header covers once the list has scrolled.
            padding: EdgeInsets.only(top: constraints.overlap),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: available < 0 ? 0 : available,
              ),
              // For a window too short for all the filters.
              child: const SingleChildScrollView(
                primary: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TasksSearchBar(),
                    SizedBox(height: AppSpacing.md),
                    TasksFilterBar.wrapped(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
