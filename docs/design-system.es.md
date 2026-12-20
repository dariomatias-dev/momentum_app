# Sistema de diseño

<p align="center">
<a href="design-system.md">English</a> · <strong>Español</strong> · <a href="design-system.pt-BR.md">Português (BR)</a>
</p>

La app usa Material 3 Expressive con identidad propia: azul como color de marca, formas orgánicas y movimiento con resortes. Los tokens y componentes viven en `packages/app_ui`, importado como `package:app_ui/app_ui.dart`.

## Principios

1. **Un héroe por pantalla.** Como máximo una superficie destacada. El resto es tranquilo: tarjetas sobre un fondo suave.
2. **La forma comunica.** Prioridad, estado y logros se dicen con forma, color y texto, nunca solo con color.
3. **El movimiento tiene causa.** Responde a una acción o a un cambio de estado.
4. **Toda acción responde.** El toque responde al instante, y lo que elimina algo ofrece deshacer.
5. **Sin emojis.** Los iconos son los Material redondeados.

## Color

`packages/app_ui/lib/src/theme/app_theme.dart` construye los esquemas a partir de una semilla. El usuario elige uno de seis acentos y cuatro estilos de paleta, o los colores del sistema donde el dispositivo los tiene.

Las superficies de `packages/app_ui/lib/src/theme/app_surfaces.dart` son `canvas` para el fondo de la pantalla, `card` para el contenido y `recessed` para campos y pistas.

Cada hábito tiene su propia paleta tonal, a partir de un matiz. Su pantalla de detalle toma de ella solo los roles de acento, así las superficies siguen neutras. Los roles de error se reservan para lo atrasado, urgente o destructivo.

## Tipografía

La fuente es Roboto Flex, una fuente variable incluida en `packages/app_ui/assets/fonts/`. Los estilos de texto están en `packages/app_ui/lib/src/theme/app_typography.dart`, con una variante enfatizada de cada uno para titulares.

## Tokens

Ninguna pantalla define un valor suelto. Espacio, radio, tamaño, duración, curva, elevación y punto de corte vienen de `packages/app_ui/lib/src/tokens/`. Un valor usado por un solo widget, sin token, es una constante con nombre de ese widget.

## Ventanas grandes

Desde 840 píxeles, donde cabe un plegable abierto, cada pantalla reparte su contenido en dos paneles, normalmente con `TwoPaneSliver`: el resumen junto a la lista, o los filtros junto a lo que filtran. Por debajo hay una sola columna.

## Formas

`packages/app_ui/lib/src/shapes/m_shape.dart` define las formas polares. Cualesquiera dos pueden transformarse una en otra.

## Movimiento

Los resortes están en `packages/app_ui/lib/src/motion/app_springs.dart`: los espaciales para posición y tamaño, los de efectos para color y opacidad, cada uno en tres velocidades. Los widgets los leen mediante `Motion`, que entrega un cambio instantáneo cuando el movimiento está reducido, por el ajuste de la app o del sistema.

## Componentes

El catálogo es lo que exporta `packages/app_ui/lib/app_ui.dart`. Un componente no sabe nada de la app, recibe sus textos como parámetros y tiene una prueba.

## Lista para una pantalla nueva

- Colores, radios y duraciones vienen de tokens.
- Como máximo una superficie héroe.
- Todo texto viene de los archivos de localización.
- Funciona con movimiento reducido, en el tema oscuro y con texto grande.
- Las áreas de toque miden al menos 48 por 48.
- Se revisa en una ventana estrecha, una ancha y un teléfono en horizontal.
- Las hojas terminan con `sheetBottomGap`.
