import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Title of a section, with an optional trailing widget.
class SectionHeader extends StatelessWidget {
  /// A header reading [title].
  const new(
    this.title, {
    super.key,
    this.trailing,
    this.color,
    this.padding = const EdgeInsets.fromLTRB(
      AppSpacing.xs,
      AppSpacing.lgXlPlus,
      AppSpacing.xs,
      AppSpacing.smMd,
    ),
  });

  /// Variant for the top of a pane, with no gap above, so that it starts level
  /// with what is beside it.
  const new top(this.title, {super.key, this.trailing, this.color})
    : padding = const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.xs,
        AppSpacing.smMd,
      );

  /// Tighter variant for sections inside sheets and editors.
  const new compact(this.title, {super.key, this.trailing, this.color})
    : padding = const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.lgXl,
        AppSpacing.xs,
        AppSpacing.smMd,
      );

  /// The title.
  final String title;

  /// Widget at the end, such as a button.
  final Widget? trailing;

  /// Color of the title; defaults to the on-surface color.
  final Color? color;

  /// Space around the header.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: theme.textTheme.titleMedium!.copyWith(
                  color: color ?? theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
