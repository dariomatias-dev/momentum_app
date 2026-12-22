import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Loads the icon font for every test, which the comparison with the
/// reference images draws; goldens paint text and icons as blocks anyway.
///
/// The binding is initialized first because font loading reaches it, and a
/// file with only plain `test()` calls never initializes it otherwise.
///
/// Every test opens its own database on its own executor, so the race drift
/// warns about when a database class is built twice can't happen here. Drift
/// also counts a database as open until its close completes, which never
/// happens under the fake clock of a widget test.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  setUpAll(() async {
    await _loadSdkFont('MaterialIcons', const [
      'bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ]);
  });
  await testMain();
}

/// Loads a font shipped with the Flutter SDK directly from disk, since the
/// `packages/flutter/fonts/...` asset path does not resolve in tests.
Future<void> _loadSdkFont(String family, List<String> sdkRelativePaths) async {
  final sdkRoot = _flutterSdkRoot();
  final fontLoader = FontLoader(family);
  for (final relativePath in sdkRelativePaths) {
    final file = File('${sdkRoot.path}/$relativePath');
    fontLoader.addFont(
      file.readAsBytes().then((bytes) => ByteData.view(bytes.buffer)),
    );
  }
  await fontLoader.load();
}

/// The Flutter SDK the tests are running under.
///
/// `flutter test` exports `FLUTTER_ROOT`, which works the same under FVM and
/// on CI runners. The executable is only walked as a fallback, for runners
/// that launch the test binary without that variable.
Directory _flutterSdkRoot() {
  final fromEnvironment = Platform.environment['FLUTTER_ROOT'];
  if (fromEnvironment != null && fromEnvironment.isNotEmpty) {
    return Directory(fromEnvironment);
  }

  var dir = File(Platform.resolvedExecutable).parent;
  while (dir.parent.path != dir.path) {
    final fonts = Directory('${dir.path}/bin/cache/artifacts/material_fonts');
    if (fonts.existsSync()) return dir;
    dir = dir.parent;
  }
  throw StateError(
    'Could not locate the Flutter SDK root: FLUTTER_ROOT is unset and no '
    'SDK was found above ${Platform.resolvedExecutable}.',
  );
}
