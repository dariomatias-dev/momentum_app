import 'dart:math' as math;

import 'package:app_ui/app_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/shell/widgets/home_shell/nav_destination.dart';

/// The bottom navigation bar. Its indicator follows [position], so it moves
/// with a swipe and stretches on the way between two destinations.
class AppNavigationBar extends StatelessWidget {
  /// A bar of [destinations].
  const new({
    required this.destinations,
    required this.position,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  /// What can be chosen, in order.
  final List<NavDestination> destinations;

  /// The page being shown, fractional during a swipe.
  final ValueListenable<double> position;

  /// The destination announced as selected.
  final int selectedIndex;

  /// Called with the destination tapped.
  final ValueChanged<int> onSelected;

  /// Size of the indicator at rest.
  static const indicatorSize = Size(64, 32);

  /// How much of a slot the indicator grows by, halfway between two.
  static const indicatorStretch = 0.3;

  /// Identifies the indicator.
  static const ValueKey<String> indicatorKey = ValueKey('navigation-indicator');

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return RepaintBoundary(
      child: ColoredBox(
        color: scheme.surfaceContainer,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom,
          ),
          child: SizedBox(
            height: AppSizes.navigationBarHeight,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final slot = constraints.maxWidth / destinations.length;
                return ValueListenableBuilder<double>(
                  valueListenable: position,
                  builder: (context, at, _) {
                    final between = at - at.floorToDouble();
                    final width =
                        indicatorSize.width +
                        math.sin(between * math.pi) * slot * indicatorStretch;
                    return Stack(
                      children: [
                        Positioned(
                          left: at * slot + (slot - width) / 2,
                          top: AppSpacing.smMd,
                          width: width,
                          height: indicatorSize.height,
                          child: DecoratedBox(
                            key: indicatorKey,
                            decoration: ShapeDecoration(
                              color: scheme.secondaryContainer,
                              shape: const StadiumBorder(),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            for (final (index, item) in destinations.indexed)
                              Expanded(
                                child: _Item(
                                  destination: item,
                                  emphasis: (1 - (at - index).abs()).clamp(
                                    0,
                                    1,
                                  ),
                                  selected: index == selectedIndex,
                                  onTap: () => onSelected(index),
                                ),
                              ),
                          ],
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const new({
    required this.destination,
    required this.emphasis,
    required this.selected,
    required this.onTap,
  });

  // State layers of Material 3, drawn on the indicator only.
  static const _pressedOpacity = 0.1;
  static const _hoverOpacity = 0.08;

  final NavDestination destination;
  final double emphasis;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final iconColor = Color.lerp(
      scheme.onSurfaceVariant,
      scheme.onSecondaryContainer,
      emphasis,
    );
    final labelColor = Color.lerp(
      scheme.onSurfaceVariant,
      scheme.onSurface,
      emphasis,
    );

    return Semantics(
      selected: selected,
      button: true,
      label: destination.label,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.smMd),
            SizedBox.fromSize(
              size: AppNavigationBar.indicatorSize,
              child: Material(
                type: MaterialType.transparency,
                shape: const StadiumBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  overlayColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.pressed)) {
                      return scheme.onSecondaryContainer.withValues(
                        alpha: _pressedOpacity,
                      );
                    }
                    if (states.contains(WidgetState.hovered) ||
                        states.contains(WidgetState.focused)) {
                      return scheme.onSurface.withValues(alpha: _hoverOpacity);
                    }
                    return null;
                  }),
                  child: Icon(
                    emphasis >= 0.5
                        ? destination.selectedIcon
                        : destination.icon,
                    color: iconColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              destination.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(color: labelColor),
            ),
          ],
        ),
      ),
    );
  }
}
