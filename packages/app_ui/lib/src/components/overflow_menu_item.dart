import 'package:flutter/widgets.dart';

/// One entry of an `OverflowMenuButton`.
class OverflowMenuItem {
  /// An entry shown as [icon] and [label].
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.destructive = false,
  });

  /// Leading icon.
  final IconData icon;

  /// Text of the entry.
  final String label;

  /// Runs the entry.
  final VoidCallback onPressed;

  /// Whether it is shown in the error color. Destructive actions live in the
  /// menu rather than as loose app bar icons, away from accidental taps.
  final bool destructive;
}
