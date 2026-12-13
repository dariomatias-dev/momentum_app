import 'package:momentum/src/core/errors/error_reporter.dart';
import 'package:momentum/src/core/errors/log_error_reporter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'error_providers.g.dart';

/// Where the app records failures.
@Riverpod(keepAlive: true)
ErrorReporter errorReporter(Ref ref) => const LogErrorReporter();
