# Dependency Notes

<p align="center">
<strong>English</strong> · <a href="dependencies.es.md">Español</a> · <a href="dependencies.pt-BR.md">Português (BR)</a>
</p>

Versions in `pubspec.yaml` are caret ranges; the committed lockfiles decide what is built. Only what needs a note is listed here.

## Flutter 3.50.1

Pinned in `.fvmrc`, so that local runs and the CI use the same SDK.

## `material_ui`

Material comes from this package, as the library inside the SDK is deprecated.

## `intl`

Its version is dictated by `flutter_localizations`.

## `sqlite3`

Version 3 ships the native SQLite binaries itself, so `sqlite3_flutter_libs` is not needed.

## SQLite on the web

The browser has no native SQLite, so `web/` carries `sqlite3.wasm`, from the `sqlite3` releases, and `drift_worker.js`, from the `drift` releases. Each must match the version in `pubspec.lock`: replace them when either package is updated.

## `json_annotation`

Required directly, because generated serialization code references its types.

## Test doubles

`fake_async` controls timers. `file_picker_platform_interface` and `shared_preferences_platform_interface` stand in for the file picker and the preferences.

## Android build

Gradle 9.5.0, Android Gradle plugin 9.3.1 and Kotlin 2.4.20. The app compiles against SDK 37, which the notification and permission plugins need, and desugars the Java time library they use on older systems.

## Checking for updates

Updates are made by hand:

```sh
fvm flutter pub outdated
```
