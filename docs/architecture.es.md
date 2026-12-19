# Arquitectura

<p align="center">
<a href="architecture.md">English</a> · <strong>Español</strong> · <a href="architecture.pt-BR.md">Português (BR)</a>
</p>

Este documento profundiza más que una visión general. Es para quien vaya a cambiar el código de este repositorio: dónde va cada archivo, por qué existe cada capa y cómo se comunican las piezas.

## Estructura

```
lib/
├── main.dart              punto de entrada
├── l10n/                  archivos ARB y localizaciones generadas
└── src/
    ├── app.dart           el MaterialApp: tema, idioma, enrutador
    ├── core/              lo que no pertenece a una sola función
    │   ├── app_data.dart  datos y acciones compartidos entre funciones
    │   ├── bootstrap.dart lo que ocurre antes del primer fotograma
    │   ├── database/      base drift, tablas, DAOs, datos de ejemplo
    │   ├── errors/        captura de errores y pantalla de fallo al iniciar
    │   ├── navigation/    rutas y navegadores
    │   ├── notifications/ notificaciones locales
    │   ├── permissions/   permiso de notificaciones
    │   ├── presentation/  iconos, colores y textos de valores del dominio
    │   ├── services/      reloj, ids, archivos, versión, colores del sistema
    │   ├── shell/         el inicio con sus pestañas, barra y riel
    │   ├── storage/       preferencias de clave y valor
    │   ├── utils/         claves de fecha, días de la semana, cola de escritura
    │   └── widgets/       widgets compartidos que leen el estado de la app
    └── features/
        ├── achievements/  logros y su celebración
        ├── backup/        exportar, importar y borrar
        ├── habits/        lista, editor y detalle
        ├── reminders/     qué notificaciones programar
        ├── settings/      tema, movimiento, notificaciones y datos
        ├── splash/        la animación de apertura
        ├── stats/         indicadores y gráficos
        ├── tasks/         lista y editor
        └── today/         el día de un vistazo
packages/app_ui/           el sistema de diseño
```

## Capas

Cada función se divide en hasta tres capas, y solo tiene las que necesita.

- `domain` es Dart puro: entidades, reglas e interfaces de repositorio. No importa Flutter, ni gestión de estado, ni almacenamiento.
- `data` implementa las interfaces de `domain` y las provee.
- `presentation` contiene view models, pantallas y widgets.

Una función importa solo el `domain` de otra. Todo lo demás que cruza funciones pasa por `lib/src/core/app_data.dart`, o el shell lo entrega a la pantalla como un constructor. `test/architecture_test.dart` falla si se rompe una regla.

## Organización de widgets

Una pantalla vive en `presentation/screens/`, compone widgets y es dueña de sus callbacks. Un componente usado por una sola pantalla vive en `presentation/widgets/<screen_name>/`, con un widget público por archivo y sin métodos que construyan widgets.

Un widget que no sabe nada de la app pertenece a `packages/app_ui`. Uno que lee el estado de la app y sirve a varias funciones pertenece a `lib/src/core/widgets/`.

## Gestión de estado

El estado se maneja con Riverpod, con providers generados a partir de anotaciones. Las entidades y los estados de vista son inmutables, creados con freezed.

Un view model cambia su estado de inmediato y escribe por detrás. Las escrituras se ejecutan una a la vez mediante `lib/src/core/utils/write_queue.dart`, así llegan al disco en el orden pedido, y un fallo se reporta sin detener las siguientes.

La hora actual siempre viene del provider del reloj, nunca de `DateTime.now()`, para que las pruebas puedan detenerlo.

## Navegación

Las rutas son tipadas y generadas con go_router, en `lib/src/core/navigation/app_router.dart`: el inicio, los ajustes y el detalle de un hábito. Una dirección desconocida va al inicio. El código fuera del enrutador navega mediante las clases de `lib/src/core/navigation/navigators/`.

Las cuatro pestañas del inicio no son rutas. Son páginas de una sola pantalla, con una barra en ventanas estrechas y un riel en las anchas.

## Persistencia

Las tareas y los hábitos viven en una base SQLite mediante drift. Sus tablas están en `lib/src/core/database/tables/`: tareas, sus subtareas, hábitos, y los días en que un hábito se completó, quedó a medias o se omitió. Las claves foráneas se activan en cada conexión.

El esquema está en la versión 1 y se exporta a `drift_schemas/`. Cambiarlo requiere una versión nueva, una migración y una prueba de esa migración.

Los ajustes se guardan en las preferencias de clave y valor de la plataforma, detrás de `lib/src/core/storage/key_value_storage.dart`.

Una copia de seguridad es un archivo JSON versionado con las tareas y los hábitos. Se lee y se verifica entero antes de reemplazar nada.

## Manejo de errores

`lib/src/core/errors/error_handlers.dart` envía a un único reportador los fallos del framework, de la plataforma y de los futures sueltos. Si la app no puede iniciar, `lib/src/core/errors/app_failure_screen.dart` lo dice y ofrece reintentar.

## Sistema de diseño (`packages/app_ui`)

El paquete es dueño del tema, los tokens de espacio, radio, tamaño y duración, los resortes de movimiento, las formas y los componentes. No sabe nada de la app.

El movimiento respeta el ajuste de movimiento reducido y el del sistema, y la respuesta háptica se puede desactivar.

## Pruebas

`./scripts/verify.sh` es la puerta de calidad: regenera el código y luego ejecuta formato, análisis, pruebas y los mínimos de cobertura, que son 90% para la app, 95% para `app_ui` y 100% para cada `domain`.

- `test/` refleja `lib/`, con pruebas unitarias y de widgets y dobles en `test/helpers/`.
- `test/golden/` guarda capturas de las pantallas y los componentes.
- `test/accessibility/` revisa áreas de toque, etiquetas, contraste y texto grande.
- `integration_test/` maneja la app real en un dispositivo, sobre una base en memoria.
