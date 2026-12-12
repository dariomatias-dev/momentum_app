import 'package:flutter/widgets.dart';

/// One action of a `FabMenu`.
class FabMenuItem {
  /// An action shown as [icon] and [label].
  const new({required this.icon, required this.label, required this.onPressed});

  /// Icon before the label.
  final IconData icon;

  /// Text of the action.
  final String label;

  /// Runs the action, after the menu closes.
  final VoidCallback onPressed;
}
