import 'dart:convert';

import 'package:momentum/src/core/services/device_file/device_file_service.dart';
import 'package:momentum/src/core/utils/dates.dart';
import 'package:momentum/src/features/backup/domain/backup_codec.dart';
import 'package:momentum/src/features/backup/domain/backup_data.dart';
import 'package:momentum/src/features/backup/domain/backup_format_exception.dart';
import 'package:momentum/src/features/backup/domain/backup_repository.dart';
import 'package:momentum/src/features/habits/domain/entities/habit.dart';
import 'package:momentum/src/features/tasks/domain/entities/task.dart';

/// [BackupRepository] over the file dialogs.
class BackupRepositoryImpl implements BackupRepository {
  /// Saves and opens through [_files].
  const new(this._files);

  final DeviceFileService _files;

  @override
  Future<bool> save({
    required List<Task> tasks,
    required List<Habit> habits,
    required DateTime now,
    required String dialogTitle,
  }) => _files.saveFile(
    fileName: 'momentum-${Dates.key(now)}.json',
    bytes: utf8.encode(BackupCodec.encode(tasks, habits, now)),
    mimeType: 'application/json',
    dialogTitle: dialogTitle,
  );

  @override
  Future<BackupData?> open({
    required DateTime now,
    required String dialogTitle,
  }) async {
    final bytes = await _files.pickFile(
      allowedExtensions: const ['json'],
      dialogTitle: dialogTitle,
    );
    if (bytes == null) return null;
    final String source;
    try {
      source = utf8.decode(bytes);
    } on FormatException {
      throw const BackupFormatException(BackupError.malformed);
    }
    return BackupCodec.decode(source, now: now);
  }
}
