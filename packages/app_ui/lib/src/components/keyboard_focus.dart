import 'package:material_ui/material_ui.dart';

/// Removes focus from the current text field.
///
/// The optional event lets it be passed straight to `onTapOutside`.
void dismissKeyboard([PointerDownEvent? _]) =>
    FocusManager.instance.primaryFocus?.unfocus();

/// Unfocuses the active text field when the system keyboard closes, through
/// the back gesture or the keyboard's own button, so no field stays focused
/// without a keyboard.
class KeyboardFocusGuard extends StatefulWidget {
  /// Guards the fields below [child].
  const new({required this.child, super.key});

  /// Usually the whole app.
  final Widget child;

  @override
  State<KeyboardFocusGuard> createState() => _KeyboardFocusGuardState();
}

class _KeyboardFocusGuardState extends State<KeyboardFocusGuard>
    with WidgetsBindingObserver {
  double _inset = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final view = WidgetsBinding.instance.platformDispatcher.views.firstOrNull;
    if (view == null) return;
    final inset = view.viewInsets.bottom;
    if (inset == 0 && _inset > 0) {
      final focus = FocusManager.instance.primaryFocus;
      // Only text fields: other focused widgets don't depend on a keyboard.
      if (focus?.context?.findAncestorStateOfType<EditableTextState>() !=
          null) {
        focus!.unfocus();
      }
    }
    _inset = inset;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Focuses [node] once the enclosing route has finished its entrance.
///
/// Opening the keyboard while a sheet or screen is still animating in makes
/// both compete for the same frames, and the entrance gets skipped.
///
/// Call it after the first frame, such as from a post-frame callback in
/// `initState`: during that frame the route is still offstage and looks as if
/// it had already entered.
void focusAfterEntrance(BuildContext context, FocusNode node) {
  final animation = ModalRoute.of(context)?.animation;
  void focus() {
    // The field may be gone by the time the entrance ends.
    if (node.context != null) node.requestFocus();
  }

  if (animation == null || animation.isCompleted) {
    WidgetsBinding.instance.addPostFrameCallback((_) => focus());
    return;
  }
  void listener(AnimationStatus status) {
    if (status.isAnimating) return;
    animation.removeStatusListener(listener);
    if (status.isCompleted) focus();
  }

  animation.addStatusListener(listener);
}
