import 'package:flutter/widgets.dart';

/// One destination of the navigation bar.
class NavDestination {
  /// A destination shown with [label] and [icon].
  const new({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  /// Its name.
  final String label;

  /// Its icon while another is selected.
  final IconData icon;

  /// Its icon while selected.
  final IconData selectedIcon;
}
