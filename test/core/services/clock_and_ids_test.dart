import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/services/clock/clock_provider.dart';
import 'package:momentum/src/core/services/id_generator/id_generator_providers.dart';

import '../../helpers/fixed_clock.dart';
import '../../helpers/sequential_id_generator.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
    addTearDown(container.dispose);
  });

  test('the app clock reads the current time', () {
    final before = DateTime.now();

    final now = container.read(clockProvider)();

    expect(now.isBefore(before), isFalse);
    expect(now.isAfter(DateTime.now()), isFalse);
  });

  test('the app ids are random UUIDs', () {
    final ids = container.read(idGeneratorProvider);

    final first = ids.newId();

    expect(first, matches(RegExp(r'^[0-9a-f-]{14}4[0-9a-f-]{21}$')));
    expect(ids.newId(), isNot(first));
  });

  test('the test clock and ids are predictable', () {
    final ids = SequentialIdGenerator();

    expect(fixedClock()(), testNow);
    expect(fixedClock(DateTime(2027))(), DateTime(2027));
    expect([ids.newId(), ids.newId()], ['id-1', 'id-2']);
  });
}
