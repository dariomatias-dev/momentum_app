import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// Flutter adds the network to these two builds, to reach the tooling.
const _developmentOnly = ['debug', 'profile'];

final _internet = RegExp(
  '<uses-permission[^>]*android:name="android.permission.INTERNET"',
);

void main() {
  test('a release build does not ask for the network', () {
    final manifests = [
      for (final set in Directory('android/app/src').listSync())
        if (set is Directory &&
            !_developmentOnly.contains(
              set.uri.pathSegments.reversed.elementAt(1),
            ))
          File('${set.path}/AndroidManifest.xml'),
    ].where((file) => file.existsSync()).toList();

    expect(manifests, isNotEmpty);
    for (final manifest in manifests) {
      expect(
        _internet.hasMatch(manifest.readAsStringSync()),
        isFalse,
        reason: manifest.path,
      );
    }
  });
}
