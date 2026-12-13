import 'dart:ui';

/// The colors the platform offers to apps.
abstract interface class SystemColors {
  /// The accent of the system, or null where there is none.
  Future<Color?> accent();
}
