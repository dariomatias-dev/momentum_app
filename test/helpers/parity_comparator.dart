// Kept identical in test/helpers/ of the app and of packages/app_ui, since the
// package cannot import the app's tests. scripts/verify.sh fails when the two
// drift apart.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

/// Golden comparator that accepts up to [tolerance] of differing pixels.
///
/// Reference images are rendered on another run of the engine, so a few
/// anti-aliased edge pixels can legitimately differ; anything beyond the
/// tolerance is a real visual change. On failure the diff images are
/// written under `failures/` in [failuresBase].
class ParityComparator extends LocalFileComparator {
  /// Creates a comparator that resolves goldens relative to [testFile].
  ///
  /// [failuresBase] is the directory whose `failures/` folder receives the
  /// diff images; it defaults to the test file's directory.
  new(super.testFile, {this.tolerance = defaultTolerance, this.failuresBase});

  /// Share of differing pixels accepted: 0.5%.
  static const defaultTolerance = 0.005;

  /// Share of differing pixels accepted, from 0 to 1.
  final double tolerance;

  /// Directory whose `failures/` folder receives the diff images, or null
  /// for the test file's directory.
  final Uri? failuresBase;

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );

    if (result.passed || result.diffPercent <= tolerance) {
      result.dispose();
      return true;
    }

    final error = await generateFailureOutput(
      result,
      golden,
      failuresBase ?? basedir,
    );
    result.dispose();
    throw FlutterError(error);
  }
}
