import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/features/backup/domain/backup_codec.dart';
import 'package:momentum/src/features/backup/domain/backup_data.dart';
import 'package:momentum/src/features/backup/domain/backup_format_exception.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

final _now = DateTime(2026, 12, 2);

BackupData _decode(String source) => BackupCodec.decode(source, now: _now);

Matcher _failsWith(BackupError error) => throwsA(
  isA<BackupFormatException>().having((e) => e.error, 'error', error),
);

void main() {
  test('the stored backup is written back unchanged', () {
    final source = File('test/fixtures/v1/backup.json').readAsStringSync();

    final data = _decode(source);

    expect(data.tasks, isNotEmpty);
    expect(
      BackupCodec.encode(data.tasks, data.habits, data.exportedAt),
      source,
    );
  });

  test('round trip keeps the data', () {
    final task = Task(
      id: 't',
      title: 'x',
      due: _now,
      time: 600,
      recurrence: const Recurrence.daily(),
      createdAt: _now,
    );
    final habit = Habit(id: 'h', name: 'y', createdAt: _now);

    final data = _decode(BackupCodec.encode([task], [habit], _now));

    expect(data.tasks, [task]);
    expect(data.habits, [habit]);
    expect(data.exportedAt, _now);
  });

  test('missing lists, version and time are accepted', () {
    final data = _decode('{"app":"momentum"}');

    expect(data.tasks, isEmpty);
    expect(data.habits, isEmpty);
    expect(data.exportedAt, _now);
  });

  test('rejects files of other apps', () {
    expect(() => _decode('{}'), _failsWith(BackupError.notMomentum));
    expect(() => _decode('[]'), _failsWith(BackupError.notMomentum));
    expect(
      () => _decode('{"app":"other"}'),
      _failsWith(BackupError.notMomentum),
    );
  });

  test('rejects a newer version', () {
    expect(
      () => _decode('{"app":"momentum","version":2}'),
      _failsWith(BackupError.unsupportedVersion),
    );
  });

  test('rejects what is not JSON or is corrupted', () {
    for (final source in [
      'nope',
      '{"app":"momentum","version":"1"}',
      '{"app":"momentum","tasks":{}}',
      '{"app":"momentum","tasks":[{"id":"a"}]}',
      '{"app":"momentum","habits":[null]}',
    ]) {
      expect(
        () => _decode(source),
        _failsWith(BackupError.malformed),
        reason: source,
      );
    }
  });

  test('the failure is a format exception that keeps the file', () {
    const failure = BackupFormatException(BackupError.malformed, 'nope');

    expect(failure, isA<FormatException>());
    expect(failure.source, 'nope');
    expect(failure.offset, isNull);
    expect('$failure', contains('malformed'));
  });
}
