import 'dart:typed_data';

import 'package:momentum/src/core/services/device_file/device_file_service.dart';

/// File dialogs in memory.
class FakeDeviceFileService implements DeviceFileService {
  /// What the next pick returns; null is the user giving up.
  Uint8List? fileToPick;

  /// Whether the user gives up on saving.
  bool cancelSave = false;

  /// Thrown by the next save or pick, as a platform failure would be.
  Exception? failure;

  /// Name of the last file saved.
  String? savedName;

  /// Content of the last file saved.
  Uint8List? savedBytes;

  @override
  Future<bool> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    required String dialogTitle,
  }) async {
    if (failure case final error?) throw error;
    if (cancelSave) return false;
    savedName = fileName;
    savedBytes = bytes;
    return true;
  }

  @override
  Future<Uint8List?> pickFile({
    required List<String> allowedExtensions,
    required String dialogTitle,
  }) async {
    if (failure case final error?) throw error;
    return fileToPick;
  }
}
