import 'dart:math' as math;

import 'package:app_ui/src/components/fab_menu_item.dart';
import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/motion/app_springs.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_elevations.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Material 3 Expressive FAB menu: the FAB morphs into a round close button
/// and fans out a stack of pill-shaped actions over a scrim.
///
/// Place it as the top layer of a [Stack] that covers the whole screen, so
/// the scrim can dim everything behind it. The system back gesture closes it.
class FabMenu extends StatefulWidget {
  /// A menu of [items], shown while [visible].
  const new({
    required this.items,
    required this.visible,
    required this.tooltip,
    required this.closeTooltip,
    required this.closeLabel,
    super.key,
    this.margin = const EdgeInsets.all(AppSpacing.md),
  });

  /// The actions, listed top to bottom.
  final List<FabMenuItem> items;

  /// Whether the FAB is shown; hiding it closes the menu.
  final bool visible;

  /// Tooltip and accessible name of the closed FAB.
  final String tooltip;

  /// Tooltip of the FAB while open.
  final String closeTooltip;

  /// Accessible name of the FAB while open.
  final String closeLabel;

  /// Distance from the bottom right corner.
  final EdgeInsets margin;

  /// Side of the closed FAB.
  static const closedSize = 64.0;

  /// Side of the round close button.
  static const openSize = 56.0;

  /// Opacity of the scrim behind the open menu.
  static const scrimOpacity = 0.32;

  @override
  State<FabMenu> createState() => _FabMenuState();
}

class _FabMenuState extends State<FabMenu> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: MotionTokens.spatialDefault.duration,
    reverseDuration: Durations.short4,
  );

  bool get _open => _controller.status.isForwardOrCompleted;

  @override
  void didUpdateWidget(FabMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.visible && _open) _animate(open: false);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animate({required bool open}) {
    if (Motion.reduced(context)) {
      _controller.value = open ? 1 : 0;
    } else if (open) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  void _toggle() {
    context.haptic(HapticKind.medium);
    setState(() => _animate(open: !_open));
  }

  void _close() => setState(() => _animate(open: false));

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final spec = Motion.spatial(context);

    return PopScope(
      canPop: !_open,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Stack(
        children: [
          // The scrim is always positioned: a non-positioned child would
          // collapse the stack to its own size and hide the FAB.
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => IgnorePointer(
                ignoring: _controller.value == 0,
                child: GestureDetector(
                  onTap: _close,
                  child: ColoredBox(
                    color: cs.scrim.withValues(
                      alpha:
                          FabMenu.scrimOpacity * _controller.value.clamp(0, 1),
                    ),
                  ),
                ),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: spec.duration,
            curve: spec.curve,
            right: widget.margin.right,
            bottom: widget.margin.bottom,
            child: AnimatedScale(
              scale: widget.visible ? 1 : 0,
              duration: spec.duration,
              curve: spec.curve,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final (i, item) in widget.items.indexed)
                    _FabMenuEntry(
                      item: item,
                      progress: _controller,
                      order: widget.items.length - 1 - i,
                      onPressed: () {
                        _close();
                        item.onPressed();
                      },
                    ),
                  const SizedBox(height: AppSpacing.sm),
                  _FabToggle(
                    progress: _controller,
                    tooltip: widget.tooltip,
                    closeTooltip: widget.closeTooltip,
                    closeLabel: widget.closeLabel,
                    onPressed: _toggle,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One labelled action. Actions closest to the FAB appear first, staggered
/// by [order].
class _FabMenuEntry extends StatefulWidget {
  const new({
    required this.item,
    required this.progress,
    required this.order,
    required this.onPressed,
  });

  final FabMenuItem item;
  final Animation<double> progress;
  final int order;
  final VoidCallback onPressed;

  @override
  State<_FabMenuEntry> createState() => _FabMenuEntryState();
}

class _FabMenuEntryState extends State<_FabMenuEntry> {
  // Share of the opening each entry waits for the one before it, and how
  // much of the opening its own entrance takes.
  static const _stagger = 0.12;
  static const _span = 0.55;

  // Scale an entry grows from.
  static const _enterScale = 0.6;

  late CurvedAnimation _animation = _curve();

  CurvedAnimation _curve() => CurvedAnimation(
    parent: widget.progress,
    curve: Interval(
      math.min(1, widget.order * _stagger),
      math.min(1, _span + widget.order * _stagger),
    ),
  );

  @override
  void didUpdateWidget(_FabMenuEntry oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.order != widget.order) {
      _animation.dispose();
      _animation = _curve();
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final value = _animation.value;
        if (value == 0) return const SizedBox.shrink();
        final t = MotionTokens.spatialFast.transform(value);
        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          child: Opacity(
            opacity: value.clamp(0, 1),
            child: Transform.translate(
              offset: Offset(0, (1 - t) * AppSpacing.lgXl),
              child: Transform.scale(
                scale: _enterScale + (1 - _enterScale) * t,
                alignment: Alignment.centerRight,
                child: child,
              ),
            ),
          ),
        );
      },
      child: Material(
        color: cs.primaryContainer,
        shape: const StadiumBorder(),
        elevation: AppElevations.low,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onPressed,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lgXl,
              AppSpacing.md,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.item.icon, color: cs.onPrimaryContainer),
                const SizedBox(width: AppSpacing.smMd),
                Text(
                  widget.item.label,
                  style: text.titleMedium!.copyWith(
                    color: cs.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Main button: rounds out and turns the plus into a close icon as the menu
/// opens.
class _FabToggle extends StatelessWidget {
  const new({
    required this.progress,
    required this.tooltip,
    required this.closeTooltip,
    required this.closeLabel,
    required this.onPressed,
  });

  final AnimationController progress;
  final String tooltip;
  final String closeTooltip;
  final String closeLabel;
  final VoidCallback onPressed;

  // Turns the plus into a close icon.
  static const double _iconTurn = math.pi * 3 / 4;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final open = progress.status.isForwardOrCompleted;
        final t = MotionTokens.spatialFast.transform(progress.value);
        const closedRadius = AppRadius.largeIncreased;
        final radius = closedRadius + (AppRadius.extraLarge - closedRadius) * t;
        return Tooltip(
          message: open ? closeTooltip : tooltip,
          child: Semantics(
            button: true,
            expanded: open,
            label: open ? closeLabel : tooltip,
            onTap: onPressed,
            excludeSemantics: true,
            child: Material(
              color: Color.lerp(cs.primaryContainer, cs.primary, t),
              elevation: AppElevations.raised,
              // The shape is driven every frame by the progress, so the ink
              // is clipped by the live shape, not a lagging one.
              animationDuration: Duration.zero,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              ),
              child: InkWell(
                onTap: onPressed,
                child: SizedBox.square(
                  dimension:
                      FabMenu.openSize +
                      (FabMenu.closedSize - FabMenu.openSize) * (1 - t),
                  child: Transform.rotate(
                    angle: t * _iconTurn,
                    child: Icon(
                      Icons.add_rounded,
                      size: AppSizes.iconXl,
                      color: Color.lerp(cs.onPrimaryContainer, cs.onPrimary, t),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
