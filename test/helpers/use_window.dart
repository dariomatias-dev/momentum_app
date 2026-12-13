import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// A phone held upright.
const phoneWindow = Size(412, 915);

/// Renders the test in a window of [size].
void useWindow(WidgetTester tester, [Size size = phoneWindow]) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}
