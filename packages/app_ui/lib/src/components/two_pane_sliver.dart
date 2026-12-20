import 'package:app_ui/src/tokens/app_breakpoints.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:flutter/widgets.dart';

/// Two slivers side by side that scroll as one, with the margins of a screen
/// around them and a gutter between.
class TwoPaneSliver extends StatelessWidget {
  /// Puts [start] beside [end].
  const new({
    required this.start,
    required this.end,
    super.key,
    this.startFlex = 1,
    this.endFlex = 1,
  });

  /// The sliver on the left.
  final Widget start;

  /// The sliver on the right.
  final Widget end;

  /// Share of the width [start] takes.
  final int startFlex;

  /// Share of the width [end] takes.
  final int endFlex;

  /// Whether the window is wide enough for two panes.
  static bool fits(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppBreakpoints.twoColumns;

  @override
  Widget build(BuildContext context) => SliverCrossAxisGroup(
    slivers: [
      SliverCrossAxisExpanded(
        flex: startFlex,
        sliver: SliverPadding(
          padding: const EdgeInsets.only(
            left: AppSpacing.md,
            right: AppSpacing.sm,
          ),
          sliver: start,
        ),
      ),
      SliverCrossAxisExpanded(
        flex: endFlex,
        sliver: SliverPadding(
          padding: const EdgeInsets.only(
            left: AppSpacing.sm,
            right: AppSpacing.md,
          ),
          sliver: end,
        ),
      ),
    ],
  );
}
