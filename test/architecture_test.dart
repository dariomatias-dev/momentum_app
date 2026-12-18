import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'helpers/architecture_rules.dart';

Map<String, String> _sources(List<String> roots) => {
  for (final root in roots)
    for (final file in Directory(
      root,
    ).listSync(recursive: true).whereType<File>())
      if (file.path.endsWith('.dart') && !file.path.endsWith('.g.dart'))
        file.path: file.readAsStringSync(),
};

void main() {
  test('the code keeps to its layers', () {
    final sources = _sources(['lib/src', 'packages/app_ui/lib']);

    expect(sources.length, greaterThan(100));
    expect(architectureViolations(sources), isEmpty);
  });

  // Each rule must catch what it is there for.
  group('a broken rule is caught', () {
    const tasks = 'lib/src/features/tasks';
    const habits = 'package:momentum/src/features/habits';

    for (final (name, path, source) in [
      (
        'UI in a domain',
        '$tasks/domain/a.dart',
        "import 'package:material_ui/material_ui.dart';",
      ),
      (
        'core in a domain',
        '$tasks/domain/a.dart',
        "import 'package:momentum/src/core/database/app_database.dart';",
      ),
      (
        'presentation in data',
        '$tasks/data/a.dart',
        "import 'package:momentum/src/features/tasks/presentation/b.dart';",
      ),
      (
        'the data of another feature',
        '$tasks/presentation/a.dart',
        "import '$habits/data/b.dart';",
      ),
      (
        'the app in the design system',
        'packages/app_ui/lib/src/a.dart',
        "import 'package:momentum/src/app.dart';",
      ),
      (
        'a context in a view model',
        '$tasks/presentation/view_models/a.dart',
        'void open(BuildContext context) {}',
      ),
      (
        'two widgets in a file',
        '$tasks/presentation/widgets/a.dart',
        'class A extends StatelessWidget {}\n'
            'class B extends ConsumerWidget {}',
      ),
      (
        'a method that builds widgets',
        '$tasks/presentation/screens/a.dart',
        '  Widget _buildRow() => const SizedBox();',
      ),
    ]) {
      test(name, () {
        expect(architectureViolations({path: source}), hasLength(1));
      });
    }

    test('but the domain of another feature is fine', () {
      expect(
        architectureViolations({
          '$tasks/domain/a.dart': "import '$habits/domain/b.dart';",
        }),
        isEmpty,
      );
    });
  });
}
