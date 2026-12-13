import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/src/core/app_data.dart';
import 'package:momentum/src/core/services/device_file/device_file_providers.dart';
import 'package:momentum/src/core/services/device_file/device_file_service.dart';
import 'package:momentum/src/features/settings/presentation/widgets/settings_screen/data_section.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

import '../../../../../helpers/app_data_overrides.dart';
import '../../../../../helpers/fake_device_file_service.dart';
import '../../../../../helpers/fixed_clock.dart';
import '../../../../../helpers/pump_with_data.dart';
import '../../../../../helpers/settle_toast.dart';
import '../../../../../helpers/use_window.dart';

final _task = Task(id: 't', title: 'mine', createdAt: testNow);

void main() {
  late FakeDeviceFileService files;

  Future<ProviderContainer> pump(WidgetTester tester) {
    useWindow(tester);
    files = FakeDeviceFileService();
    return pumpWithData(
      tester,
      const Scaffold(body: SingleChildScrollView(child: DataSection())),
      overrides: [
        ...appDataOverrides(tasks: [_task]),
        deviceFileServiceProvider.overrideWithValue(files),
      ],
    );
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  int tasks(ProviderContainer container) =>
      container.read(allTasksProvider).length;

  testWidgets('says whether the backup was saved', (tester) async {
    await pump(tester);

    await tap(tester, 'Export backup');
    expect(find.text('Backup saved'), findsOneWidget);
    await settleToast(tester);

    files.cancelSave = true;
    await tap(tester, 'Export backup');
    expect(find.text('Backup saved'), findsNothing);

    files.failure = Exception('disk');
    await tap(tester, 'Export backup');
    expect(find.text('Could not save the backup'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('restores a backup only after confirming', (tester) async {
    final container = await pump(tester);
    files.fileToPick = File('test/fixtures/v1/backup.json').readAsBytesSync();

    await tap(tester, 'Import backup');
    expect(find.text('Restore backup?'), findsOneWidget);
    await tap(tester, 'Cancel');
    expect(container.read(allTasksProvider), [_task]);

    await tap(tester, 'Import backup');
    await tap(tester, 'Restore');
    expect(find.text('Backup restored'), findsOneWidget);
    expect(container.read(allTasksProvider), isNot(contains(_task)));
    await settleToast(tester);
  });

  testWidgets('a cancelled pick asks nothing', (tester) async {
    await pump(tester);

    await tap(tester, 'Import backup');

    expect(find.byType(Dialog), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('says why a file cannot be restored', (tester) async {
    await pump(tester);

    for (final (content, message) in [
      ('{"app": "other"}', 'The file is not a Momentum backup.'),
      (
        '{"app": "momentum", "version": 99}',
        'Backup made by a newer version of the app.',
      ),
      ('nonsense', 'The file is corrupted or not valid JSON.'),
    ]) {
      files.fileToPick = utf8.encode(content);
      await tap(tester, 'Import backup');
      expect(find.text(message), findsOneWidget);
      await settleToast(tester);
    }

    files.failure = const FileTooLargeException();
    await tap(tester, 'Import backup');
    expect(find.text('The file is larger than 10 MB.'), findsOneWidget);
    await settleToast(tester);

    files.failure = Exception('denied');
    await tap(tester, 'Import backup');
    expect(find.text('Could not open the file'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('adds the example data', (tester) async {
    final container = await pump(tester);

    await tap(tester, 'Load example data');

    expect(tasks(container), greaterThan(1));
    expect(find.text('Example data added'), findsOneWidget);
    await settleToast(tester);
  });

  testWidgets('erases only after confirming', (tester) async {
    final container = await pump(tester);

    await tap(tester, 'Erase all data');
    expect(find.text('1 task'), findsOneWidget);
    expect(find.text('0 habits and their history'), findsOneWidget);
    await tap(tester, 'Cancel');
    expect(tasks(container), 1);

    await tap(tester, 'Erase all data');
    await tap(tester, 'Erase all');
    expect(tasks(container), 0);
    expect(find.text('All data was erased'), findsOneWidget);
    await settleToast(tester);
  });
}
