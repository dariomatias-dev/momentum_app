import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// A literal handed to what shows or reads out text. An interpolation alone,
// such as '$count', carries no words and is allowed.
final _literal = RegExp(
  r'''(\bText\(|\b(?:label|tooltip|semanticsLabel|hintText|labelText):)'''
  r'''\s*(?:const\s+)?r?(['"])(?!\$(?:\w+|\{[^}]*\})\2)''',
);

Iterable<String> _offences(String source) => _literal
    .allMatches(source)
    .map(
      (match) => 'line ${source.substring(0, match.start).split('\n').length}',
    );

void main() {
  test('every visible text comes from the translations', () {
    final files = Directory('lib/src')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    final found = [
      for (final file in files)
        for (final offence in _offences(file.readAsStringSync()))
          '${file.path}: $offence',
    ];

    expect(files, isNotEmpty);
    expect(found, isEmpty);
  });

  test('the guard catches fixed text and lets the rest pass', () {
    expect(
      _offences(r'''
        Text('Save')
        Text(
          "Save",
        )
        IconButton(tooltip: 'Close')
        Chip(label: const 'x')
        Text('$count tasks')
      '''),
      hasLength(5),
    );
    expect(
      _offences(r'''
        Text(l10n.commonSave)
        Text('$count')
        Text('${task.title}')
        report(context: 'Saving tasks')
      '''),
      isEmpty,
    );
  });
}
