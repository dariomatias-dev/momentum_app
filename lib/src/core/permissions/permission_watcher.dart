import 'package:flutter/widgets.dart';

/// Tells when the app comes back to the front, where a permission may have
/// been changed in the system settings.
class PermissionWatcher extends StatefulWidget {
  /// Calls [onResume] on each return, over [child].
  const new({required this.onResume, required this.child, super.key});

  /// Called on each return.
  final VoidCallback onResume;

  /// The app being used.
  final Widget child;

  @override
  State<PermissionWatcher> createState() => _PermissionWatcherState();
}

class _PermissionWatcherState extends State<PermissionWatcher> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(onResume: () => widget.onResume());
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
