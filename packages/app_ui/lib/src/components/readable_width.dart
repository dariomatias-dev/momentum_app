import 'package:app_ui/src/tokens/app_breakpoints.dart';
import 'package:flutter/widgets.dart';

/// Centers [child] and keeps it from growing past [maxWidth], so wide windows
/// don't stretch a column of text or a list.
class ReadableWidth extends StatelessWidget {
  /// Limits [child] to [maxWidth].
  const new({
    required this.child,
    super.key,
    this.maxWidth = AppBreakpoints.readable,
  });

  /// What is limited.
  final Widget child;

  /// Its widest size.
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
