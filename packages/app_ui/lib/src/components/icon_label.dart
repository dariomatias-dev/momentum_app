import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// An icon followed by text: inline metadata when [dense], otherwise a
/// one-line insight that wraps to the available width.
class IconLabel extends StatelessWidget {
  /// [icon] before [text].
  const new({
    required this.icon,
    required this.text,
    super.key,
    this.color,
    this.style,
    this.dense = false,
  });

  /// The icon.
  final IconData icon;

  /// The text.
  final String text;

  /// Icon color; defaults to the primary color, or to the text color when
  /// [dense].
  final Color? color;

  /// Style of the text.
  final TextStyle? style;

  /// Whether this is compact inline metadata that takes only the width it
  /// needs.
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (dense) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppSizes.iconXs, color: color ?? style?.color),
          const SizedBox(width: AppSpacing.xs),
          Flexible(child: Text(text, style: style)),
        ],
      );
    }
    return Row(
      children: [
        Icon(
          icon,
          color: color ?? theme.colorScheme.primary,
          size: AppSizes.iconLg,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text, style: style ?? theme.textTheme.bodyMedium)),
      ],
    );
  }
}
