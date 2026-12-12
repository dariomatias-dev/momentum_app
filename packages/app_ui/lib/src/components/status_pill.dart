import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Size of a [StatusPill].
enum PillSize {
  /// Inline metadata inside list rows, such as priority tags and counters.
  small,

  /// Standalone status on cards and heroes.
  medium,
}

/// Compact capsule that reports a status or a count, such as a streak,
/// progress or priority.
///
/// Shaped like a Material 3 badge, always a full pill. It is not
/// interactive: use a chip when the user can act on it.
class StatusPill extends StatelessWidget {
  /// A pill showing [label], or [child] in its place.
  const new({
    required this.foreground,
    super.key,
    this.label,
    this.child,
    this.icon,
    this.background,
    this.size = PillSize.medium,
    this.emphasized = false,
    this.semanticsLabel,
  }) : assert(label != null || child != null, 'Give a label or a child.');

  /// The text.
  final String? label;

  /// Replaces [label], such as with an animated number.
  final Widget? child;

  /// Icon before the text.
  final IconData? icon;

  /// Color of the text and icon.
  final Color foreground;

  /// Fill color; defaults to a light tint of [foreground].
  final Color? background;

  /// Size of the pill.
  final PillSize size;

  /// Whether the label is heavier, for numbers that carry the meaning.
  final bool emphasized;

  /// Replaces the visual content for screen readers.
  final String? semanticsLabel;

  /// Opacity of the default tint.
  static const tintOpacity = 0.14;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final small = size == PillSize.small;
    final base = small ? text.labelSmall! : text.labelLarge!;
    final style = base.copyWith(
      color: foreground,
      fontWeight: emphasized || small ? FontWeight.w800 : null,
    );
    final content = DefaultTextStyle.merge(
      style: style,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      child: child ?? Text(label!),
    );
    Widget pill = Container(
      padding: small
          ? const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xxs,
            )
          : EdgeInsets.fromLTRB(
              icon == null ? AppSpacing.smMd : AppSpacing.smPlus,
              AppSpacing.xsPlus,
              AppSpacing.smMd,
              AppSpacing.xsPlus,
            ),
      decoration: BoxDecoration(
        color: background ?? foreground.withValues(alpha: tintOpacity),
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: small ? AppSizes.iconXxs : AppSizes.iconMd,
              color: foreground,
            ),
            SizedBox(width: small ? AppSpacing.xxs : AppSpacing.xsPlus),
          ],
          Flexible(child: content),
        ],
      ),
    );
    if (semanticsLabel != null) {
      pill = Semantics(
        label: semanticsLabel,
        excludeSemantics: true,
        child: pill,
      );
    }
    return pill;
  }
}
