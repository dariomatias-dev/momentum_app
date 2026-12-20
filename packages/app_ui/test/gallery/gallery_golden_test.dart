@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/golden_image.dart';
import '../helpers/parity_comparator.dart';
import 'component_gallery.dart';

const GalleryLabels _labels = (
  shapes: 'Shapes',
  controls: 'Controls',
  on: 'On',
  off: 'Off',
  today: 'Today',
  upcoming: 'Upcoming',
  progress: 'Progress',
  save: 'Save',
  delete: 'Delete',
);

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('gallery, ${brightness.name}', (tester) async {
      final previous = goldenFileComparator as LocalFileComparator;
      goldenFileComparator = ParityComparator(
        previous.basedir.resolve('gallery_golden_test.dart'),
      );
      addTearDown(() => goldenFileComparator = previous);

      await pumpGallery(tester, brightness: brightness, labels: _labels);

      await expectLater(
        goldenImage(find.byType(MaterialApp)),
        matchesGoldenFile('goldens/gallery_${brightness.name}.png'),
      );
    });
  }
}
