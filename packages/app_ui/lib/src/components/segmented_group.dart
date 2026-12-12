import 'package:app_ui/src/motion/app_springs.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/theme/app_surfaces.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Material 3 Expressive grouped list: items are separated by small gaps,
/// with large outer corners on the group and small ones between items.
///
/// Children are matched by key: new ones grow and fade in, removed ones
/// collapse and fade out, and their neighbours' corners reshape smoothly.
/// Give every child a key when the list can change.
class SegmentedGroup extends StatefulWidget {
  /// Groups [children].
  const new({
    required this.children,
    super.key,
    this.color,
    this.outer = AppRadius.largeIncreased,
    this.inner = AppRadius.inner,
    this.gap = AppSpacing.xxs,
  });

  /// The items, top to bottom.
  final List<Widget> children;

  /// Fill of the items; defaults to the card surface.
  final Color? color;

  /// Corner radius at the ends of the group.
  final double outer;

  /// Corner radius between items.
  final double inner;

  /// Space between items.
  final double gap;

  /// Corners of the item at [index] in a group of [count].
  static BorderRadius radiusFor(
    int index,
    int count, {
    double outer = AppRadius.largeIncreased,
    double inner = AppRadius.inner,
  }) => BorderRadius.vertical(
    top: Radius.circular(index == 0 ? outer : inner),
    bottom: Radius.circular(index == count - 1 ? outer : inner),
  );

  @override
  State<SegmentedGroup> createState() => _SegmentedGroupState();
}

class _SegmentItem {
  new(this.key, this.child, this.controller)
    : size = CurvedAnimation(
        parent: controller,
        curve: Easing.emphasizedDecelerate,
        reverseCurve: Easing.emphasizedAccelerate,
      ),
      opacity = CurvedAnimation(
        parent: controller,
        curve: const Interval(0.2, 1),
      );

  final Key key;
  Widget child;
  final AnimationController controller;

  // Built once per item, not per frame.
  final CurvedAnimation size;
  final CurvedAnimation opacity;
  bool exiting = false;
  BorderRadius? lastRadius;

  void dispose() {
    size.dispose();
    opacity.dispose();
    controller.dispose();
  }
}

class _SegmentedGroupState extends State<SegmentedGroup>
    with TickerProviderStateMixin {
  final List<_SegmentItem> _items = [];

  Key _keyOf(Widget child, int index) => child.key ?? ValueKey<int>(index);

  _SegmentItem _itemFor(Key key, Widget child, {required bool visible}) =>
      _SegmentItem(
        key,
        child,
        AnimationController(
          vsync: this,
          duration: Durations.medium4,
          reverseDuration: Durations.medium1,
          value: visible ? 1 : 0,
        ),
      );

  @override
  void initState() {
    super.initState();
    for (final (i, child) in widget.children.indexed) {
      _items.add(_itemFor(_keyOf(child, i), child, visible: true));
    }
  }

  @override
  void didUpdateWidget(SegmentedGroup oldWidget) {
    super.didUpdateWidget(oldWidget);
    final reduced = Motion.reduced(context);
    final next = <Key, Widget>{
      for (final (i, child) in widget.children.indexed) _keyOf(child, i): child,
    };
    final previous = {for (final item in _items) item.key: item};

    final result = <_SegmentItem>[];
    for (final MapEntry(:key, value: child) in next.entries) {
      final existing = previous[key];
      if (existing != null) {
        existing.child = child;
        if (existing.exiting) {
          existing.exiting = false;
          existing.controller.forward().ignore();
        }
        result.add(existing);
      } else {
        final item = _itemFor(key, child, visible: reduced);
        if (!reduced) {
          item.controller.duration = MotionTokens.spatialDefault.duration;
          item.controller.forward().ignore();
        }
        result.add(item);
      }
    }
    // Removed items stay at their old position while they animate out.
    for (final (i, item) in _items.indexed) {
      if (next.containsKey(item.key)) continue;
      if (reduced) {
        item.dispose();
        continue;
      }
      if (!item.exiting) {
        item.exiting = true;
        item.controller.reverse().whenComplete(() {
          if (!mounted) return;
          setState(() {
            _items.remove(item);
            item.dispose();
          });
        }).ignore();
      }
      result.insert(i.clamp(0, result.length), item);
    }
    _items
      ..clear()
      ..addAll(result);
  }

  @override
  void dispose() {
    for (final item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  // Leaving items keep the corners they had, so they don't reshape while
  // collapsing.
  BorderRadius _radiusOf(_SegmentItem item, List<_SegmentItem> staying) {
    final radius = item.exiting
        ? (item.lastRadius ?? BorderRadius.circular(widget.inner))
        : SegmentedGroup.radiusFor(
            staying.indexOf(item),
            staying.length,
            outer: widget.outer,
            inner: widget.inner,
          );
    return item.lastRadius = radius;
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.card;
    final staying = _items.where((item) => !item.exiting).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, item) in _items.indexed)
          KeyedSubtree(
            key: item.key,
            child: _SegmentTile(
              item: item,
              radius: _radiusOf(item, staying),
              color: color,
              gap: i == 0 ? 0 : widget.gap,
            ),
          ),
      ],
    );
  }
}

/// One item: grows and fades in or out, with the corners of its position.
class _SegmentTile extends StatelessWidget {
  const new({
    required this.item,
    required this.radius,
    required this.color,
    required this.gap,
  });

  final _SegmentItem item;
  final BorderRadius radius;
  final Color color;
  final double gap;

  @override
  Widget build(BuildContext context) => SizeTransition(
    sizeFactor: item.size,
    alignment: Alignment.topCenter,
    child: FadeTransition(
      opacity: item.opacity,
      child: Padding(
        padding: EdgeInsets.only(top: gap),
        child: Material(
          color: color,
          clipBehavior: Clip.antiAlias,
          animationDuration: Durations.medium1,
          shape: RoundedRectangleBorder(borderRadius: radius),
          child: item.child,
        ),
      ),
    ),
  );
}
