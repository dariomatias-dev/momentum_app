# Momentum

<p align="center">
<strong>English</strong> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (BR)</a>
</p>

[![CI](https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml/badge.svg)](https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml)
[![codecov](https://codecov.io/gh/dariomatias-dev/momentum_app/graph/badge.svg)](https://codecov.io/gh/dariomatias-dev/momentum_app)
![Flutter 3.50.1](https://img.shields.io/badge/Flutter-3.50.1-02569B?logo=flutter)
![Dart 3.14](https://img.shields.io/badge/Dart-%5E3.14-0175C2?logo=dart)
![Material 3 Expressive](https://img.shields.io/badge/Material%203-Expressive-0B57D0)
[![MIT License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Tasks, habits and your weekly rhythm in one offline app, built to show what Material 3 Expressive can do in Flutter: shape morphing, spring motion, dynamic color and layouts that adapt from a phone to a desktop.

**[Try it in the browser](https://dariomatias-dev.github.io/momentum_app/)**

## Contents

- [Preview](#preview)
- [Features](#features)
- [Platforms](#platforms)
- [Stack](#stack)
- [Architecture](#architecture)
- [Getting started](#getting-started)
- [Tests](#tests)
- [Documentation](#documentation)
- [License](#license)
- [Author](#author)

## Preview

<p align="center">
<img src="docs/media/android-phone/tour.gif" width="300" alt="A tour of the app on a phone">
<img src="docs/media/android-foldable/fold.gif" width="330" alt="The app unfolding and folding on a foldable">
</p>

### Android phone

<p align="center">
<img src="docs/media/android-phone/today_light.png" width="200" alt="Today">
<img src="docs/media/android-phone/habit_detail_light.png" width="200" alt="Habit detail">
<img src="docs/media/android-phone/stats_dark.png" width="200" alt="Statistics">
<img src="docs/media/android-phone/settings_dark.png" width="200" alt="Settings">
</p>

### iPhone

<p align="center">
<img src="docs/media/ios-phone/today_dark.png" width="200" alt="Today">
<img src="docs/media/ios-phone/tasks_light.png" width="200" alt="Tasks">
<img src="docs/media/ios-phone/habits_light.png" width="200" alt="Habits">
<img src="docs/media/ios-phone/stats_light.png" width="200" alt="Statistics">
</p>

### Tablets

<p align="center">
<img src="docs/media/android-tablet/today_light.png" width="280" alt="Today">
<img src="docs/media/android-tablet/habit_detail_light.png" width="280" alt="Habit detail">
<img src="docs/media/android-tablet/stats_light.png" width="280" alt="Statistics">
</p>

<p align="center">
<img src="docs/media/ios-tablet/today_light.png" width="280" alt="Today">
<img src="docs/media/ios-tablet/habit_detail_light.png" width="280" alt="Habit detail">
<img src="docs/media/ios-tablet/stats_light.png" width="280" alt="Statistics">
</p>

### Foldable

<p align="center">
<img src="docs/media/android-foldable/today_light_closed.png" width="200" alt="Foldable closed">
<img src="docs/media/android-foldable/today_light_open.png" width="420" alt="Foldable open">
</p>

## Features

- **Today:** progress of the day, habits, tasks due and a weekly review.
- **Tasks:** priorities, categories, checklists, repetition, search and filters.
- **Habits:** weekly schedules, counters, streaks, days off and a history calendar.
- **Statistics:** a weekly score, charts, habit consistency and achievements.
- **Personalization:** light and dark themes, accent colors, palette styles, system colors and reduced motion.
- **Your data:** stored on the device, with export and import as a JSON file.
- **Languages:** English, Spanish, Portuguese and Chinese.

## Platforms

| Platform | Reminders | Data |
| --- | --- | --- |
| Android | Yes | SQLite |
| iOS | Yes | SQLite |
| Web | No | Browser storage |
| macOS | No | SQLite |

## Stack

| Area | Choice |
| --- | --- |
| Interface | `material_ui`, design system in `packages/app_ui` |
| State | Riverpod 3 |
| Navigation | go_router |
| Persistence | drift, shared_preferences |
| Models | freezed |
| Tooling | FVM, build_runner, very_good_analysis |

## Architecture

Each feature is a vertical slice whose domain is plain Dart, and a feature only sees the domain of another. The rules are enforced by a test. Details in [Architecture](docs/architecture.md).

```
lib/src/
├── core/       what no single feature owns
└── features/   one folder per feature
    └── <feature>/{data, domain, presentation}

packages/app_ui/   tokens, theme and components
```

## Getting started

The Flutter version is pinned in `.fvmrc`, and every command runs through [FVM](https://fvm.app).

```sh
fvm install
fvm flutter pub get
fvm flutter run               # Android, iOS
fvm flutter run -d chrome     # web
fvm flutter run -d macos      # macOS
```

## Tests

847 unit, widget and golden tests: 573 in the app and 274 in the design system, besides the flows on a device. The quality gate fails below these coverage minimums:

| Scope | Minimum |
| --- | --- |
| App | 90% |
| `app_ui` | 95% |
| Feature domains | 100% |

```sh
./scripts/verify.sh --all
```

## Documentation

- [Architecture](docs/architecture.md)
- [Design system](docs/design-system.md)
- [Performance](docs/performance.md)
- [Contributing](docs/contributing.md)
- [Security](docs/security.md)
- [Dependencies](docs/dependencies.md)
- [Component catalog](packages/app_ui/README.md)

## License

Distributed under the **MIT License**. See [LICENSE](LICENSE).

## Author

[dariomatias-dev](https://github.com/dariomatias-dev)
