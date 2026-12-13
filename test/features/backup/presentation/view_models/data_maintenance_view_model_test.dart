import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/presentation/sample_texts.dart';
import 'package:momentum/src/core/services/device_file/device_file_providers.dart';
import 'package:momentum/src/features/backup/domain/backup_format_exception.dart';
import 'package:momentum/src/features/backup/presentation/view_models/data_maintenance_view_model.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../../../helpers/app_data_overrides.dart';
import '../../../../helpers/fake_device_file_service.dart';
import '../../../../helpers/fixed_clock.dart';

final _task = Task(id: 't', title: 'mine', createdAt: testNow);
final _habit = Habit(id: 'h', name: 'mine', createdAt: testNow);

// A file written by the first version of the format.
final Uint8List _file = File('test/fixtures/v1/backup.json').readAsBytesSync();

void main() {
  late FakeDeviceFileService files;
  late ProviderContainer container;

  setUp(() async {
    files = FakeDeviceFileService();
    container = ProviderContainer(
      overrides: [
        ...appDataOverrides(tasks: [_task], habits: [_habit]),
        deviceFileServiceProvider.overrideWithValue(files),
      ],
    );
    addTearDown(container.dispose);
    await container.read(appDataProvider.future);
  });

  DataMaintenanceViewModel maintenance() =>
      container.read(dataMaintenanceViewModelProvider.notifier);

  List<String> titles() => [
    for (final task in container.read(allTasksProvider)) task.title,
  ];

  test('restoring a backup replaces the tasks and habits', () async {
    files.fileToPick = _file;

    final data = await maintenance().pickBackup(dialogTitle: 'Open');
    // Nothing changes before the user confirms.
    expect(titles(), ['mine']);
    maintenance().restore(data!);

    final written = jsonDecode(utf8.decode(_file)) as Map<String, Object?>;
    Object? stored(Iterable<Map<String, Object?>> items) =>
        jsonDecode(jsonEncode(items.toList()));
    expect(
      stored(container.read(allTasksProvider).map((t) => t.toJson())),
      written['tasks'],
    );
    expect(
      stored(container.read(allHabitsProvider).map((h) => h.toJson())),
      written['habits'],
    );
  });

  test('an invalid file changes nothing', () async {
    files.fileToPick = utf8.encode('{"app": "other"}');

    await expectLater(
      maintenance().pickBackup(dialogTitle: 'Open'),
      throwsA(isA<BackupFormatException>()),
    );
    expect(titles(), ['mine']);
  });

  test('exports what is there', () async {
    expect(await maintenance().exportBackup(dialogTitle: 'Save'), isTrue);

    final content =
        jsonDecode(utf8.decode(files.savedBytes!)) as Map<String, Object?>;
    expect(content['tasks'], [_task.toJson()]);
    expect(content['habits'], hasLength(1));
  });

  test('the example data is added to what is there', () {
    maintenance().loadSample(
      sampleTexts(lookupAppLocalizations(const Locale('en'))),
    );

    expect(titles().length, greaterThan(1));
    expect(titles().last, 'mine');
    expect(container.read(allHabitsProvider).first, _habit);
  });

  test('erasing removes every task and habit', () {
    maintenance().eraseAll();

    expect(container.read(allTasksProvider), isEmpty);
    expect(container.read(allHabitsProvider), isEmpty);
  });
}
