import 'package:app_ui/src/components/icon_label.dart';
import 'package:app_ui/src/components/shapes/shape_icon.dart';
import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/tokens/app_radius.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Visual weight of a confirmation.
enum ConfirmTone {
  /// A reversible or neutral choice, such as discarding a draft.
  neutral,

  /// Loses data: error colors on the icon and the confirming action.
  destructive,
}

/// One consequence listed in a confirmation, such as "12 days of history".
typedef ConfirmDetail = ({IconData icon, String text});

/// Material 3 confirmation dialog: hero icon, centered headline, supporting
/// text, an optional list of what is affected and two actions, dismiss as
/// text and confirm as filled.
///
/// Resolves to true when confirmed. Labels come from the caller, so the app
/// localizes them.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
  required IconData icon,
  ConfirmTone tone = ConfirmTone.neutral,
  List<ConfirmDetail> details = const [],
  IconData? confirmIcon,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialog) {
      final cs = Theme.of(dialog).colorScheme;
      final text = Theme.of(dialog).textTheme;
      final destructive = tone == ConfirmTone.destructive;
      return AlertDialog(
        icon: Center(
          child: ShapeIcon(
            shape: destructive ? MShape.burst : MShape.cookie9,
            color: destructive ? cs.errorContainer : cs.secondaryContainer,
            icon: icon,
            iconColor: destructive
                ? cs.onErrorContainer
                : cs.onSecondaryContainer,
            size: AppSizes.glyphLg,
          ),
        ),
        title: Text(title, textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: text.bodyMedium!.copyWith(color: cs.onSurfaceVariant),
            ),
            if (details.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppRadius.large),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.smMd,
                  ),
                  child: Column(
                    children: [
                      for (final (i, detail) in details.indexed) ...[
                        if (i > 0) const SizedBox(height: AppSpacing.sm),
                        IconLabel(
                          icon: detail.icon,
                          text: detail.text,
                          color: destructive ? cs.error : cs.primary,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
        actionsAlignment: MainAxisAlignment.end,
        actions: [
          TextButton(
            clipBehavior: Clip.antiAlias,
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(cancelLabel),
          ),
          FilledButton.icon(
            clipBehavior: Clip.antiAlias,
            style: destructive
                ? FilledButton.styleFrom(
                    backgroundColor: cs.error,
                    foregroundColor: cs.onError,
                  )
                : null,
            onPressed: () {
              dialog.haptic(
                destructive ? HapticKind.heavy : HapticKind.selection,
              );
              Navigator.pop(dialog, true);
            },
            icon: Icon(
              confirmIcon ?? (destructive ? icon : Icons.check_rounded),
            ),
            label: Text(confirmLabel),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

/// Asks before discarding unsaved edits. Resolves to true when it's fine to
/// leave.
Future<bool> confirmDiscard(
  BuildContext context, {
  required String title,
  required String message,
  required String discardLabel,
  required String keepEditingLabel,
}) => showConfirmDialog(
  context,
  title: title,
  message: message,
  confirmLabel: discardLabel,
  cancelLabel: keepEditingLabel,
  icon: Icons.edit_off_rounded,
  confirmIcon: Icons.close_rounded,
);

/// Destructive confirmation for irreversible actions.
Future<bool> confirmDestructive(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
  IconData icon = Icons.delete_forever_rounded,
  List<ConfirmDetail> details = const [],
}) => showConfirmDialog(
  context,
  title: title,
  message: message,
  confirmLabel: confirmLabel,
  cancelLabel: cancelLabel,
  icon: icon,
  details: details,
  tone: ConfirmTone.destructive,
);
