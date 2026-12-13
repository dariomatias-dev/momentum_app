import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/shell/home_tab_provider.dart';

void main() {
  test('starts on the day and keeps the selected tab', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(container.read(homeTabProvider), HomeDestination.today);

    container.read(homeTabProvider.notifier).select(HomeDestination.habits);

    expect(container.read(homeTabProvider), HomeDestination.habits);
  });
}
