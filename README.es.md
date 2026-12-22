<br>
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Material%203-757575?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white" alt="iOS">
  <img src="https://img.shields.io/badge/Web-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Web">
  <img src="https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=macos&logoColor=white" alt="macOS">
</div>
<br>
<div align="center">
  <a href="https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml"><img src="https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml/badge.svg" alt="CI"></a>
  <a href="https://codecov.io/gh/dariomatias-dev/momentum_app"><img src="https://codecov.io/gh/dariomatias-dev/momentum_app/branch/main/graph/badge.svg" alt="Cobertura"></a>
  <img src="https://img.shields.io/badge/lints-very__good__analysis-blueviolet?style=flat" alt="very_good_analysis">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green.svg" alt="Licencia MIT"></a>
</div>
<br>

<p align="center">
  <a href="README.md">English</a> · <strong>Español</strong> · <a href="README.pt-BR.md">Português (BR)</a>
</p>

<h1 align="center">Momentum</h1>

<p align="center">
  Una app en Material 3 Expressive para tareas, hábitos y el ritmo de tu semana, totalmente sin conexión, en teléfonos, tabletas, plegables, la web y macOS.
  <br>
  <a href="#acerca-del-proyecto"><strong>Explora la documentación »</strong></a>
  <br>
  <br>
  <a href="https://dariomatias-dev.github.io/momentum_app/">Ver Demostración</a>
  ·
  <a href="https://github.com/dariomatias-dev/momentum_app/issues">Reportar un Error</a>
  ·
  <a href="https://github.com/dariomatias-dev/momentum_app/issues">Solicitar una Función</a>
</p>

## Tabla de Contenidos

