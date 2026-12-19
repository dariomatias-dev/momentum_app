import 'package:integration_test/integration_test_driver.dart';

// Writes the frame timings to build/perf_report.json.
Future<void> main() => integrationDriver(
  responseDataCallback: (data) =>
      writeResponseData(data, testOutputFilename: 'perf_report'),
);
