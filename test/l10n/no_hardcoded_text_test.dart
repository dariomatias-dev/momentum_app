import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// A literal handed to what shows or reads out text.
final _literal = RegExp(
  r'''(?:\bText\(|\b(?:label|tooltip|semanticsLabel|hintText|labelText):)'''
  r'''\s*(?:const\s+)?r?(['"])((?:(?!\1).)*)\1''',
);
final _interpolation = RegExp(r'\$(?:\w+|\{[^}]*\})');
final _letter = RegExp(r'\p{L}', unicode: true);

// Without words of its own, as in '$done/$total', there's nothing to translate.
Iterable<String> _offences(String source) => _literal
    .allMatches(source)
    .where(
      (match) =>
          match.group(2)!.replaceAll(_interpolation, '').contains(_letter),
    )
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
        Text('$done/$total')
        Text('$percent%')
        report(context: 'Saving tasks')
      '''),
      isEmpty,
    );
  });
}
