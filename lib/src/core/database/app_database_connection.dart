import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:momentum/src/core/database/app_database.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Opens the database file in [directory], by default the documents of the
/// app, on a background isolate. Nothing is opened before the first query.
QueryExecutor openAppDatabaseConnection({
  Future<Directory> Function() directory = getApplicationDocumentsDirectory,
}) => LazyDatabase(() async {
  final folder = await directory();
  return NativeDatabase.createInBackground(
    File(p.join(folder.path, appDatabaseFileName)),
  );
});
