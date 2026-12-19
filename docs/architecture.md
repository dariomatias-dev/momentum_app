# Architecture

<p align="center">
<strong>English</strong> · <a href="architecture.es.md">Español</a> · <a href="architecture.pt-BR.md">Português (BR)</a>
</p>

This document goes one level deeper than an overview. It is for anyone changing code in this repository: where a file belongs, why a layer exists and how the pieces talk to each other.

## Layout

```
lib/
├── main.dart              entry point
├── l10n/                  ARB files and generated localizations
└── src/
    ├── app.dart           the MaterialApp: theme, locale, router
    ├── core/              what no single feature owns
    │   ├── app_data.dart  data and intents shared between features
    │   ├── bootstrap.dart what happens before the first frame
    │   ├── database/      drift database, tables, DAOs, sample data
    │   ├── errors/        error capture and the startup failure screen
    │   ├── navigation/    routes and navigators
    │   ├── notifications/ local notifications
    │   ├── permissions/   notification permission
    │   ├── presentation/  icons, colors and labels of domain values
    │   ├── services/      clock, ids, files, app version, system colors
    │   ├── shell/         the home with its tabs, bar and rail
    │   ├── storage/       key and value preferences
    │   ├── utils/         date keys, weekdays, write queue
    │   └── widgets/       widgets shared by features that read app state
    └── features/
        ├── achievements/  milestones and their celebration
        ├── backup/        export, import and erasing
        ├── habits/        list, editor and detail
        ├── reminders/     which notifications to schedule
        ├── settings/      theme, motion, notifications and data
        ├── splash/        the opening animation
        ├── stats/         insights and charts
        ├── tasks/         list and editor
        └── today/         the day at a glance
packages/app_ui/           the design system
```

## Layering

Each feature splits into up to three layers, and has only the ones it needs.

- `domain` is pure Dart: entities, rules and repository interfaces. It imports no Flutter, no state management and no storage.
- `data` implements the interfaces of `domain` and provides them.
- `presentation` holds view models, screens and widgets.

A feature imports only the `domain` of another feature. Whatever else crosses features goes through `lib/src/core/app_data.dart`, or is handed to a screen by the shell as a builder. `test/architecture_test.dart` fails on a broken rule.

## Widget organization

A screen lives in `presentation/screens/`, composes widgets and owns their callbacks. A component used by one screen lives in `presentation/widgets/<screen_name>/`, one public widget per file, with no methods that build widgets.

A widget with no knowledge of the app belongs in `packages/app_ui`. One that reads app state and serves several features belongs in `lib/src/core/widgets/`.

## State management

State is held with Riverpod, with providers generated from annotations. Entities and view states are immutable, built with freezed.

A view model changes its state at once and writes behind it. Writes run one at a time through `lib/src/core/utils/write_queue.dart`, so they reach the disk in the order they were asked for, and a failure is reported without stopping the next ones.

The current time always comes from the clock provider, never from `DateTime.now()`, so tests can stop it.

## Navigation

Routes are typed and generated with go_router, in `lib/src/core/navigation/app_router.dart`: the home, the settings and the detail of a habit. An unknown address goes home. Code outside the router navigates through the classes in `lib/src/core/navigation/navigators/`.

The four tabs of the home are not routes. They are pages of one screen, with a bar on narrow windows and a rail on wide ones.

## Persistence

Tasks and habits live in a SQLite database through drift. Its tables are in `lib/src/core/database/tables/`: tasks, their subtasks, habits, and the days a habit was completed, partly done or skipped. Foreign keys are turned on for every connection.

The schema is at version 1 and is exported to `drift_schemas/`. A change to it needs a new version, a migration and a test of that migration.

Settings are kept in the key and value preferences of the platform, behind `lib/src/core/storage/key_value_storage.dart`.

A backup is a versioned JSON file with the tasks and habits. It is read and checked whole before anything is replaced.

## Error handling

`lib/src/core/errors/error_handlers.dart` sends to one reporter the failures of the framework, of the platform and of detached futures. If the app cannot start, `lib/src/core/errors/app_failure_screen.dart` says so and offers to try again.

## Design system (`packages/app_ui`)

The package owns the theme, the tokens of spacing, radius, size and duration, the motion springs, the shapes and the components. It knows nothing about the app.

Motion follows the reduced motion setting and the one of the system, and haptics can be turned off.

## Testing

`./scripts/verify.sh` is the quality gate: it regenerates code, then runs format, analysis, tests and the coverage minimums, which are 90% for the app, 95% for `app_ui` and 100% for every `domain`.

- `test/` mirrors `lib/`, with unit and widget tests and fakes in `test/helpers/`.
- `test/golden/` keeps screenshots of the screens and components.
- `test/accessibility/` checks tap targets, labels, contrast and large text.
- `integration_test/` drives the real app on a device, over a database in memory.