- [Acerca del Proyecto](#acerca-del-proyecto)
- [Vista Previa](#vista-previa)
- [Características](#características)
- [Plataformas](#plataformas)
- [Tecnologías](#tecnologías)
- [Arquitectura](#arquitectura)
- [Primeros Pasos](#primeros-pasos)
- [Scripts](#scripts)
- [Pruebas](#pruebas)
- [Despliegue](#despliegue)
- [Documentación](#documentación)
- [Contribuir](#contribuir)
- [Seguridad](#seguridad)
- [Licencia](#licencia)
- [Autor](#autor)

## Acerca del Proyecto

**Momentum** reúne en una pantalla las tareas del día, los hábitos por mantener y una puntuación semanal. Todo se guarda en el dispositivo: no hay cuenta, servidor ni rastreo.

También es una muestra de Material 3 Expressive en Flutter. Las formas se transforman al completar algo, las animaciones usan resortes, los colores pueden seguir el fondo de pantalla y el diseño pasa de una barra inferior en el teléfono a un riel y dos paneles en tabletas, plegables abiertos y computadoras. La versión web corre en el navegador en [dariomatias-dev.github.io/momentum_app](https://dariomatias-dev.github.io/momentum_app/).

## Vista Previa

### Grabaciones

<table align="center">
  <tr>
    <th align="center">Recorrido en un teléfono</th>
    <th align="center">Plegable abriéndose y cerrándose</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-phone/tour.gif" width="220" alt="Recorrido en un teléfono"></td>
    <td align="center"><img src="docs/media/android-foldable/fold.gif" width="476" alt="Plegable abriéndose y cerrándose"></td>
  </tr>
</table>

### Teléfonos

<table align="center">
  <tr>
    <th align="center"></th>
    <th align="center">Hoy</th>
    <th align="center">Tareas</th>
    <th align="center">Hábitos</th>
    <th align="center">Estadísticas</th>
  </tr>
  <tr>
    <td align="center"><b>Android, claro</b></td>
    <td align="center"><img src="docs/media/android-phone/today_light.png" width="160" alt="Hoy"></td>
    <td align="center"><img src="docs/media/android-phone/tasks_light.png" width="160" alt="Tareas"></td>
    <td align="center"><img src="docs/media/android-phone/habits_light.png" width="160" alt="Hábitos"></td>
    <td align="center"><img src="docs/media/android-phone/stats_light.png" width="160" alt="Estadísticas"></td>
  </tr>
  <tr>
    <td align="center"><b>iPhone, oscuro</b></td>
    <td align="center"><img src="docs/media/ios-phone/today_dark.png" width="160" alt="Hoy"></td>
    <td align="center"><img src="docs/media/ios-phone/tasks_dark.png" width="160" alt="Tareas"></td>
    <td align="center"><img src="docs/media/ios-phone/habits_dark.png" width="160" alt="Hábitos"></td>
    <td align="center"><img src="docs/media/ios-phone/stats_dark.png" width="160" alt="Estadísticas"></td>
  </tr>
</table>

### Tabletas

<table align="center">
  <tr>
    <th align="center">Tableta Android · Hoy</th>
    <th align="center">Tableta Android · Estadísticas</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-tablet/today_light.png" width="380" alt="Hoy"></td>
    <td align="center"><img src="docs/media/android-tablet/stats_light.png" width="380" alt="Estadísticas"></td>
  </tr>
</table>

<table align="center">
  <tr>
    <th align="center">iPad · Hoy</th>
    <th align="center">iPad · Detalle del hábito</th>
    <th align="center">iPad · Estadísticas</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/ios-tablet/today_light.png" width="240" alt="Hoy"></td>
    <td align="center"><img src="docs/media/ios-tablet/habit_detail_light.png" width="240" alt="Detalle del hábito"></td>
    <td align="center"><img src="docs/media/ios-tablet/stats_light.png" width="240" alt="Estadísticas"></td>
  </tr>
</table>

### Plegable

<table align="center">
  <tr>
    <th align="center">Cerrado · Hoy</th>
    <th align="center">Abierto · Hoy</th>
    <th align="center">Abierto · Detalle del hábito</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-foldable/today_light_closed.png" width="150" alt="Cerrado"></td>
    <td align="center"><img src="docs/media/android-foldable/today_light_open.png" width="320" alt="Abierto"></td>
    <td align="center"><img src="docs/media/android-foldable/habit_detail_light_open.png" width="320" alt="Abierto"></td>
  </tr>
</table>

Todas las capturas, por dispositivo y tema, están listadas en [docs/media](docs/media/README.es.md).

## Características

- **Hoy**: el progreso del día, los hábitos previstos, las tareas en el orden que elijas, la oferta nocturna de pasar lo pendiente a mañana y un repaso semanal.
- **Tareas**: prioridades, categorías, listas de verificación, fechas y horas, repetición, recordatorios, búsqueda y filtros, con deslizar para completar o eliminar y deshacer.
- **Hábitos**: días de la semana elegidos, contadores diarios, rachas, descansos y un calendario del historial para corregir cualquier día.
- **Estadísticas**: una puntuación semanal de momentum, tareas por día, un mapa de actividad, la constancia de los hábitos y logros celebrados al alcanzarlos.
- **Personalización**: tema claro, oscuro o del sistema, colores de acento, estilos de paleta, los colores del sistema y movimiento reducido.
- **Diseño adaptable**: barra inferior en teléfonos, riel desde 600 px y dos paneles desde 840 px, conservando el estado de cada pantalla cuando la ventana cambia de tamaño.
- **Tus datos**: guardados en el dispositivo, con exportación e importación en un archivo JSON y datos de ejemplo para probar la app.
- **Idiomas**: inglés, español, portugués y chino.
- **Accesibilidad**: etiquetas para lectores de pantalla, texto grande sin cortes y formas que nunca dependen solo del color.

## Plataformas

| Plataforma | Recordatorios | Datos |
| --- | --- | --- |
| Android | Sí | SQLite |
| iOS | Sí | SQLite |
| Web | No | Almacenamiento del navegador |
| macOS | No | SQLite |

## Tecnologías

- **Framework**: [Flutter](https://flutter.dev/) y [Dart](https://dart.dev/), con la versión fijada por [FVM](https://fvm.app/)
- **Interfaz**: [material_ui](https://pub.dev/packages/material_ui) y un sistema de diseño propio en `packages/app_ui`
- **Estado e inyección de dependencias**: [Riverpod](https://riverpod.dev/) 3 con generación de código
- **Rutas**: [go_router](https://pub.dev/packages/go_router) con rutas tipadas
- **Persistencia**: [drift](https://pub.dev/packages/drift) sobre SQLite y [shared_preferences](https://pub.dev/packages/shared_preferences)
- **Modelos**: [freezed](https://pub.dev/packages/freezed)
- **Recordatorios**: [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) y [permission_handler](https://pub.dev/packages/permission_handler)
- **Calidad**: [mocktail](https://pub.dev/packages/mocktail), pruebas golden y [very_good_analysis](https://pub.dev/packages/very_good_analysis)

## Arquitectura

La app está organizada por función (`lib/src/features/`: `today`, `tasks`, `habits`, `stats`, `achievements`, `reminders`, `backup`, `settings` y `splash`), cada una dividida en `data`, `domain` y `presentation`. Un dominio es Dart puro, y una función solo accede al dominio de otra; una prueba rompe el build cuando se viola alguna de estas reglas.

```
lib/src/
├── core/       lo que no pertenece a una sola función
└── features/   una carpeta por función
    └── <feature>/{data, domain, presentation}

packages/app_ui/   tokens, tema y componentes
```

El código transversal vive en `lib/src/core`, y el sistema de diseño en `packages/app_ui`, un paquete aparte que nunca importa la app. Las reglas de capas y las decisiones detrás de ellas están en [docs/architecture.es.md](docs/architecture.es.md).

## Primeros Pasos

Requisitos: [FVM](https://fvm.app/), que fija la versión del Flutter SDK que usa el proyecto, y Git. Todos los comandos de abajo usan `fvm flutter` en lugar de un `flutter` directo.

```sh
git clone https://github.com/dariomatias-dev/momentum_app.git
cd momentum_app
fvm install
fvm flutter pub get
```

Luego ejecuta la app en un dispositivo, un emulador, el navegador o la Mac:

```sh
fvm flutter run               # Android, iOS
fvm flutter run -d chrome     # web
fvm flutter run -d macos      # macOS
```

## Scripts

Los scripts auxiliares viven en `scripts/`, en el orden de uso: primero la calidad, después los medios de la documentación.

| Comando | Descripción |
| --- | --- |
| `scripts/verify.sh [--all \| --app \| --app-ui] [--skip-tests]` | Ejecuta lo que ejecuta la CI: regenera el código y las traducciones (y falla si lo que está en el commit estaba desactualizado), luego formato, análisis, pruebas y cobertura, en los paquetes con cambios. `--all` lo verifica todo. |
| `scripts/check_l10n.sh [arb-dir]` | Falla cuando los archivos ARB difieren en sus claves o una clave de la plantilla no tiene descripción. |
| `scripts/check_coverage.sh <lcov-file> <minimum>` | Falla cuando la cobertura de líneas queda por debajo del mínimo, sin contar el código generado. |
| `scripts/check_docs.sh` | Falla cuando a un documento le falta una sección en alguno de sus idiomas, nombra una ruta que no existe o lleva medios por encima de su límite de tamaño. |
| `scripts/media/capture_all.sh` | Enciende cada dispositivo, captura todas las imágenes y videos de la documentación y apaga los dispositivos. |
| `scripts/media/screenshots.sh [target...]` | Captura todas las pantallas en los destinos elegidos en `docs/media/<target>/`. |
| `scripts/media/record.sh [target...]` | Graba el recorrido por la app en los destinos elegidos y genera las vistas previas en GIF. |

## Pruebas

848 pruebas unitarias, de widgets y golden: 574 en la app y 274 en `packages/app_ui`. Viven en `test/`, reflejando `lib/src/`, y usan overrides de `ProviderContainer`, fakes y un reloj fijo, para que cada ejecución y cada golden sean iguales. Seis flujos en `integration_test/` manejan la app real en un dispositivo, desde el primer uso hasta las copias de seguridad y los recordatorios.

```sh
fvm flutter test                                                # la app
(cd packages/app_ui && fvm flutter test)                        # el sistema de diseño
fvm flutter test integration_test/*_flow_test.dart -d <device>  # los flujos, en un dispositivo
./scripts/verify.sh --all                                       # el mismo gate de la CI
```

El gate falla con código generado o traducciones desactualizados, formato, advertencias del analizador, pruebas que fallan y cobertura por debajo de estos mínimos:

| Alcance | Mínimo |
| --- | --- |
| App | 90% |
| `packages/app_ui` | 95% |
| Dominios de las funciones | 100% |

## Despliegue

Cada pull request y cada push a `main` ejecutan la pipeline de CI: el análisis de vulnerabilidades de las dependencias, la verificación de la documentación, el gate de calidad de la app y de `packages/app_ui`, los flujos en un emulador Android y el build de un APK de release. Cuando la CI pasa en `main`, la versión web se genera y se publica en GitHub Pages. Los detalles están en [docs/contributing.es.md](docs/contributing.es.md).

## Documentación

| Documento | Qué cubre |
| --- | --- |
| [Arquitectura](docs/architecture.es.md) | Organización, reglas de capas y la decisión detrás de cada subsistema |
| [Sistema de diseño](docs/design-system.es.md) | Tokens, formas, movimiento, temas y el diseño de ventanas grandes |
| [Catálogo de componentes](packages/app_ui/README.es.md) | Qué contiene `packages/app_ui`, y el límite que lo mantiene independiente de la app |
| [Rendimiento](docs/performance.es.md) | Cómo la app mantiene los cuadros a tiempo, y cómo se mide |
| [Dependencias](docs/dependencies.es.md) | Por qué están las dependencias menos obvias, y cómo actualizarlas |
| [Contribuir](docs/contributing.es.md) | Configuración, el gate local, qué verifica la CI y la convención de commits |
| [Política de seguridad](docs/security.es.md) | Cómo reportar una vulnerabilidad en privado, y qué está en el alcance |

## Contribuir

Las contribuciones son bienvenidas. Antes de abrir un pull request, ejecuta el gate local, que corre las mismas verificaciones que la CI:

```sh
./scripts/verify.sh
```

Consulta [docs/contributing.es.md](docs/contributing.es.md) para la configuración, la convención de commits y las reglas de ramas.

## Seguridad

¿Encontraste una vulnerabilidad? No abras una issue pública: sigue la [política de seguridad](docs/security.es.md).

## Licencia

Distribuido bajo la **Licencia MIT**. Consulta el archivo [LICENSE](LICENSE) para más información.

## Autor

Desarrollado por **Dário Matias Sales**:

- **Portafolio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **Email**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
