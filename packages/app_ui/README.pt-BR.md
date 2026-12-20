# app_ui

[English](README.md) · Português · [Español](README.es.md)

Design system do app: tema, tokens, movimento, formas e componentes de interface em Material 3 Expressive.

## A regra

O pacote não conhece o app. Ele não tem features, repositórios nem providers, e nunca importa o app. Também não tem localização: todo texto visível ou lido em voz alta chega por parâmetro.

Importe apenas `package:app_ui/app_ui.dart`, nunca um arquivo de `src/`.

## Galeria

<img src="doc/gallery_light.png" alt="Galeria de componentes" width="300"> <img src="doc/gallery_dark.png" alt="Galeria de componentes" width="300">

## Tema

- `AppTheme.scheme(seed, brightness, variant)` devolve um `ColorScheme` em cache; `AppTheme.build(scheme)` devolve o `ThemeData` em cache.
- `AppTheme.hue` gera uma paleta tonal para um matiz, e `AppTheme.accented` a aplica sobre um esquema base.
- `AppAnimatedTheme` anima a troca do esquema de cores.
- `AppSurfaces` acrescenta ao `ColorScheme` as superfícies `canvas`, `card` e `recessed`.
- `AppTypography` usa a fonte variável Roboto Flex embutida, sob a SIL Open Font License.

## Tokens

Nunca escreva um literal onde existe um token.

| Classe | Contém |
| --- | --- |
| `AppSpacing` | espaçamentos |
| `AppRadius` | raios de canto |
| `AppSizes` | tamanhos de componentes e ícones |
| `AppDurations` | durações de animação |
| `AppCurves` | curvas de animação |
| `AppElevations` | elevações |
| `AppBreakpoints` | limites de largura de janela, lidos por `WindowClass` |

## Movimento

- `MotionTokens` guarda as molas; `Motion.spatial(context)` e `Motion.effects(context)` devolvem a que deve ser usada.
- `MotionScope` reduz o movimento quando a preferência do app ou a do sistema pedem. Toda animação precisa respeitar `Motion.reduced(context)`.
- Widgets: `Entrance`, `Pressable`, `AnimatedNumber`, `AnimatedResize`, `FadeThroughSwitcher`.

## Formas

`MShape` lista as formas. `PolarShapeBorder` as desenha como `ShapeBorder` e faz a transição entre duas delas. Os caminhos ficam em um cache LRU.

## Feedback

`AppToast` (com desfazer), `showConfirmDialog`, `confirmDiscard`, `confirmDestructive` e `context.haptic()`, que `HapticScope` pode desligar.

## Componentes

| Grupo | Componentes |
| --- | --- |
| Ações | `ShapeButton`, `ConnectedButtonGroup`, `FabMenu`, `OverflowMenuButton`, `EditorActions` |
| Seleção e entrada | `AppSwitch`, `SwitchTile`, `ShapeCheck`, `SwatchButton`, `ChipAvatar`, `PickerTile` |
| Layout | `SegmentedGroup`, `SectionHeader`, `EmptyState`, `HeroSurface`, `ReorderSheet`, `ReadableWidth`, `TwoPaneSliver`, `sheetBottomGap` |
| Progresso e gráficos | `WavyCircularProgress`, `WavyLinearProgress`, `SpringBarChart`, `StackedBar`, `CalendarHeatmap`, `StatusPill`, `IconLabel` |
| Formas | `AppLogo`, `AnimatedShape`, `ShapeBlob`, `ShapeIcon`, `SpinningShape`, `MorphingLoadingIndicator` |
| Efeitos | `BurstOnActivate`, `ShapeConfetti`, `StrikeText`, `PopIn`, `RollingText` |
| Auxiliares | `PageKeepAlive`, `focusAfterEntrance`, `Calendar` |

## Testes

Rode a partir da raiz do repositório:

```sh
./scripts/verify.sh --app-ui
```

Os goldens pintam textos e ícones como blocos da sua cor, assim macOS e Linux os desenham igual, e são comparados com tolerância de 0,5%. A galeria acima é uma captura com as fontes reais. Para regravá-los depois de uma mudança visual intencional, rode dentro de `packages/app_ui`:

```sh
fvm flutter test --update-goldens --tags golden
```

A cobertura deve ficar em 95% ou mais.
