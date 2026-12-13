import 'package:momentum/src/core/services/device_file/device_file_providers.dart';
import 'package:momentum/src/features/backup/data/repositories/backup_repository_impl.dart';
import 'package:momentum/src/features/backup/domain/backup_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'backup_data_providers.g.dart';

/// Backup files on the device.
@Riverpod(keepAlive: true)
BackupRepository backupRepository(Ref ref) =>
    BackupRepositoryImpl(ref.watch(deviceFileServiceProvider));
