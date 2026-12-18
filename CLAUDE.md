# CLAUDE.md

Working agreement for this repo. It applies to **every** change: a core service,
a feature slice, a component in `packages/app_ui`, a string, a script, a
workflow, a document. There is no "too small to follow the process" change.

## Commands

Every command runs through FVM, which pins the SDK CI uses (`.fvmrc`: 3.50.1).
Never call bare `flutter` or `dart`, not even inside scripts or docs.

```sh
fvm install
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter gen-l10n
fvm flutter run
./scripts/verify.sh               # the quality gate, what CI runs
./scripts/verify.sh --skip-tests  # mid-change check, never the final one
```

`./scripts/verify.sh` regenerates code and localizations and fails when that
changed anything, then runs format, analyze, tests and the coverage minimums,
scoped to the packages with pending changes. `--all` checks everything;
`--app` and `--app-ui` check one package, as the CI jobs do.

`.githooks/pre-push` runs `verify.sh --all`, plus on macOS the comparison with
any installed reference images (`--tags parity`), and `.githooks/commit-msg`
enforces the commit format. Enable them once with
`git config core.hooksPath .githooks`. Agents never run `git init`,
`git config`, `git add` or `git commit`.

## The loop, every change

1. **Read before writing.** Find the nearest existing example of what you are
   about to add and match it.
2. **Test first**, in the mirrored path under `test/` (or
   `packages/app_ui/test/`).
3. **Change the code**, following the routing table below. The `ship-change`
   skill lists the files each kind of change requires.
4. **Update what the change invalidates.** See [Ripple effects](#ripple-effects).
5. **Regenerate** (build_runner, gen-l10n) and keep the output in the tree.
6. **Run `./scripts/verify.sh`** until green. A Stop hook blocks the turn while
   code changes sit unverified.
7. **Report** what changed, what was tested, what was left out, and a suggested
   commit message.

## Where code goes

| Change | Location | Also required |
| --- | --- | --- |
| Cross-cutting concern (database, storage, notifications, permissions, services, navigation, shell, errors, utils) | `lib/src/core/<area>/` | Test in `test/core/<area>/`; behind an abstract interface when a test must substitute it |
| App-wide widget that reads app state | `lib/src/core/widgets/` | Widget test; presentation-only widgets go to `app_ui` |
| Domain → visual mapping (icons, shapes, colors, enum labels) | `lib/src/core/presentation/` | Test per mapping |
| Feature behaviour | `lib/src/features/<feature>/{data,domain,presentation}/` | `domain` is pure Dart; `data` implements `domain`; `presentation` holds screens, widgets, view models, providers |
| Screen | `presentation/screens/`, one per route | Thin: composes widgets, owns callbacks |
| Component used by one screen | `presentation/widgets/<screen_name>/<component>.dart` | One public class per file; no `_buildX()` helpers |
| Design-system component, token, theme, motion, shape | `packages/app_ui/lib/src/<area>/` | Export from `app_ui.dart`; widget test + golden |
| Database schema | `lib/src/core/database/tables/`, DAO in `daos/` | Migration + migration test |
| User-facing string | `lib/l10n/app_{en,es,pt,zh}.arb` | All four in the same change |

A feature depends on another feature's `domain` only.

## Non-negotiables

- **No inline styling.** Colors, spacing, radii, durations, curves and text
  styles come from `app_ui` tokens. A hardcoded value is a bug.
- **No hardcoded user-facing text.** It goes through the ARB files.
- **Material through `material_ui`.** `package:flutter/material.dart` is
  deprecated in this SDK; import `package:material_ui/material_ui.dart`.
- **No new pattern without an ADR** in `docs/adr/`. Riverpod 3 (generator) for
  state, go_router (builder) for routes, drift for data, shared_preferences for
  settings, freezed for entities, mocktail for doubles.
- **Time is injected.** Code that needs "now" reads it from the clock
  provider, never from `DateTime.now()`, so tests and goldens are
  deterministic.
- **`packages/app_ui` never imports the app.**
- **Coverage is enforced:** app ≥ 90%, `app_ui` ≥ 95%, `features/*/domain` =
  100%. Generated files, `lib/l10n/` and drift table declarations are excluded.
- **Never run `git add` or `git commit` unless asked in that turn.**

## Tests

| What | Test |
| --- | --- |
| Domain rule | Unit test, pure Dart |
| Repository, DAO, service | Unit test with in-memory drift or fakes from `test/helpers/` |
| View model | `ProviderContainer` with overrides and a fixed clock |
| Screen or widget | `pumpApp` from `test/helpers/pump_app.dart` |
| Golden | `pumpGolden` from `test/helpers/pump_golden.dart`, tag `golden` |
| End-to-end flow | `integration_test/`; assert outcomes, never toasts |

`test/flutter_test_config.dart` loads the fonts every test renders with. Tags
are declared in `dart_test.yaml`.

## Ripple effects

- User-visible capability → `README.md` in all three languages.
- Structure or convention → `docs/architecture.md` (×3) and, if a decision, an
  ADR.
- Tooling, scripts or CI → `docs/contributing.md` (×3).
- Dependency added or pinned → comment in `pubspec.yaml` and
  `docs/dependencies.md` (×3).

Documentation ships in English, Spanish and Portuguese (BR). A doc
change in one language and not the other two is a broken change.

## Style

- `very_good_analysis`, with the exceptions in `analysis_options.yaml`.
- Comments explain **why**, never what.
- Scripts stay compatible with the bash 3.2 macOS ships.
- Conventional Commits, enforced by `.githooks/commit-msg`: a type, an
  optional lowercase scope (`feat(tasks): ...`), a lowercase imperative subject
  of at most 72 characters without a trailing period, a blank line, then body
  lines of at most 80 characters.
