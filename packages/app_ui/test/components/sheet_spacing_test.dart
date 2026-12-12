import 'package:app_ui/app_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<double> gap(
    WidgetTester tester, {
    double keyboard = 0,
    double? gap,
  }) async {
    late double result;
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(
          viewPadding: const EdgeInsets.only(bottom: 34),
          viewInsets: EdgeInsets.only(bottom: keyboard),
        ),
        child: Builder(
          builder: (context) {
            result = gap == null
                ? sheetBottomGap(context)
                : sheetBottomGap(context, gap);
            return const SizedBox();
          },
        ),
      ),
    );
    return result;
  }

  testWidgets('adds the system navigation area', (tester) async {
    expect(await gap(tester), AppSpacing.lgXl + 34);
    expect(await gap(tester, gap: 8), 42);
  });

  testWidgets('keeps only the gap while the keyboard is open', (tester) async {
    expect(await gap(tester, keyboard: 300), AppSpacing.lgXl);
  });
}
