import 'dart:async';

import 'package:app_ui/src/feedback/haptics.dart';
import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:app_ui/src/shapes/polar_shape_border.dart';
import 'package:app_ui/src/tokens/app_durations.dart';
import 'package:app_ui/src/tokens/app_sizes.dart';
import 'package:app_ui/src/tokens/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Color of a toast's icon.
enum ToastTone {
  /// A plain confirmation.
  neutral,

  /// A completed action.
  success,

  /// A removal or a failure.
  destructive,
}

/// Single entry point for transient feedback.
///
/// Every toast has an icon, concise copy and, for recoverable actions, an
/// undo action, preferred over confirmation dialogs because it doesn't
/// interrupt the flow.
abstract final class AppToast {
  /// Whether a toast is on screen, so the shell can lift the FAB above it.
  static final visible = ValueNotifier<bool>(false);

  /// The app's messenger, so toasts work from any context, including
  /// callbacks whose originating widget is already gone.
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  /// The app's navigator, whose context outlives any single screen.
  static final navigatorKey = GlobalKey<NavigatorState>();

  /// Opacity of the shaped badge behind the icon.
  static const badgeOpacity = 0.22;

  /// Shows [message], replacing any toast on screen.
  ///
  /// With [actionLabel], the toast stays longer and offers [onAction].
  static void show(
    BuildContext context,
    String message, {
    IconData? icon,
    ToastTone tone = ToastTone.neutral,
    String? actionLabel,
    VoidCallback? onAction,
    Duration? duration,
  }) {
    final messenger = messengerKey.currentState;
    // The messenger sits above the app theme, so styling comes from a
    // context below it.
    final themeContext = context.mounted
        ? context
        : navigatorKey.currentContext;
    if (messenger == null || themeContext == null) return;
    final cs = Theme.of(themeContext).colorScheme;
    final text = Theme.of(themeContext).textTheme;
    final accent = switch (tone) {
      ToastTone.neutral || ToastTone.success => cs.inversePrimary,
      ToastTone.destructive => cs.errorContainer,
    };

    messenger.hideCurrentSnackBar();
    final controller = messenger.showSnackBar(
      SnackBar(
        // Short for plain confirmations, longer when there is an action to
        // reach. `persist: false` matters: by default a snack bar with an
        // action never dismisses itself.
        duration:
            duration ??
            (actionLabel == null
                ? AppDurations.toastShort
                : AppDurations.toastLong),
        persist: false,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.smMd,
          AppSpacing.xsPlus,
          AppSpacing.sm,
          AppSpacing.xsPlus,
        ),
        content: Semantics(
          liveRegion: true,
          child: Row(
            children: [
              if (icon != null) ...[
                SizedBox.square(
                  dimension: AppSizes.badge,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: accent.withValues(alpha: badgeOpacity),
                      shape: PolarShapeBorder(MShape.cookie9),
                    ),
                    child: Icon(icon, size: AppSizes.iconMd, color: accent),
                  ),
                ),
                const SizedBox(width: AppSpacing.smMd),
              ],
              Expanded(
                child: Text(
                  message,
                  style: text.bodyMedium!.copyWith(color: cs.onInverseSurface),
                ),
              ),
            ],
          ),
        ),
        action: actionLabel == null
            ? null
            : SnackBarAction(
                label: actionLabel,
                onPressed: () {
                  // The originating widget may be gone, such as a dismissed
                  // row, so the haptic uses the navigator's context.
                  navigatorKey.currentContext?.haptic(HapticKind.selection);
                  onAction?.call();
                },
              ),
      ),
    );
    visible.value = true;
    unawaited(
      controller.closed.then((_) {
        // Another toast may already have replaced this one.
        if (messenger.mounted) visible.value = false;
      }),
    );
  }

  /// A failure that needs nothing from the user beyond reading it.
  static void error(BuildContext context, String message) => show(
    context,
    message,
    icon: Icons.error_outline_rounded,
    tone: ToastTone.destructive,
  );

  /// A recoverable removal: [undoLabel] runs [undo], then confirms with
  /// [restoredMessage].
  static void undoable(
    BuildContext context,
    String message,
    VoidCallback undo, {
    required String undoLabel,
    required String restoredMessage,
    IconData icon = Icons.delete_outline_rounded,
  }) {
    show(
      context,
      message,
      icon: icon,
      tone: ToastTone.destructive,
      actionLabel: undoLabel,
      onAction: () {
        undo();
        final current = navigatorKey.currentContext;
        if (current != null) {
          show(current, restoredMessage, icon: Icons.restore_rounded);
        }
      },
    );
  }
}
