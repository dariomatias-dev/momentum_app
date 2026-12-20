@Tags(['parity'])
library;

import 'dart:io';

import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../flutter_test_config.dart';
import '../helpers/parity_comparator.dart';
import 'component_gallery.dart';

/// Folder of the reference images, relative to the package root.
const _referenceDir = 'test/gallery/reference';

// The reference images were rendered with these texts.
const GalleryLabels _labels = (
  shapes: 'Formas',
  controls: 'Controles',
  on: 'Ligado',
  off: 'Desligado',
  today: 'Hoje',
  upcoming: 'Próximas',
  progress: 'Progresso',
  save: 'Salvar',
  delete: 'Excluir',
);

void main() {
  setUpAll(() async {
    final basedir = (goldenFileComparator as LocalFileComparator).basedir;
    goldenFileComparator = ParityComparator(
      basedir.resolve('gallery_parity_test.dart'),
    );
    // Text in its real shapes, not the blocks the other tests draw.
    await loadFont(AppTypography.family, 'assets/fonts/RobotoFlex.ttf');
  });

  for (final brightness in Brightness.values) {
    final reference = 'gallery_${brightness.name}.png';
    final installed = File('$_referenceDir/$reference').existsSync();

    testWidgets('gallery ${brightness.name}', skip: !installed, (tester) async {
      await pumpGallery(tester, brightness: brightness, labels: _labels);

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('reference/$reference'),
      );
    });
  }
}
