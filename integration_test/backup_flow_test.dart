import 'dart:typed_data';

import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import 'helpers/app_harness.dart';

final class _File extends PlatformFile {
  new(this.bytes);

  final Uint8List bytes;

  @override
  String get name => 'backup.json';

  @override
  Uri get uri => Uri.file('/backup.json');

  @override
  Never get xFile => throw UnimplementedError();

  @override
  int? lengthSync() => bytes.length;

  @override
  Future<int?> length() async => bytes.length;

  @override
  Future<Uint8List> readAsBytes() async => bytes;

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);
}

// Keeps what was saved and hands it back, in place of the system dialogs.
class _Picker extends FilePickerPlatform {
  Uint8List? saved;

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
    saved = bytes;
    return Uri.file('/$fileName');
  }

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
  }) async => saved == null ? null : _File(saved!);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('erased data comes back from an exported backup', (tester) async {
    final real = FilePickerPlatform.instance;
    FilePickerPlatform.instance = _Picker();
    addTearDown(() => FilePickerPlatform.instance = real);
    final container = await launchApp(tester);

    Future<List<Task>> stored() async {
      await container.read(tasksViewModelProvider.notifier).flush();
      return await container.read(taskRepositoryProvider).loadAll();
    }

    container
        .read(tasksViewModelProvider.notifier)
        .add(
          Task(id: 't', title: 'Regar as plantas', createdAt: DateTime.now()),
        );
    await tester.settle();
    final before = await stored();

    await tester.tapOn(find.byTooltip('Ajustes'));
    await tester.tapInScreen(SettingsScreen, find.text('Exportar backup'));
    await tester.tapInScreen(
      SettingsScreen,
      find.text('Apagar todos os dados'),
    );
    await tester.tapOn(find.text('Apagar tudo'));
    expect(await stored(), isEmpty);

    await tester.tapInScreen(SettingsScreen, find.text('Importar backup'));
    await tester.tapOn(find.text('Restaurar'));
    expect(await stored(), before);
  });
}
