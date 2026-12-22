# Contributing

<p align="center">
<strong>English</strong> · <a href="contributing.es.md">Español</a> · <a href="contributing.pt-BR.md">Português (BR)</a>
</p>

## Setup

The Flutter version is pinned in `.fvmrc` and every command runs through FVM.

```sh
fvm install
fvm flutter pub get
fvm dart run build_runner build
fvm flutter gen-l10n
fvm flutter run
```

Generated files are committed. Run the generators again after changing an annotated class or an ARB file.

The maintainer enables the Git hooks once:

```sh
git config core.hooksPath .githooks
```

## Before opening a pull request

```sh
./scripts/verify.sh        # what changed
./scripts/verify.sh --all  # everything
```

The gate fails when regeneration changes a file, then checks format, analysis, tests and coverage. `./scripts/verify.sh --app` and `--app-ui` check one package.

Screenshot tests carry the `golden` tag. Update one with `fvm flutter test <file> --update-goldens` and review the image before committing it. Goldens paint every text and icon as a block of its color, so they come out the same on macOS and Linux; the real glyphs are checked by the comparison with the reference images. The flows on a device are not part of the gate:

```sh
fvm flutter test integration_test/*_flow_test.dart -d <device>
```

## Web

`fvm flutter run -d chrome` runs the app in a browser, and `fvm flutter build web` builds it into `build/web/`. The browser rings no reminder, so the app offers none there.

## macOS

`fvm flutter run -d macos` runs the app on the Mac, and `fvm flutter build macos` builds it. It needs Xcode. As on the web, it offers no reminder.

## Screenshots and videos

`./scripts/media/devices.sh` creates and boots the Android and iOS targets of the media, and `./scripts/media/devices.sh down` shuts them off. It needs the Android command line tools and Xcode. `./scripts/media/screenshots.sh` then captures every screen on them into `docs/media/`. `./scripts/media/record.sh` records a tour of the app on the phone and the foldable: the GIF previews go there and the MP4 files to `build/media/`. It needs `ffmpeg`. `./scripts/media/capture_all.sh` runs both, and [the media index](media/README.md) lists the result.

## Changes

- Write the test in the folder of `test/` that mirrors the file, then the code.
- User facing text goes in the four ARB files of `lib/l10n/`.
- Documentation comes in English, Spanish and Portuguese, with the same sections.
- Commits follow Conventional Commits: a type, an optional scope, a lowercase imperative subject of at most 72 characters and body lines of at most 80.

## What CI checks

The workflow runs on pull requests and on pushes to `main`.

| Job | What it does |
| --- | --- |
| Vulnerabilities | scans both lockfiles against the OSV database |
| Documentation | relative links, sections in the three languages, named paths and media sizes |
| momentum | the gate for the app, with coverage to Codecov |
| packages/app_ui | the gate for the design system |
| Integration | the device flows on an Android emulator |
| Performance | frame timings, only when run by hand |
| Build APK | builds and keeps a release APK |

The `pre-push` hook runs the whole gate. On macOS, where reference images are installed, it also compares the screens with them.

Once CI passes on `main`, `pages.yaml` publishes the web build to GitHub Pages. The repository must have Pages set to deploy from GitHub Actions.

## Working with an AI agent

`CLAUDE.md` holds the rules an agent follows here. Agents don't run Git commands that write; the commits are the maintainer's.
