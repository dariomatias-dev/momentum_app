import 'package:app_ui/app_ui.dart';
import 'package:material_ui/material_ui.dart';

/// One fact of a notice card, after its icon.
class NoticeLine extends StatelessWidget {
  /// Reads [text] after [icon].
  const new({required this.icon, required this.text, super.key});

  /// Its icon.
  final IconData icon;

  /// The fact.
  final String text;

  /// Where the text starts, to line up what has no icon.
  static const double indent = AppSizes.iconMd + AppSpacing.sm;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xs),
    child: Row(
      children: [
        Icon(
          icon,
          size: AppSizes.iconMd,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    ),
  );
}
