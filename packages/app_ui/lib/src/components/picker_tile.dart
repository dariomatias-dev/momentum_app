import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// A row that opens a picker, such as date, time or repeat.
///
/// Shows the current value on the trailing side and a chevron, so it reads
/// as "opens something", unlike a chip, which reads as "select this". When
/// [onClear] is set and a value is present, a clear button replaces the
/// chevron.
class PickerTile extends StatelessWidget {
  /// A row titled [title] showing [value]; disabled when [onTap] is null.
  const new({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
    super.key,
    this.isSet = false,
    this.onClear,
    this.clearTooltip,
    this.subtitle,
  }) : assert(
         onClear == null || clearTooltip != null,
         'A clear button needs a tooltip to be accessible.',
       );

  /// Leading icon.
  final IconData icon;

  /// Main text.
  final String title;

  /// Current value, or a placeholder such as "Doesn't repeat".
  final String value;

  /// Whether [value] is a real choice, highlighted, rather than a
  /// placeholder.
  final bool isSet;

  /// Opens the picker, or null to disable the row.
  final VoidCallback? onTap;

  /// Clears the value; shows a clear button while [isSet].
  final VoidCallback? onClear;

  /// Tooltip and accessible name of the clear button.
  final String? clearTooltip;

  /// Text under the title, such as why the row is disabled.
  final String? subtitle;

  /// Widest the value may grow before it is truncated.
  static const valueMaxWidth = 160.0;

  /// Opacity of disabled content, as Material specifies.
  static const disabledOpacity = 0.38;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final enabled = onTap != null;
    final disabledColor = cs.onSurface.withValues(alpha: disabledOpacity);
    final valueColor = !enabled
        ? disabledColor
        : isSet
        ? cs.primary
        : cs.onSurfaceVariant;
    return MergeSemantics(
      child: ListTile(
        enabled: enabled,
        onTap: onTap,
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: valueMaxWidth),
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.labelLarge!.copyWith(
                  color: valueColor,
                  fontWeight: isSet ? FontWeight.w700 : null,
                ),
              ),
            ),
            if (isSet && onClear != null && enabled)
              IconButton(
                tooltip: clearTooltip,
                visualDensity: VisualDensity.compact,
                icon: const Icon(Icons.close_rounded, size: AppSizes.iconLg),
                onPressed: onClear,
              )
            else
              Padding(
                padding: const EdgeInsets.only(left: AppSpacing.xs),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: enabled ? cs.onSurfaceVariant : disabledColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
