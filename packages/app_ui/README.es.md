# app_ui

[English](README.md) · [Português](README.pt-BR.md) · Español

Sistema de diseño de la app: tema, tokens, movimiento, formas y componentes de interfaz en Material 3 Expressive.

## La regla

El paquete no conoce la app. No tiene features, repositorios ni providers, y nunca importa la app. Tampoco tiene localización: todo texto visible o leído en voz alta llega por parámetro.

Importa solo `package:app_ui/app_ui.dart`, nunca un archivo de `src/`.

## Galería

<img src="doc/gallery_light.png" alt="Galería de componentes" width="300"> <img src="doc/gallery_dark.png" alt="Galería de componentes" width="300">

## Tema

- `AppTheme.scheme(seed, brightness, variant)` devuelve un `ColorScheme` en caché; `AppTheme.build(scheme)` devuelve el `ThemeData` en caché.
- `AppTheme.hue` genera una paleta tonal para un matiz, y `AppTheme.accented` la aplica sobre un esquema base.
- `AppAnimatedTheme` anima el cambio de esquema de color.
- `AppSurfaces` añade a `ColorScheme` las superficies `canvas`, `card` y `recessed`.
- `AppTypography` usa la fuente variable Roboto Flex incluida, bajo la SIL Open Font License.

## Tokens

Nunca escribas un literal donde exista un token.

| Clase | Contiene |
| --- | --- |
| `AppSpacing` | espaciados |
| `AppRadius` | radios de esquina |
| `AppSizes` | tamaños de componentes e iconos |
| `AppDurations` | duraciones de animación |
| `AppCurves` | curvas de animación |
| `AppElevations` | elevaciones |
| `AppBreakpoints` | límites de ancho de ventana, leídos con `WindowClass` |

## Movimiento

- `MotionTokens` guarda los resortes; `Motion.spatial(context)` y `Motion.effects(context)` devuelven el que se debe usar.
- `MotionScope` reduce el movimiento cuando la preferencia de la app o la del sistema lo piden. Toda animación debe respetar `Motion.reduced(context)`.
- Widgets: `Entrance`, `Pressable`, `AnimatedNumber`, `AnimatedResize`, `FadeThroughSwitcher`.

## Formas

`MShape` enumera las formas. `PolarShapeBorder` las dibuja como `ShapeBorder` y hace la transición entre dos de ellas. Los trazados se guardan en una caché LRU.

## Feedback

`AppToast` (con deshacer), `showConfirmDialog`, `confirmDiscard`, `confirmDestructive` y `context.haptic()`, que `HapticScope` puede desactivar.

## Componentes

| Grupo | Componentes |
| --- | --- |
| Acciones | `ShapeButton`, `ConnectedButtonGroup`, `FabMenu`, `OverflowMenuButton`, `EditorActions` |
| Selección y entrada | `AppSwitch`, `SwitchTile`, `ShapeCheck`, `SwatchButton`, `ChipAvatar`, `PickerTile` |
| Diseño | `SegmentedGroup`, `SectionHeader`, `EmptyState`, `HeroSurface`, `ReorderSheet`, `ReadableWidth`, `TwoPaneSliver`, `sheetBottomGap` |
| Progreso y gráficos | `WavyCircularProgress`, `WavyLinearProgress`, `SpringBarChart`, `StackedBar`, `CalendarHeatmap`, `StatusPill`, `IconLabel` |
| Formas | `AppLogo`, `AnimatedShape`, `ShapeBlob`, `ShapeIcon`, `SpinningShape`, `MorphingLoadingIndicator` |
| Efectos | `BurstOnActivate`, `ShapeConfetti`, `StrikeText`, `PopIn`, `RollingText` |
| Auxiliares | `PageKeepAlive`, `focusAfterEntrance`, `Calendar` |

## Pruebas

Ejecuta desde la raíz del repositorio:

```sh
./scripts/verify.sh --app-ui
```

Los goldens pintan textos e iconos como bloques de su color, así macOS y Linux los dibujan igual, y se comparan con una tolerancia del 0,5%. La galería de arriba es una captura con las fuentes reales. Para regrabarlos tras un cambio visual intencionado, ejecuta dentro de `packages/app_ui`:

```sh
fvm flutter test --update-goldens --tags golden
```

La cobertura debe mantenerse en 95% o más.
