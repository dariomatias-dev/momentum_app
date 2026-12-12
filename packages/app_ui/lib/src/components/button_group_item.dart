import 'package:flutter/widgets.dart';

/// One choice of a `ConnectedButtonGroup`.
class ButtonGroupItem<T> {
  /// A choice carrying [value], shown as [label] and [icon].
  const new({
    required this.value,
    required this.label,
    this.icon,
    this.tooltip,
  });

  /// Value reported when chosen.
  final T value;

  /// Text of the segment; empty for an icon-only segment.
  final String label;

  /// Icon before the label.
  final Widget? icon;

  /// Tooltip, also read by screen readers. Give one to icon-only segments.
  final String? tooltip;
}
