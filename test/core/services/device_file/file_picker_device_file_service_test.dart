import 'dart:typed_data';

import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/services/device_file/device_file_service.dart';
import 'package:momentum/src/core/services/device_file/file_picker_device_file_service.dart';

final class _File extends PlatformFile {
  new(this.bytes, {this.knownLength = true});

  final Uint8List bytes;
  final bool knownLength;
  int reads = 0;

  @override
  String get name => 'backup.json';

  @override
  Uri get uri => Uri.file('/tmp/backup.json');

  @override
  Never get xFile => throw UnimplementedError();

  @override
  int? lengthSync() => knownLength ? bytes.length : null;

  @override
  Future<int?> length() async => lengthSync();

  @override
  Future<Uint8List> readAsBytes() async {
    reads++;
    return bytes;
  }

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);
}

class _Picker extends FilePickerPlatform {
  _File? picked;
  Uri? savedTo;
  Map<String, Object?> asked = {};

  @override
  Future<PlatformFile?> pickFile({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    void Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    asked = {
      'title': dialogTitle,
      'type': type,
      'extensions': allowedExtensions,
    };
    return picked;
  }

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    List<String>? allowedExtensions,
    void Function(FilePickerStatus)? onFileSaving,
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    asked = {
      'name': fileName,
      'bytes': bytes,
      'mime': mimeType,
      'title': dialogTitle,
    };
    return savedTo;
  }
}

void main() {
  const service = FilePickerDeviceFileService(maxBytes: 4);
  final bytes = Uint8List.fromList([1, 2, 3]);
  late _Picker picker;

  setUp(() {
    final real = FilePickerPlatform.instance;
    FilePickerPlatform.instance = picker = _Picker();
    addTearDown(() => FilePickerPlatform.instance = real);
  });

  Future<bool> save() => service.saveFile(
    fileName: 'a.json',
    bytes: bytes,
    mimeType: 'application/json',
    dialogTitle: 'Save',
  );

  Future<Uint8List?> pick() =>
      service.pickFile(allowedExtensions: ['json'], dialogTitle: 'Open');

  test('saves where the user chose', () async {
    picker.savedTo = Uri.file('/tmp/a.json');

    expect(await save(), isTrue);
    expect(picker.asked, {
      'name': 'a.json',
      'bytes': bytes,
      'mime': 'application/json',
      'title': 'Save',
    });
  });

  test('a cancelled dialog saves and opens nothing', () async {
    expect(await save(), isFalse);
    expect(await pick(), isNull);
  });

  test('a browser downloads without giving a path', () async {
    const browser = FilePickerDeviceFileService(web: true);
    expect(
      await browser.saveFile(
        fileName: 'backup.json',
        bytes: Uint8List.fromList([1]),
        mimeType: 'application/json',
        dialogTitle: 'Save',
      ),
      isTrue,
    );
  });

  test('reads the picked file', () async {
    picker.picked = _File(bytes);

    expect(await pick(), bytes);
    expect(picker.asked, {
      'title': 'Open',
      'type': FileType.custom,
      'extensions': ['json'],
    });
  });

  test('rejects a file over the limit without reading it', () async {
    final file = picker.picked = _File(Uint8List(5));

    await expectLater(pick(), throwsA(isA<FileTooLargeException>()));
    expect(file.reads, 0);
  });

  test('checks the size after reading when it is unknown', () async {
    picker.picked = _File(Uint8List(5), knownLength: false);

    await expectLater(pick(), throwsA(isA<FileTooLargeException>()));
  });

  test('the limit of the app is 10 MB', () {
    expect(const FilePickerDeviceFileService().maxBytes, 10 * 1024 * 1024);
  });
}
