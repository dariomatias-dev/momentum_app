import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Loads the icon font for every test. Text keeps the default test font,
/// whose metrics are the same on every system; the comparison with the
/// reference images loads the real one itself.
///
/// The binding is initialized first because font loading reaches it, and a
/// file with only plain `test()` calls never initializes it otherwise.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await loadFont(
      'MaterialIcons',
      '${_flutterSdkRoot().path}/bin/cache/artifacts/material_fonts/'
          'MaterialIcons-Regular.otf',
    );
  });
  await testMain();
}

/// Loads a font file from disk under [family].
Future<void> loadFont(String family, String path) async {
  final bytes = await File(path).readAsBytes();
  await (FontLoader(
    family,
  )..addFont(Future.syncValue(ByteData.sublistView(bytes)))).load();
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
