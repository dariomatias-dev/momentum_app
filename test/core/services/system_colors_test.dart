import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/src/core/errors/error_providers.dart';
import 'package:momentum/src/core/services/system_colors/dynamic_system_colors.dart';
import 'package:momentum/src/core/services/system_colors/system_colors_providers.dart';

import '../../helpers/fake_error_reporter.dart';
import '../../helpers/fake_system_colors.dart';

const _color = Color(0xFF123456);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  void answer(Object? Function(String method) reply) {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          ..setMockMethodCallHandler(
            DynamicColorPlugin.channel,
            (call) async => reply(call.method),
          );
    addTearDown(
      () =>
          messenger.setMockMethodCallHandler(DynamicColorPlugin.channel, null),
    );
  }

  group('DynamicSystemColors', () {
    const colors = DynamicSystemColors();

    test('takes the primary color of the wallpaper palette', () async {
      answer(
        (method) => method == DynamicColorPlugin.methodName
            ? Int32List.fromList(List.filled(65, _color.toARGB32()))
            : null,
      );

      expect(await colors.accent(), _color);
    });

    test('falls back to the accent color', () async {
      answer(
        (method) => method == DynamicColorPlugin.accentColorMethodName
            ? _color.toARGB32()
            : null,
      );

      expect(await colors.accent(), _color);
    });
  });

  group('SystemAccent', () {
    late FakeErrorReporter reporter;

    Future<Color?> load(FakeSystemColors colors) async {
      reporter = FakeErrorReporter();
      final container = ProviderContainer(
        overrides: [
          systemColorsProvider.overrideWithValue(colors),
          errorReporterProvider.overrideWithValue(reporter),
        ],
      );
      addTearDown(container.dispose);
      await container.read(systemAccentProvider.notifier).load();
      final accent = container.read(systemAccentProvider);
      return accent;
    }

    test('keeps the accent of the platform', () async {
      expect(await load(FakeSystemColors(() async => _color)), _color);
    });

    test('gives up on a slow platform', () async {
      final never = Completer<Color?>();

      expect(await load(FakeSystemColors(() => never.future)), isNull);
      expect(reporter.reports, isEmpty);
    });

    test('reports a failing platform', () async {
      final colors = FakeSystemColors(() async => throw StateError('no'));

      expect(await load(colors), isNull);
      expect(reporter.reports.single.context, 'Reading the system accent');
    });

    test('the app reads the colors through the plugin', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(systemColorsProvider), isA<DynamicSystemColors>());
    });
  });
}
