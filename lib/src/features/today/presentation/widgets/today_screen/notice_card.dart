import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

/// The frame of the cards of the day that can be dismissed.
class NoticeCard extends StatelessWidget {
  /// A card titled [title] around [child].
  const new({
    required this.icon,
    required this.shape,
    required this.title,
    required this.onDismiss,
    required this.child,
    super.key,
    this.actions = const [],
  });

  /// Icon beside the title.
  final IconData icon;

  /// Shape behind the icon.
  final MShape shape;

  /// Headline.
  final String title;

  /// Closes the card.
  final VoidCallback onDismiss;

  /// What the card tells.
  final Widget child;

  /// Buttons at its end.
  final List<Widget> actions;

  // The close button brings its own space on the right.
  static const _padding = EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.md,
    AppSpacing.sm,
    AppSpacing.md,
  );
  static const _inner = EdgeInsets.only(right: AppSpacing.smMd);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: _padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ShapeIcon(
                  shape: shape,
                  color: scheme.secondaryContainer,
                  icon: icon,
                  iconColor: scheme.onSecondaryContainer,
                  size: AppSizes.glyphSm,
                ),
                const SizedBox(width: AppSpacing.smMd),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: context.l10n.commonDismiss,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: onDismiss,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.smMd),
            Padding(padding: _inner, child: child),
            if (actions.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.smMd),
              Padding(
                padding: _inner,
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  alignment: WrapAlignment.end,
                  children: actions,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
