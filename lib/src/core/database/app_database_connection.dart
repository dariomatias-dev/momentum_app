/// Opens the database: a file on devices, the storage of the browser on web.
library;

export 'app_database_connection_io.dart'
    if (dart.library.js_interop) 'app_database_connection_web.dart';
