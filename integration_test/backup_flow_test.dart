import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:file_picker_platform_interface/file_picker_platform_interface.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/bootstrap.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:momentum/src/core/database/database_providers.dart';
import 'package:momentum/src/core/storage/storage_providers.dart';
import 'package:momentum/src/features/settings/presentation/screens/settings_screen.dart';
import 'package:momentum/src/features/tasks/data/providers/task_data_providers.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';
import 'package:momentum/src/features/tasks/presentation/view_models/tasks_view_model.dart';

import '../test/helpers/fake_key_value_storage.dart';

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

// Some shapes never stop moving, so fixed frames instead of settling.
Future<void> _settle(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('erased data comes back from an exported backup', (tester) async {
    tester.platformDispatcher.localesTestValue = [const Locale('pt', 'BR')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final real = FilePickerPlatform.instance;
    FilePickerPlatform.instance = _Picker();
    addTearDown(() => FilePickerPlatform.instance = real);
    // Real storage code on a database in memory: the data of whoever uses
    // this device is left alone.
    final container = await bootstrap(
      overrides: [
        appDatabaseProvider.overrideWith((ref) {
          final database = AppDatabase(NativeDatabase.memory());
          ref.onDispose(database.close);
          return database;
        }),
        keyValueStorageProvider.overrideWithValue(FakeKeyValueStorage()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MomentumApp(),
      ),
    );
    await _settle(tester);

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await _settle(tester);
      await tester.tap(finder);
      await _settle(tester);
    }

    // The page builds its rows as they come into view.
    Future<void> row(String title) async {
      await tester.scrollUntilVisible(
        find.text(title),
        200,
        scrollable: find
            .descendant(
              of: find.byType(SettingsScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tap(find.text(title));
    }

    Future<List<Task>> stored() async {
      await container.read(tasksViewModelProvider.notifier).flush();
      return await container.read(taskRepositoryProvider).loadAll();
    }

    container
        .read(tasksViewModelProvider.notifier)
        .add(
          Task(id: 't', title: 'Regar as plantas', createdAt: DateTime.now()),
        );
    await _settle(tester);
    final before = await stored();

    await tap(find.byTooltip('Ajustes'));
    await row('Exportar backup');
    await row('Apagar todos os dados');
    await tap(find.text('Apagar tudo'));
    expect(await stored(), isEmpty);

    await row('Importar backup');
    await tap(find.text('Restaurar'));
    expect(await stored(), before);
  });
}
