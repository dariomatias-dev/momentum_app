import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Bottom action bar shared by every editor sheet.
///
/// One height, one shape family and one type style for all actions: the
/// primary action fills the remaining width, and an optional destructive
/// action sits on the leading side as a tonal error button of the same
/// height.
class EditorActions extends StatelessWidget {
  /// A primary action, plus a delete action when [onDelete] is set.
  const new({
    required this.primaryLabel,
    required this.primaryIcon,
    required this.onPrimary,
    super.key,
    this.onDelete,
    this.deleteLabel,
  }) : assert(
         onDelete == null || deleteLabel != null,
         'A delete button needs a label.',
       );

  /// Text of the primary action.
  final String primaryLabel;

  /// Icon of the primary action.
  final IconData primaryIcon;

  /// Runs the primary action, or null to disable it.
  final VoidCallback? onPrimary;

  /// Deletes the edited item; shows the delete button when set.
  final VoidCallback? onDelete;

  /// Text of the delete action.
  final String? deleteLabel;

  /// Height of every action.
  static const height = 56.0;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final label = Theme.of(context).textTheme.titleSmall;

    return Row(
      children: [
        if (onDelete != null) ...[
          FilledButton.tonalIcon(
            clipBehavior: Clip.antiAlias,
            onPressed: onDelete,
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, height),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              backgroundColor: cs.errorContainer,
              foregroundColor: cs.onErrorContainer,
              textStyle: label,
            ),
            icon: const Icon(Icons.delete_outline_rounded),
            label: Text(deleteLabel!),
          ),
          const SizedBox(width: AppSpacing.smMd),
        ],
        Expanded(
          child: FilledButton.icon(
            clipBehavior: Clip.antiAlias,
            onPressed: onPrimary,
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, height),
              textStyle: label,
            ),
            icon: Icon(primaryIcon),
            label: Text(primaryLabel),
          ),
        ),
      ],
    );
  }
}
