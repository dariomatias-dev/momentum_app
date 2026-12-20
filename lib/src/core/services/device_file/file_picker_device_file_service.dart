import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:momentum/src/core/services/device_file/device_file_service.dart';

/// [DeviceFileService] over the dialogs of the system.
class FilePickerDeviceFileService implements DeviceFileService {
  /// A service that reads files of up to [maxBytes].
  const new({this.maxBytes = 10 * 1024 * 1024, this.web = kIsWeb});

  /// The biggest file read.
  final int maxBytes;

  /// Whether this is a browser, which downloads without asking where.
  final bool web;

  @override
  Future<bool> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    required String dialogTitle,
  }) async {
    final saved = await FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
      dialogTitle: dialogTitle,
    );
    // A browser gives no path for what it downloaded.
    return web || saved != null;
  }

  @override
  Future<Uint8List?> pickFile({
    required List<String> allowedExtensions,
    required String dialogTitle,
  }) async {
    final file = await FilePicker.pickFile(
      dialogTitle: dialogTitle,
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
    );
    if (file == null) return null;
    // Asked first, so a huge file is not loaded just to be turned down.
    if ((await file.length() ?? 0) > maxBytes) {
      throw const FileTooLargeException();
    }
    final bytes = await file.readAsBytes();
    if (bytes.length > maxBytes) throw const FileTooLargeException();
    return bytes;
  }
}
