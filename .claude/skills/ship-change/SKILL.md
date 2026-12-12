---
name: ship-change
description: The end-to-end recipe for landing any change in this repo, from a core service to an app_ui component to a single localized string. Use when adding, changing or removing anything under lib/, packages/, integration_test/, scripts/ or docs/, and whenever unsure which files a change obliges you to touch. Covers the per-change-type file lists, the tests each type requires, the documentation each type invalidates, and the gate that has to pass before the work is done.
---

# Shipping a change

`CLAUDE.md` holds the working agreement. This skill holds the recipes: for a
given kind of change, exactly which files it obliges you to touch.

Pick the matching recipe, do every line in it, then run the closing gate at the
bottom. A step that does not apply is skipped out loud, in the final report,
not silently.

## Before any recipe

Find the nearest existing example and read it. Match the one you find. If
nothing comparable exists, that is the signal to ask rather than to invent.

## Recipe: core service, util or storage abstraction

Cross-cutting code, used by more than one feature.

1. Abstract interface plus implementation in `lib/src/core/<area>/`.
2. Riverpod provider for it, next to the neighbouring services' providers.
3. Unit test in `test/core/<area>/`, covering the branches, not the happy path
   alone.
4. A fake in `test/helpers/` if any other test will need to substitute it.
5. `docs/architecture.md` (three languages) only if the change adds a new
   directory under `core/` or changes what a layer is allowed to do.

## Recipe: feature behaviour

1. `domain/`: freezed entity and/or abstract repository interface. Pure Dart:
   no Flutter, no Riverpod, no drift. Domain coverage must stay at 100%.
2. `data/`: the implementation against a drift DAO or shared_preferences, plus
   the mappers between rows and domain entities.
3. `presentation/view_models/`: a `*ViewModel` notifier exposed through the
   generated `*ViewModelProvider`. Time comes from the injected clock, never
   from `DateTime.now()`.
4. `presentation/screens/` and `presentation/widgets/<screen_name>/`: the UI,
   thin screen, one public component class per file.
5. Tests mirroring every one of the above under `test/features/<feature>/`.
6. Regenerate: `fvm dart run build_runner build --delete-conflicting-outputs`.

A feature imports another feature's `domain` only.

## Recipe: new screen or route

1. Screen file under `presentation/screens/`, one per route.
2. Typed `go_router_builder` route under `lib/src/core/navigation/`.
3. Components under `presentation/widgets/<screen_name>/`.
4. Every string through the ARB files, all four languages.
5. Regenerate (`build_runner` for the router, `gen-l10n` for the strings).
6. Widget test with `pumpApp`, plus a golden for the screen in light and dark.

## Recipe: `packages/app_ui` component, token or theme value

The design system is a standalone package: it must not know the app exists.

1. Implementation under `packages/app_ui/lib/src/<area>/`.
2. Export from `packages/app_ui/lib/app_ui.dart`.
3. Widget test under `packages/app_ui/test/<area>/`, plus a golden.
4. Everything visual comes from tokens; a component that hardcodes a value is
   the bug this package exists to prevent. Follow the
   `material-expressive-skill` for shapes, motion and components.
5. The gate holds `app_ui` to 95% coverage: `./scripts/verify.sh` picks it up
   automatically when `packages/app_ui` has changes.

## Recipe: database schema

The one change type that can destroy user data. Treat it accordingly.

1. Table under `lib/src/core/database/tables/`, DAO under `daos/`.
2. Bump the schema version and add a migration step that **preserves existing
   rows**. Never edit a shipped table without one.
3. Migration test: seed the old schema, migrate, assert the data survived.
4. Regenerate drift output and keep it in the tree.
5. Index anything the app queries by.

## Recipe: user-facing string

1. Add the key to `lib/l10n/app_en.arb` with a `@key` description.
2. Add the same key to `app_es.arb`, `app_pt.arb` and `app_zh.arb`, translated.
   Four files, one change, no exceptions. `scripts/check_l10n.sh` enforces it.
3. `fvm flutter gen-l10n`, keep the generated `app_localizations*.dart`.
4. Read it through the localizations of the context, never as a literal.

## Recipe: bug fix

1. Write the failing test first, at the layer where the bug lives.
2. Fix it.
3. Confirm the test now passes and nothing else broke.
4. Ask whether the same mistake exists elsewhere, and say what you found.

## Recipe: dependency change

1. Edit `pubspec.yaml`, keeping the purpose grouping (`sort_pub_dependencies`
   is off for that reason).
2. A pin below the latest version needs a comment saying why, right above it.
3. `docs/dependencies.md` (three languages) documents the deliberate pins.

## Recipe: script, workflow or tooling change

1. The change itself. Scripts stay compatible with the bash 3.2 macOS ships.
2. `docs/contributing.md` (three languages) documents the checks and the jobs.
3. Workflow changes: run `act pull_request` before pushing.

## Recipe: documentation only

Every document exists in three languages. Change one, change all three. The gate
does not run for docs-only changes, so re-read the translations instead.

## The closing gate

Always, before reporting the work done:

```sh
./scripts/verify.sh
```

It regenerates code and localizations, then runs format, analyze, tests and
the coverage minimums (app 90%, `app_ui` 95%, feature domains 100%) for each
package with pending changes: what CI runs. Green means CI has no new reason
to fail. Red means the change is not finished.

Then report: what changed, what was tested, what was intentionally skipped,
and a suggested commit message. Do not commit unless the user asked for a
commit in that turn.
