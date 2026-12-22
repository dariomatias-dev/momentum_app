<br>
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Material%203-757575?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white" alt="iOS">
  <img src="https://img.shields.io/badge/Web-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Web">
  <img src="https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=macos&logoColor=white" alt="macOS">
</div>
<br>
<div align="center">
  <a href="https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml"><img src="https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml/badge.svg" alt="CI"></a>
  <a href="https://codecov.io/gh/dariomatias-dev/momentum_app"><img src="https://codecov.io/gh/dariomatias-dev/momentum_app/branch/main/graph/badge.svg" alt="Coverage"></a>
  <img src="https://img.shields.io/badge/lints-very__good__analysis-blueviolet?style=flat" alt="very_good_analysis">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green.svg" alt="MIT License"></a>
</div>
<br>

<p align="center">
  <strong>English</strong> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (BR)</a>
</p>

<h1 align="center">Momentum</h1>

<p align="center">
  A Material 3 Expressive app for tasks, habits and the rhythm of your week, fully offline, on phones, tablets, foldables, the web and macOS.
  <br>
  <a href="#about-the-project"><strong>Explore the docs »</strong></a>
  <br>
  <br>
  <a href="https://dariomatias-dev.github.io/momentum_app/">View Demo</a>
  ·
  <a href="https://github.com/dariomatias-dev/momentum_app/issues">Report Bug</a>
  ·
  <a href="https://github.com/dariomatias-dev/momentum_app/issues">Request Feature</a>
</p>

## Table of Contents

