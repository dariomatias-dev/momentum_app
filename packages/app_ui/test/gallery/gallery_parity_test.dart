@Tags(['parity'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/parity_comparator.dart';

/// Logical size of the gallery surface, rendered at a pixel ratio of 2.
const _surface = Size(412, 915);
const _pixelRatio = 2.0;

/// Folder of the reference images, relative to the package root.
const _referenceDir = 'test/gallery/reference';

/// Every component of the design system, in light or dark.
class _Gallery extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SizedBox.expand());
  }
}

void main() {
  setUpAll(() {
    final basedir = (goldenFileComparator as LocalFileComparator).basedir;
    goldenFileComparator = ParityComparator(
      basedir.resolve('gallery_parity_test.dart'),
    );
  });

  for (final brightness in Brightness.values) {
    final reference = 'gallery_${brightness.name}.png';
    final installed = File('$_referenceDir/$reference').existsSync();

    testWidgets('gallery ${brightness.name}', skip: !installed, (tester) async {
      tester.view.physicalSize = _surface * _pixelRatio;
      tester.view.devicePixelRatio = _pixelRatio;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(brightness: brightness),
          home: const _Gallery(),
        ),
      );
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('reference/$reference'),
      );
    });
  }
}
