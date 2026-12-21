import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';

void main() {
  test('a change of momentum is told in points', () {
    String change(String language, int delta) =>
        lookupAppLocalizations(Locale(language)).momentum(delta);

    expect(
      [
        for (final delta in [10, 1, -6, 0]) change('pt', delta),
      ],
      [
        'Subiu 10 pontos desde a semana passada',
        'Subiu 1 ponto desde a semana passada',
        'Caiu 6 pontos desde a semana passada',
        'Igual à semana passada',
      ],
    );
    expect(change('en', -1), 'Down 1 point from last week');
  });
}
