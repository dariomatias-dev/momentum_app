import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/features/backup/data/repositories/backup_repository_impl.dart';
import 'package:momentum/src/features/backup/domain/backup_format_exception.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../../helpers/fake_device_file_service.dart';
import '../../../helpers/fixed_clock.dart';

void main() {
  late FakeDeviceFileService files;
  late BackupRepositoryImpl repository;

  setUp(() {
    files = FakeDeviceFileService();
    repository = BackupRepositoryImpl(files);
  });

  Future<bool> save() => repository.save(
    tasks: [Task(id: 't', title: 'a task', createdAt: testNow)],
    habits: const [],
    now: testNow,
    dialogTitle: 'Save',
  );

  test('saves a file named after the day, without the settings', () async {
    expect(await save(), isTrue);

    expect(files.savedName, 'momentum-2026-12-08.json');
    final content =
        jsonDecode(utf8.decode(files.savedBytes!)) as Map<String, Object?>;
    expect(content.keys, ['app', 'version', 'exportedAt', 'tasks', 'habits']);
  });

  test('tells a cancelled save', () async {
    files.cancelSave = true;

    expect(await save(), isFalse);
  });

  test('gives nothing when no file is picked', () async {
    expect(await repository.open(now: testNow, dialogTitle: 'Open'), isNull);
  });

  test('a file that is not text is a corrupted backup', () async {
    files.fileToPick = Uint8List.fromList([0xff, 0xfe, 0x00]);

    await expectLater(
      repository.open(now: testNow, dialogTitle: 'Open'),
      throwsA(
        isA<BackupFormatException>().having(
          (e) => e.error,
          'error',
          BackupError.malformed,
        ),
      ),
    );
  });
}
