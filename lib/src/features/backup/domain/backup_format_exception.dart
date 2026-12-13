/// Why a file can't be restored.
enum BackupError {
  /// Not a backup of this app.
  notMomentum,

  /// Written by a newer version of the app.
  unsupportedVersion,

  /// Not JSON, or its content is corrupted.
  malformed,
}

/// A file that can't be restored. The message for the user is chosen by
/// [error] where it is shown.
class BackupFormatException implements FormatException {
  /// Failed because of [error].
  const new(this.error, [this.source]);

  /// Why it failed.
  final BackupError error;

  @override
  final Object? source;

  @override
  String get message => 'Invalid backup: ${error.name}';

  @override
  int? get offset => null;

  @override
  String toString() => 'BackupFormatException: $message';
}
