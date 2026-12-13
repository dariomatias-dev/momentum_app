import 'dart:convert';

import 'package:momentum/src/features/backup/domain/backup_data.dart';
import 'package:momentum/src/features/backup/domain/backup_format_exception.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// Writes and reads the backup file:
/// `{"app": "momentum", "version": 1, "exportedAt", "tasks", "habits"}`.
///
/// Dates of days are `yyyy-MM-dd` and instants are ISO 8601 local time.
/// Optional fields without a value are left out.
abstract final class BackupCodec {
  /// Version of the format written.
  static const version = 1;

  static const _app = 'momentum';

  /// The file content for [tasks] and [habits], exported at [now].
  static String encode(List<Task> tasks, List<Habit> habits, DateTime now) =>
      const JsonEncoder.withIndent('  ').convert({
        'app': _app,
        'version': version,
        'exportedAt': now.toIso8601String(),
        'tasks': [for (final task in tasks) task.toJson()],
        'habits': [for (final habit in habits) habit.toJson()],
      });

  /// Reads a file, or throws a [BackupFormatException]. A file without an
  /// export time takes [now].
  static BackupData decode(String source, {required DateTime now}) {
    BackupFormatException fail(BackupError error) =>
        BackupFormatException(error, source);

    final Object? json;
    try {
      json = jsonDecode(source);
    } on FormatException {
      throw fail(BackupError.malformed);
    }
    if (json is! Map<String, Object?> || json['app'] != _app) {
      throw fail(BackupError.notMomentum);
    }
    final written = json['version'] ?? version;
    if (written is! num) throw fail(BackupError.malformed);
    if (written > version) throw fail(BackupError.unsupportedVersion);

    final content = json;
    List<T> items<T>(String key, T Function(Map<String, Object?>) read) => [
      for (final item in content[key] as List<Object?>? ?? const [])
        read(item! as Map<String, Object?>),
    ];

    // Any unexpected type or value in the content means a corrupted file.
    try {
      return BackupData(
        tasks: items('tasks', Task.fromJson),
        habits: items('habits', Habit.fromJson),
        exportedAt:
            DateTime.tryParse(json['exportedAt'] as String? ?? '') ?? now,
      );
    } on Object {
      throw fail(BackupError.malformed);
    }
  }
}
