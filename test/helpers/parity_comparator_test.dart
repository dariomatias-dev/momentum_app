import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'parity_comparator.dart';

/// Side of the square test images: 100 × 100 = 10,000 pixels, so each
/// differing pixel is 0.01%.
const _side = 100;

/// Encodes a white square with [changed] pixels painted black.
Future<Uint8List> _png({int changed = 0}) async {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder)
    ..drawRect(
      const ui.Rect.fromLTWH(0, 0, _side + 0.0, _side + 0.0),
      ui.Paint()..color = const ui.Color(0xFFFFFFFF),
    );
  final black = ui.Paint()..color = const ui.Color(0xFF000000);
  for (var i = 0; i < changed; i++) {
    final x = (i % _side).toDouble();
    final y = (i ~/ _side).toDouble();
    canvas.drawRect(ui.Rect.fromLTWH(x, y, 1, 1), black);
  }
  final image = await recorder.endRecording().toImage(_side, _side);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}

void main() {
  late Directory dir;
  late ParityComparator comparator;
  final golden = Uri.parse('golden.png');

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('parity_comparator_test');
    File('${dir.path}/golden.png').writeAsBytesSync(await _png());
    comparator = ParityComparator(
      Uri.file('${dir.path}/fake_test.dart'),
      failuresBase: Uri.directory('${dir.path}/out'),
    );
  });

  tearDown(() => dir.deleteSync(recursive: true));

  testWidgets('accepts an identical image', (tester) async {
    final passed = await tester.runAsync(
      () async => await comparator.compare(await _png(), golden),
    );

    expect(passed, isTrue);
  });

  testWidgets('accepts 0.4% of differing pixels', (tester) async {
    final passed = await tester.runAsync(
      () async => await comparator.compare(await _png(changed: 40), golden),
    );

    expect(passed, isTrue);
  });

  testWidgets('rejects 0.6% and writes the diff', (tester) async {
    final error = await tester.runAsync(() async {
      try {
        await comparator.compare(await _png(changed: 60), golden);
        return null;
        // The comparator reports a failed golden by throwing a FlutterError.
        // ignore: avoid_catching_errors
      } on FlutterError catch (error) {
        return error;
      }
    });

    expect(error, isNotNull);
    expect(error!.message, contains('0.60%'));
    final failures = Directory('${dir.path}/out/failures');
    expect(failures.existsSync(), isTrue);
    expect(failures.listSync(), isNotEmpty);
  });

  test('defaults to a 0.5% tolerance', () {
    expect(ParityComparator.defaultTolerance, 0.005);
    expect(ParityComparator(Uri.file('/x_test.dart')).tolerance, 0.005);
  });
}
