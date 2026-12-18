/// The layer rules of the project, over sources given as path to content, so
/// they can be checked on the tree and on made up violations alike.
library;

final _directive = RegExp(
  r'''^(?:import|export)\s+['"]([^'"]+)['"]''',
  multiLine: true,
);
final _feature = RegExp('^lib/src/features/([^/]+)/([^/]+)/');
final _publicWidget = RegExp(
  r'^(?:final |base )?class [A-Z]\w*(?:<[^>]*>)?\s+extends\s+'
  r'(?:Stateless|Stateful|Consumer|ConsumerStateful)Widget\b',
  multiLine: true,
);
// `Widget _buildRow(`: a piece of a screen that should be a widget.
final _builderHelper = RegExp(
  r'^\s*(?:static )?Widget\??\s+_?build[A-Z]\w*\(',
  multiLine: true,
);

// What a domain must not know: the UI, state management and storage.
const _outsideDomain = [
  'package:flutter/',
  'package:flutter_riverpod/',
  'package:riverpod',
  'package:material_ui',
  'package:app_ui',
  'package:drift',
  'package:shared_preferences',
];

/// Every rule broken by [sources], one line each.
List<String> architectureViolations(Map<String, String> sources) => [
  for (final MapEntry(key: path, value: source) in sources.entries)
    ..._check(path, source),
];

Iterable<String> _check(String path, String source) sync* {
  final imports = [
    for (final match in _directive.allMatches(source)) match[1]!,
  ];
  final place = _feature.firstMatch(path);
  final feature = place?[1];
  final layer = place?[2];

  for (final uri in imports) {
    // The path the import points to, for the project's own files.
    final target = uri.startsWith('package:momentum/')
        ? uri.replaceFirst('package:momentum/', 'lib/')
        : null;
    final to = target == null ? null : _feature.firstMatch(target);

    if (layer == 'domain') {
      final outside =
          _outsideDomain.any(uri.startsWith) ||
          (target != null &&
              !target.startsWith('lib/src/core/utils/') &&
              to?[2] != 'domain');
      if (outside) yield '$path: domain imports $uri';
    }
    if (layer == 'data' && to?[2] == 'presentation') {
      yield '$path: data imports $uri';
    }
    if (to != null &&
        feature != null &&
        to[1] != feature &&
        to[2] != 'domain') {
      yield '$path: feature reaches past the domain of another with $uri';
    }
    if (path.startsWith('packages/app_ui/') &&
        uri.startsWith('package:momentum/')) {
      yield '$path: the design system imports $uri';
    }
  }

  if (path.contains('/presentation/view_models/') &&
      source.contains('BuildContext')) {
    yield '$path: a view model takes a BuildContext';
  }
  if (path.contains('/presentation/widgets/') &&
      _publicWidget.allMatches(source).length > 1) {
    yield '$path: more than one public widget';
  }
  if (_builderHelper.hasMatch(source)) {
    yield '$path: a method builds widgets instead of a widget class';
  }
}
