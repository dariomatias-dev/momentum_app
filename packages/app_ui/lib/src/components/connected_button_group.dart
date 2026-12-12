import 'package:app_ui/src/components/button_group_item.dart';
import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/motion/motion_scope.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Material 3 Expressive connected button group, single select.
///
/// Segments share small inner corners, the selected one becomes fully round,
/// and the pressed one briefly widens while its neighbours yield space.
/// Flutter has no native widget for this yet; its semantics mirror a radio
/// group.
class ConnectedButtonGroup<T> extends StatefulWidget {
  /// A group of [items] with [selected] chosen; disabled when [onChanged] is
  /// null.
  const new({
    required this.items,
    required this.selected,
    required this.onChanged,
    super.key,
    this.height = defaultHeight,
    this.selectedColor,
    this.onSelectedColor,
  });

  /// The choices.
  final List<ButtonGroupItem<T>> items;

  /// Value of the chosen item.
  final T selected;

  /// Called with a newly chosen value, or null to disable the group.
  final ValueChanged<T>? onChanged;

  /// Height of the segments.
  final double height;

  /// Fill of the chosen segment; defaults to the primary color.
  final Color? selectedColor;

  /// Content color of the chosen segment; defaults to the on-primary color.
  final Color? onSelectedColor;

  /// Default [height].
  static const defaultHeight = 52.0;

  /// Share of its width the pressed segment grows by.
  static const pressedGrowth = 0.14;

  /// Opacity of a disabled group, as Material specifies.
  static const disabledOpacity = 0.38;

  @override
  State<ConnectedButtonGroup<T>> createState() =>
      _ConnectedButtonGroupState<T>();
}

class _ConnectedButtonGroupState<T> extends State<ConnectedButtonGroup<T>> {
  static const double _gap = AppSpacing.xxs;

  int? _pressed;

  @override
  Widget build(BuildContext context) {
    final count = widget.items.length;
    final onChanged = widget.onChanged;

    return LayoutBuilder(
      builder: (context, constraints) {
        final base = (constraints.maxWidth - _gap * (count - 1)) / count;
        const growth = ConnectedButtonGroup.pressedGrowth;
        double widthOf(int i) {
          if (_pressed == null || count == 1) return base;
          if (i == _pressed) return base * (1 + growth);
          return base - base * growth / (count - 1);
        }

        final group = Semantics(
          container: true,
          child: Row(
            children: [
              for (final (i, item) in widget.items.indexed) ...[
                if (i > 0) const SizedBox(width: _gap),
                _Segment<T>(
                  item: item,
                  selected: item.value == widget.selected,
                  pressed: _pressed == i,
                  first: i == 0,
                  last: i == count - 1,
                  width: widthOf(i),
                  height: widget.height,
                  selectedColor: widget.selectedColor,
                  onSelectedColor: widget.onSelectedColor,
                  onPressChanged: (down) =>
                      setState(() => _pressed = down ? i : null),
                  onSelected: onChanged,
                ),
              ],
            ],
          ),
        );
        return onChanged == null
            ? Opacity(
                opacity: ConnectedButtonGroup.disabledOpacity,
                child: group,
              )
            : group;
      },
    );
  }
}

/// One button of a group. The chosen one and the outer edges are fully round;
/// inner edges tighten while pressed.
class _Segment<T> extends StatelessWidget {
  const new({
    required this.item,
    required this.selected,
    required this.pressed,
    required this.first,
    required this.last,
    required this.width,
    required this.height,
    required this.selectedColor,
    required this.onSelectedColor,
    required this.onPressChanged,
    required this.onSelected,
  });

  final ButtonGroupItem<T> item;
  final bool selected;
  final bool pressed;
  final bool first;
  final bool last;
  final double width;
  final double height;
  final Color? selectedColor;
  final Color? onSelectedColor;
  final ValueChanged<bool> onPressChanged;

  /// Null disables the segment.
  final ValueChanged<T>? onSelected;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final spatial = Motion.spatialFast(context);
    final effects = Motion.effects(context);
    final full = height / 2;
    final enabled = onSelected != null;

    Radius corner({required bool outer}) => Radius.circular(
      selected || outer ? full : (pressed ? AppRadius.small : AppRadius.inner),
    );
    final radius = BorderRadius.horizontal(
      left: corner(outer: first),
      right: corner(outer: last),
    );

    final background = selected
        ? (selectedColor ?? cs.primary)
        : cs.surfaceContainerHighest;
    final foreground = selected
        ? (onSelectedColor ?? cs.onPrimary)
        : cs.onSurfaceVariant;

    Widget content = AnimatedDefaultTextStyle(
      duration: effects.duration,
      curve: effects.curve,
      style: text.labelLarge!.copyWith(color: foreground),
      child: IconTheme.merge(
        data: IconThemeData(color: foreground, size: AppSizes.iconMd),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (item.icon != null) ...[
              item.icon!,
              if (item.label.isNotEmpty)
                const SizedBox(width: AppSpacing.xsPlus),
            ],
            if (item.label.isNotEmpty)
              Flexible(
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.fade,
                  softWrap: false,
                ),
              ),
          ],
        ),
      ),
    );
    if (item.tooltip != null) {
      content = Tooltip(message: item.tooltip, child: content);
    }

    final tap = enabled
        ? () {
            onPressChanged(false);
            if (!selected) {
              context.haptic(HapticKind.selection);
              onSelected!(item.value);
            }
          }
        : null;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      button: true,
      enabled: enabled,
      label: [
        if (item.label.isNotEmpty) item.label,
        if (item.tooltip != null) item.tooltip,
      ].join(', '),
      // The ink's own node is excluded below, so the action is declared here.
      onTap: tap,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: spatial.duration,
        curve: spatial.curve,
        width: width,
        height: height,
        // Ink is clipped by this container's animating outline, so the press
        // feedback always matches the segment's current shape and width.
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: background, borderRadius: radius),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTapDown: enabled ? (_) => onPressChanged(true) : null,
            onTapCancel: () => onPressChanged(false),
            onTap: tap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
