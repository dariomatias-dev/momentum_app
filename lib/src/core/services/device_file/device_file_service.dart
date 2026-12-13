import 'dart:typed_data';

/// Lets the user save a file to the device, or pick one from it.
abstract interface class DeviceFileService {
  /// Lets the user choose where to save [bytes], suggesting [fileName].
  /// Returns false when the user gives up.
  Future<bool> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    required String dialogTitle,
  });

  /// Lets the user pick a file and reads it. Returns null when the user
  /// gives up; throws a [FileTooLargeException] past the size accepted.
  Future<Uint8List?> pickFile({
    required List<String> allowedExtensions,
    required String dialogTitle,
  });
}

/// The picked file is bigger than what the app accepts.
class FileTooLargeException implements Exception {
  /// A file over the limit.
  const new();

  @override
  String toString() => 'FileTooLargeException';
}
