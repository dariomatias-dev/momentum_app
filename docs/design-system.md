# Design system

<p align="center">
<strong>English</strong> · <a href="design-system.es.md">Español</a> · <a href="design-system.pt-BR.md">Português (BR)</a>
</p>

The app uses Material 3 Expressive with its own identity: blue as the brand color, organic shapes and spring motion. Tokens and components live in `packages/app_ui`, imported as `package:app_ui/app_ui.dart`.

## Principles

1. **One hero per screen.** At most one highlighted surface. The rest is calm: cards over a soft background.
2. **Shape speaks.** Priority, state and milestones are told by shape, color and text, never by color alone.
3. **Motion has a cause.** It answers an action or a change of state.
4. **Every action answers.** Touch responds at once, and what removes something offers to undo.
5. **No emoji.** Icons are the rounded Material ones.

## Color

`packages/app_ui/lib/src/theme/app_theme.dart` builds the schemes from a seed. The user picks one of six accents and four palette styles, or the colors of the system where the device has them.

The surfaces in `packages/app_ui/lib/src/theme/app_surfaces.dart` are `canvas` for the background of a screen, `card` for content and `recessed` for inputs and tracks.

Each habit has a tonal palette of its own, from a hue. Its detail screen takes only the accent roles from it, so surfaces stay neutral. The error roles are kept for what is late, urgent or destructive.

## Typography

The font is Roboto Flex, a variable font shipped in `packages/app_ui/assets/fonts/`. The text styles are in `packages/app_ui/lib/src/theme/app_typography.dart`, with an emphasized variant of each for headlines.

## Tokens

No screen sets a loose value. Spacing, radius, size, duration, curve, elevation and breakpoint come from `packages/app_ui/lib/src/tokens/`. A value used by one widget only, with no token, is a named constant of that widget.

## Large windows

From 840 pixels, where an open foldable fits, every screen puts its content in two panes, usually with `TwoPaneSliver`: the overview beside the list, or the filters beside what they narrow. Below that there is one column.

## Shapes

`packages/app_ui/lib/src/shapes/m_shape.dart` defines the polar shapes. Any two of them can morph into each other.

## Motion

The springs are in `packages/app_ui/lib/src/motion/app_springs.dart`: spatial ones for position and size, effects ones for color and opacity, each in three speeds. Widgets read them through `Motion`, which gives an instant change when motion is reduced, by the setting of the app or of the system.

## Components

The catalogue is what `packages/app_ui/lib/app_ui.dart` exports. A component knows nothing about the app, takes its texts as parameters and has a test.

## Checklist for a new screen

- Colors, radii and durations come from tokens.
- At most one hero surface.
- Every text comes from the localization files.
- It works with reduced motion, in the dark theme and with large text.
- Touch targets are at least 48 by 48.
- It is checked on a narrow window, a wide one and a phone held sideways.
- Sheets end with `sheetBottomGap`.
