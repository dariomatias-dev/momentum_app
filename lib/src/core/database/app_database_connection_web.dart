import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';

/// Opens the database kept by the browser, with SQLite compiled to
/// WebAssembly in a worker. Nothing is opened before the first query.
QueryExecutor openAppDatabaseConnection() => LazyDatabase(() async {
  final result = await WasmDatabase.open(
    databaseName: 'momentum',
    sqlite3Uri: Uri.parse('sqlite3.wasm'),
    driftWorkerUri: Uri.parse('drift_worker.js'),
  );
  return result.resolvedExecutor;
});
