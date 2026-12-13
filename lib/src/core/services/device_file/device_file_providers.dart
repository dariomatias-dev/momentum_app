import 'package:momentum/src/core/services/device_file/device_file_service.dart';
import 'package:momentum/src/core/services/device_file/file_picker_device_file_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_file_providers.g.dart';

/// The file dialogs of the system.
@Riverpod(keepAlive: true)
DeviceFileService deviceFileService(Ref ref) =>
    const FilePickerDeviceFileService();
