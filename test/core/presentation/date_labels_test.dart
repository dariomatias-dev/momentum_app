import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:momentum/l10n/app_localizations.dart';
import 'package:momentum/src/app.dart';
import 'package:momentum/src/core/presentation/date_labels.dart';
import 'package:momentum/src/core/presentation/l10n_extensions.dart';
import 'package:momentum/src/core/shell/home_shell.dart';
import 'package:momentum/src/features/tasks/domain/entities/recurrence.dart';

final _now = DateTime(2026, 12, 8, 10); // A Tuesday.
DateTime _day(int away) => DateTime(2026, 12, 8 + away);

void main() {
  setUpAll(initializeDateFormatting);

  AppLocalizations of(String language) =>
      lookupAppLocalizations(Locale(language));

  List<String> relative(String language) => [
    for (final away in [0, 1, -1, 2, -3, 12, -20])
      of(language).relativeDay(_day(away), now: _now),
  ];

  test('days around today are told by name', () {
    expect(relative('pt'), [
      'Hoje',
      'Amanhã',
      'Ontem',
      'Quinta-feira',
      'Há 3 dias',
      '20 dez.',
      '18 nov.',
    ]);
    expect(relative('en').sublist(3), [
      'Thursday',
      '3 days ago',
      'Dec 20',
      'Nov 18',
    ]);
  });

  test('writes dates and weekdays', () {
    final pt = of('pt');

    expect(pt.heroDate(_now), 'Terça-feira, 8 de dezembro');
    expect(pt.dayMonth(_now), '8 de dez');
    expect(of('en').dayMonth(_now), 'Dec 8');
    expect(
      [for (var day = 1; day <= 7; day++) pt.weekdayShort(day)],
      [
        'seg', 'ter', 'qua', 'qui', 'sex', 'sáb', 'dom', //
      ],
    );
    expect(
      [for (var day = 1; day <= 7; day++) pt.weekdayLong(day)],
      [
        'segunda', 'terça', 'quarta', 'quinta', 'sexta', 'sábado', 'domingo', //
      ],
    );
    expect(clockLabel(8 * 60 + 5), '08:05');
  });

  test('greets by the hour', () {
    expect(
      [
        for (final hour in [4, 5, 12, 18])
          of('pt').greeting(DateTime(2026, 12, 8, hour)),
      ],
      ['Boa madrugada', 'Bom dia', 'Boa tarde', 'Boa noite'],
    );
  });

  test('tells how a task repeats', () {
    final pt = of('pt');
    String label(Recurrence recurrence) => pt.recurrence(recurrence);

    expect(label(const Recurrence.daily()), 'Todo dia');
    expect(label(const Recurrence.weekly({1, 2, 3, 4, 5, 6, 7})), 'Todo dia');
    expect(label(const Recurrence.weekly({5, 1, 2, 4, 3})), 'Dias úteis');
    expect(label(const Recurrence.weekly({3, 1})), 'Toda seg, qua');
    expect(label(const Recurrence.monthly(15)), 'Todo dia 15');
  });

  test('the days of a habit are named, or listed when they have none', () {
    final l10n = lookupAppLocalizations(const Locale('en'));

    expect(l10n.habitSchedule({1, 2, 3, 4, 5, 6, 7}), 'Every day');
    expect(l10n.habitSchedule({1, 2, 3, 4, 5}), 'Weekdays');
    expect(l10n.habitSchedule({7, 6}), 'Weekends');
    expect(l10n.habitSchedule({3, 1}), 'Mon · Wed');
    expect(l10n.habitSchedule({1, 2, 3, 4, 6}), 'Mon · Tue · Wed · Thu · Sat');
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('the app loads the date words of $locale', (tester) async {
      tester.platformDispatcher.localesTestValue = [locale];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const ProviderScope(child: MomentumApp()));
      final l10n = tester.element(find.byType(HomeShell)).l10n;

      expect(l10n.heroDate(_now), isNotEmpty);
      expect(l10n.relativeDay(_day(20), now: _now), isNotEmpty);
    });
  }
}
