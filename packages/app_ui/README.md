# app_ui

English · [Português](README.pt-BR.md) · [Español](README.es.md)

Design system of the app: theme, tokens, motion, shapes and UI components in Material 3 Expressive.

## The rule

The package does not know the app. It has no features, repositories or providers, and it never imports the app. It has no localization either: every visible or spoken text comes in as a parameter.

Import only `package:app_ui/app_ui.dart`, never a file under `src/`.

## Gallery

<img src="doc/gallery_light.png" alt="Component gallery" width="300"> <img src="doc/gallery_dark.png" alt="Component gallery" width="300">

## Theme

- `AppTheme.scheme(seed, brightness, variant)` returns a cached `ColorScheme`; `AppTheme.build(scheme)` returns the cached `ThemeData`.
- `AppTheme.hue` gives a tonal palette for one hue, and `AppTheme.accented` applies it over a base scheme.
- `AppAnimatedTheme` animates the change of color scheme.
- `AppSurfaces` adds the `canvas`, `card` and `recessed` surfaces to `ColorScheme`.
- `AppTypography` uses the bundled Roboto Flex variable font, under the SIL Open Font License.

## Tokens

Never write a literal where a token exists.

| Class | Holds |
| --- | --- |
| `AppSpacing` | spacing |
| `AppRadius` | corner radii |
| `AppSizes` | component and icon sizes |
| `AppDurations` | animation durations |
| `AppCurves` | animation curves |
| `AppElevations` | elevations |
| `AppBreakpoints` | window width limits, read through `WindowClass` |

## Motion

- `MotionTokens` holds the springs; `Motion.spatial(context)` and `Motion.effects(context)` return the one to use.
- `MotionScope` reduces motion when the app preference or the system setting asks for it. Every animation must respect `Motion.reduced(context)`.
- Widgets: `Entrance`, `Pressable`, `AnimatedNumber`, `AnimatedResize`, `FadeThroughSwitcher`.

## Shapes

`MShape` lists the shapes. `PolarShapeBorder` draws them as a `ShapeBorder` and morphs between two of them. Paths are kept in an LRU cache.

## Feedback

`AppToast` (with undo), `showConfirmDialog`, `confirmDiscard`, `confirmDestructive`, and `context.haptic()`, which `HapticScope` can turn off.

## Components

| Group | Components |
| --- | --- |
| Actions | `ShapeButton`, `ConnectedButtonGroup`, `FabMenu`, `OverflowMenuButton`, `EditorActions` |
| Selection and input | `AppSwitch`, `SwitchTile`, `ShapeCheck`, `SwatchButton`, `ChipAvatar`, `PickerTile` |
| Layout | `SegmentedGroup`, `SectionHeader`, `EmptyState`, `HeroSurface`, `ReorderSheet`, `ReadableWidth`, `TwoPaneSliver`, `sheetBottomGap` |
| Progress and charts | `WavyCircularProgress`, `WavyLinearProgress`, `SpringBarChart`, `StackedBar`, `CalendarHeatmap`, `StatusPill`, `IconLabel` |
| Shapes | `AppLogo`, `AnimatedShape`, `ShapeBlob`, `ShapeIcon`, `SpinningShape`, `MorphingLoadingIndicator` |
| Effects | `BurstOnActivate`, `ShapeConfetti`, `StrikeText`, `PopIn`, `RollingText` |
| Helpers | `PageKeepAlive`, `focusAfterEntrance`, `Calendar` |

## Tests

Run from the repository root:

```sh
./scripts/verify.sh --app-ui
```

Goldens paint text and icons as blocks of their color, so macOS and Linux render them alike, and compare with a 0.5% tolerance. The gallery above is a capture with the real fonts. To record them after an intended visual change, run inside `packages/app_ui`:

```sh
fvm flutter test --update-goldens --tags golden
```

Coverage must stay at or above 95%.
