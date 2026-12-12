import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Strength of a haptic pulse.
enum HapticKind {
  /// A tick, for changing a selection.
  selection,

  /// A light tap, the default.
  light,

  /// A medium tap.
  medium,

  /// A heavy tap, for destructive confirmations.
  heavy,
}

/// Turns haptic feedback on or off for the subtree, following the user's
/// preference.
class HapticScope extends InheritedWidget {
  /// Applies [enabled] to [child].
  const new({required this.enabled, required super.child, super.key});

  /// Whether haptic feedback plays below this scope.
  final bool enabled;

  @override
  bool updateShouldNotify(HapticScope oldWidget) =>
      enabled != oldWidget.enabled;
}

/// Haptic feedback from any [BuildContext].
extension HapticContext on BuildContext {
  /// Plays [kind], unless the nearest [HapticScope] disables it.
  void haptic([HapticKind kind = HapticKind.light]) {
    // A pulse is a one-off, so the caller needs no rebuild when the
    // preference changes.
    final scope = getInheritedWidgetOfExactType<HapticScope>();
    if (!(scope?.enabled ?? true)) return;
    switch (kind) {
      case HapticKind.selection:
        unawaited(HapticFeedback.selectionClick());
      case HapticKind.light:
        unawaited(HapticFeedback.lightImpact());
      case HapticKind.medium:
        unawaited(HapticFeedback.mediumImpact());
      case HapticKind.heavy:
        unawaited(HapticFeedback.heavyImpact());
    }
  }
}