- [About the Project](#about-the-project)
- [Preview](#preview)
- [Features](#features)
- [Platforms](#platforms)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Scripts](#scripts)
- [Testing](#testing)
- [Deployment](#deployment)
- [Documentation](#documentation)
- [Contributing](#contributing)
- [Security](#security)
- [License](#license)
- [Author](#author)

## About the Project

**Momentum** puts the day's tasks, the habits to keep and a weekly score on one screen. Everything is stored on the device: there is no account, no server and no tracking.

It is also a showcase of Material 3 Expressive in Flutter. Shapes morph as things are completed, motion runs on springs, the colors can follow the wallpaper, and the layout moves from a bottom bar on a phone to a rail and two panes on tablets, open foldables and desktops. The web version runs in the browser at [dariomatias-dev.github.io/momentum_app](https://dariomatias-dev.github.io/momentum_app/).

## Preview

### Recordings

<table align="center">
  <tr>
    <th align="center">Tour on a phone</th>
    <th align="center">Opening and closing a foldable</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-phone/tour.gif" width="220" alt="Tour on a phone"></td>
    <td align="center"><img src="docs/media/android-foldable/fold.gif" width="476" alt="Opening and closing a foldable"></td>
  </tr>
</table>

### Phones

<table align="center">
  <tr>
    <th align="center"></th>
    <th align="center">Today</th>
    <th align="center">Tasks</th>
    <th align="center">Habits</th>
    <th align="center">Statistics</th>
  </tr>
  <tr>
    <td align="center"><b>Android, light</b></td>
    <td align="center"><img src="docs/media/android-phone/today_light.png" width="160" alt="Today"></td>
    <td align="center"><img src="docs/media/android-phone/tasks_light.png" width="160" alt="Tasks"></td>
    <td align="center"><img src="docs/media/android-phone/habits_light.png" width="160" alt="Habits"></td>
    <td align="center"><img src="docs/media/android-phone/stats_light.png" width="160" alt="Statistics"></td>
  </tr>
  <tr>
    <td align="center"><b>iPhone, dark</b></td>
    <td align="center"><img src="docs/media/ios-phone/today_dark.png" width="160" alt="Today"></td>
    <td align="center"><img src="docs/media/ios-phone/tasks_dark.png" width="160" alt="Tasks"></td>
    <td align="center"><img src="docs/media/ios-phone/habits_dark.png" width="160" alt="Habits"></td>
    <td align="center"><img src="docs/media/ios-phone/stats_dark.png" width="160" alt="Statistics"></td>
  </tr>
</table>

### Tablets

<table align="center">
  <tr>
    <th align="center">Android tablet · Today</th>
    <th align="center">Android tablet · Statistics</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-tablet/today_light.png" width="380" alt="Today"></td>
    <td align="center"><img src="docs/media/android-tablet/stats_light.png" width="380" alt="Statistics"></td>
  </tr>
</table>

<table align="center">
  <tr>
    <th align="center">iPad · Today</th>
    <th align="center">iPad · Habit detail</th>
    <th align="center">iPad · Statistics</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/ios-tablet/today_light.png" width="240" alt="Today"></td>
    <td align="center"><img src="docs/media/ios-tablet/habit_detail_light.png" width="240" alt="Habit detail"></td>
    <td align="center"><img src="docs/media/ios-tablet/stats_light.png" width="240" alt="Statistics"></td>
  </tr>
</table>

### Foldable

<table align="center">
  <tr>
    <th align="center">Closed · Today</th>
    <th align="center">Open · Today</th>
    <th align="center">Open · Habit detail</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-foldable/today_light_closed.png" width="150" alt="Closed"></td>
    <td align="center"><img src="docs/media/android-foldable/today_light_open.png" width="320" alt="Open"></td>
    <td align="center"><img src="docs/media/android-foldable/habit_detail_light_open.png" width="320" alt="Open"></td>
  </tr>
</table>

Every capture, by device and theme, is listed in [docs/media](docs/media/README.md).

## Features

- **Today**: the progress of the day, the habits due, the tasks in the order you choose, an evening offer to move what is left to tomorrow and a weekly recap.
- **Tasks**: priorities, categories, checklists, due dates and times, repetition, reminders, search and filters, with swipe to complete or delete and undo.
- **Habits**: chosen weekdays, daily counters, streaks, days off and a history calendar to fix any day.
- **Statistics**: a weekly momentum score, tasks per day, an activity heatmap, habit consistency and achievements with a celebration when one is reached.
- **Personalization**: light, dark or system theme, accent colors, palette styles, the colors of the system and reduced motion.
- **Adaptive layout**: a bottom bar on phones, a rail from 600 px and two panes from 840 px, keeping each screen's state when the window changes size.
- **Your data**: stored on the device, with export and import as a JSON file and example data to try the app.
- **Languages**: English, Spanish, Portuguese and Chinese.
- **Accessibility**: screen reader labels, large text without clipping and shapes that never rely on color alone.

## Platforms

| Platform | Reminders | Data |
| --- | --- | --- |
| Android | Yes | SQLite |
| iOS | Yes | SQLite |
| Web | No | Browser storage |
| macOS | No | SQLite |

## Tech Stack

- **Framework**: [Flutter](https://flutter.dev/) and [Dart](https://dart.dev/), pinned with [FVM](https://fvm.app/)
- **Interface**: [material_ui](https://pub.dev/packages/material_ui) and a design system of its own in `packages/app_ui`
- **State and dependency injection**: [Riverpod](https://riverpod.dev/) 3 with code generation
- **Routing**: [go_router](https://pub.dev/packages/go_router) with typed routes
- **Persistence**: [drift](https://pub.dev/packages/drift) over SQLite and [shared_preferences](https://pub.dev/packages/shared_preferences)
- **Models**: [freezed](https://pub.dev/packages/freezed)
- **Reminders**: [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) and [permission_handler](https://pub.dev/packages/permission_handler)
- **Quality**: [mocktail](https://pub.dev/packages/mocktail), golden tests and [very_good_analysis](https://pub.dev/packages/very_good_analysis)

## Architecture

The app is organized by feature (`lib/src/features/`: `today`, `tasks`, `habits`, `stats`, `achievements`, `reminders`, `backup`, `settings` and `splash`), each split into `data`, `domain` and `presentation`. A domain is plain Dart, and a feature only reaches into the domain of another; a test fails the build when either rule is broken.

```
lib/src/
├── core/       what no single feature owns
└── features/   one folder per feature
    └── <feature>/{data, domain, presentation}

packages/app_ui/   tokens, theme and components
```

Cross-cutting code lives in `lib/src/core`, and the design system in `packages/app_ui`, a separate package that never imports the app. The layering rules and the decisions behind them are in [docs/architecture.md](docs/architecture.md).

## Getting Started

Requirements: [FVM](https://fvm.app/), which pins the Flutter SDK version the project uses, and Git. Every command below uses `fvm flutter` rather than a bare `flutter`.

```sh
git clone https://github.com/dariomatias-dev/momentum_app.git
cd momentum_app
fvm install
fvm flutter pub get
```

Then run the app on a device, an emulator, the browser or the Mac:

```sh
fvm flutter run               # Android, iOS
fvm flutter run -d chrome     # web
fvm flutter run -d macos      # macOS
```

## Scripts

Helper scripts live under `scripts/`, in the order of use: quality first, then the media of the documentation.

| Command | Description |
| --- | --- |
| `scripts/verify.sh [--all \| --app \| --app-ui] [--skip-tests]` | Runs what CI runs: regenerates code and localizations (failing if the committed output was stale), then format, analyze, tests and coverage, for the packages with changes. `--all` checks everything. |
| `scripts/check_l10n.sh [arb-dir]` | Fails when the ARB files disagree on their keys or a template key has no description. |
| `scripts/check_coverage.sh <lcov-file> <minimum>` | Fails when line coverage is below the minimum, excluding generated sources. |
| `scripts/check_docs.sh` | Fails when a document lacks a section in one of its languages, names a path that does not exist, or carries media above its size limit. |
| `scripts/media/capture_all.sh` | Boots each device, captures every screenshot and video of the documentation, and shuts the devices down. |
| `scripts/media/screenshots.sh [target...]` | Captures every screen on the chosen targets into `docs/media/<target>/`. |
| `scripts/media/record.sh [target...]` | Records the tour of the app on the chosen targets and makes the GIF previews. |

## Testing

848 unit, widget and golden tests: 574 in the app and 274 in `packages/app_ui`. They live under `test/`, mirroring `lib/src/`, and use `ProviderContainer` overrides, fakes and a fixed clock, so every run and every golden is the same. Six flows in `integration_test/` drive the real app on a device, from the first use to backups and reminders.

```sh
fvm flutter test                                                # the app
(cd packages/app_ui && fvm flutter test)                        # the design system
fvm flutter test integration_test/*_flow_test.dart -d <device>  # the flows, on a device
./scripts/verify.sh --all                                       # the same gate CI runs
```

The gate fails on stale generated code or localizations, formatting, analyzer warnings, failing tests and coverage below these minimums:

| Scope | Minimum |
| --- | --- |
| App | 90% |
| `packages/app_ui` | 95% |
| Feature domains | 100% |

## Deployment

Every pull request and every push to `main` runs the CI pipeline: the dependency vulnerability scan, the documentation check, the quality gate for the app and for `packages/app_ui`, the flows on an Android emulator and a release APK build. Once CI passes on `main`, the web version is built and published to GitHub Pages. The details are in [docs/contributing.md](docs/contributing.md).

## Documentation

| Document | What it covers |
| --- | --- |
| [Architecture](docs/architecture.md) | Layout, layering rules and the decision behind each subsystem |
| [Design system](docs/design-system.md) | Tokens, shapes, motion, theming and the layout of large windows |
| [Component catalog](packages/app_ui/README.md) | What `packages/app_ui` holds, and the boundary that keeps it app-agnostic |
| [Performance](docs/performance.md) | How the app keeps frames on time, and how it is measured |
| [Dependencies](docs/dependencies.md) | Why the less obvious dependencies are there, and how to update them |
| [Contributing](docs/contributing.md) | Setup, the local gate, what CI checks and the commit convention |
| [Security policy](docs/security.md) | How to report a vulnerability privately, and what is in scope |

## Contributing

Contributions are welcome. Before opening a pull request, run the local gate, which runs the same checks as CI:

```sh
./scripts/verify.sh
```

See [docs/contributing.md](docs/contributing.md) for the setup, the commit convention and the branching rules.

## Security

Found a vulnerability? Do not open a public issue: follow the [security policy](docs/security.md).

## License

Distributed under the **MIT License**. See the [LICENSE](LICENSE) file for more information.

## Author

Developed by **Dário Matias Sales**:

- **Portfolio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **Email**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
