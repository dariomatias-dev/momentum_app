import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// The space after the last item of a page: a margin, the system gesture area
/// and, with [fab], room for the create button.
class BottomClearance extends StatelessWidget {
  /// The end of a page.
  const new({super.key, this.fab = true});

  /// Whether the create button floats over the page.
  final bool fab;

  /// Height with the create button.
  static const withFab = 96.0;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: SizedBox(
      height:
          (fab ? withFab : AppSpacing.xl) +
          MediaQuery.paddingOf(context).bottom,
    ),
  );
}
