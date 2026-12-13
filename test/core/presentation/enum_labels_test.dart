import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/core/presentation/enum_labels.dart';
import 'package:momentum/src/features/achievements/domain/achievement.dart';
import 'package:momentum/src/features/settings/domain/entities/palette_style.dart';
import 'package:momentum/src/features/settings/domain/entities/seed_palette.dart';
import 'package:momentum/src/features/settings/domain/entities/theme_preference.dart';
import 'package:momentum/src/features/tasks/domain/entities/priority.dart';
import 'package:momentum/src/features/tasks/domain/entities/task_category.dart';

List<String> _all(AppLocalizations l10n) => [
  for (final value in Priority.values) value.label(l10n),
  for (final value in TaskCategory.values) value.label(l10n),
  for (final value in SeedPalette.values) value.label(l10n),
  for (final value in PaletteStyle.values) value.label(l10n),
  for (final value in ThemePreference.values) value.label(l10n),
];

void main() {
  test('names every value in Portuguese', () {
    expect(_all(lookupAppLocalizations(const Locale('pt'))), [
      'Baixa', 'Média', 'Alta', 'Urgente', //
      'Pessoal', 'Trabalho', 'Estudos', 'Saúde', 'Casa', 'Compras',
      'Azul', 'Índigo', 'Petróleo', 'Violeta', 'Rosa', 'Âmbar',
      'Fiel', 'Tonal', 'Vibrante', 'Expressiva',
      'Sistema', 'Claro', 'Escuro',
    ]);
  });

  for (final locale in AppLocalizations.supportedLocales) {
    test('names every value in $locale', () {
      final labels = _all(lookupAppLocalizations(locale));

      expect(labels, hasLength(23));
      expect(labels.where((label) => label.isEmpty), isEmpty);
    });
  }

  test('each milestone has its own name and description', () {
    final l10n = lookupAppLocalizations(const Locale('en'));

    expect({
      for (final item in Milestone.values) item.title(l10n),
    }, hasLength(Milestone.values.length));
    expect({
      for (final item in Milestone.values) item.description(l10n),
    }, hasLength(Milestone.values.length));
    expect(Milestone.tasks10.title(l10n), 'First steps');
  });
}
