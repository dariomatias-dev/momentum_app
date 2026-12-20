# Momentum

<p align="center">
<a href="README.md">English</a> · <strong>Español</strong> · <a href="README.pt-BR.md">Português (BR)</a>
</p>

[![CI](https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml/badge.svg)](https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml)
[![codecov](https://codecov.io/gh/dariomatias-dev/momentum_app/graph/badge.svg)](https://codecov.io/gh/dariomatias-dev/momentum_app)
![Flutter 3.50.1](https://img.shields.io/badge/Flutter-3.50.1-02569B?logo=flutter)
![Dart 3.14](https://img.shields.io/badge/Dart-%5E3.14-0175C2?logo=dart)
![Material 3 Expressive](https://img.shields.io/badge/Material%203-Expressive-0B57D0)
[![Licencia MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Tareas, hábitos y tu ritmo semanal en una app sin conexión, hecha para mostrar lo que Material 3 Expressive puede hacer en Flutter: transformación de formas, animaciones con resortes, color dinámico y diseños que se adaptan del teléfono al escritorio.

**[Pruébala en el navegador](https://dariomatias-dev.github.io/momentum_app/)**

## Contenido

- [Vista previa](#vista-previa)
- [Funciones](#funciones)
- [Plataformas](#plataformas)
- [Tecnologías](#tecnologías)
- [Arquitectura](#arquitectura)
- [Primeros pasos](#primeros-pasos)
- [Pruebas](#pruebas)
- [Documentación](#documentación)
- [Licencia](#licencia)
- [Autor](#autor)

## Vista previa

<p align="center">
<img src="docs/media/android-phone/tour.gif" width="300" alt="Un recorrido por la app en un teléfono">
<img src="docs/media/android-foldable/fold.gif" width="330" alt="La app al desplegar y plegar un plegable">
</p>

### Teléfono Android

<p align="center">
<img src="docs/media/android-phone/today_light.png" width="200" alt="Hoy">
<img src="docs/media/android-phone/habit_detail_light.png" width="200" alt="Detalle del hábito">
<img src="docs/media/android-phone/stats_dark.png" width="200" alt="Estadísticas">
<img src="docs/media/android-phone/settings_dark.png" width="200" alt="Ajustes">
</p>

### iPhone

<p align="center">
<img src="docs/media/ios-phone/today_dark.png" width="200" alt="Hoy">
<img src="docs/media/ios-phone/tasks_light.png" width="200" alt="Tareas">
<img src="docs/media/ios-phone/habits_light.png" width="200" alt="Hábitos">
<img src="docs/media/ios-phone/stats_light.png" width="200" alt="Estadísticas">
</p>

### Tabletas

<p align="center">
<img src="docs/media/android-tablet/today_light.png" width="280" alt="Hoy">
<img src="docs/media/android-tablet/habit_detail_light.png" width="280" alt="Detalle del hábito">
<img src="docs/media/android-tablet/stats_light.png" width="280" alt="Estadísticas">
</p>

<p align="center">
<img src="docs/media/ios-tablet/today_light.png" width="280" alt="Hoy">
<img src="docs/media/ios-tablet/habit_detail_light.png" width="280" alt="Detalle del hábito">
<img src="docs/media/ios-tablet/stats_light.png" width="280" alt="Estadísticas">
</p>

### Plegable

<p align="center">
<img src="docs/media/android-foldable/today_light_closed.png" width="200" alt="Plegable cerrado">
<img src="docs/media/android-foldable/today_light_open.png" width="420" alt="Plegable abierto">
</p>

## Funciones

- **Hoy:** progreso del día, hábitos, tareas pendientes y un repaso semanal.
- **Tareas:** prioridades, categorías, listas de verificación, repetición, búsqueda y filtros.
- **Hábitos:** días de la semana, contadores, rachas, descansos y un calendario del historial.
- **Estadísticas:** una puntuación semanal, gráficos, constancia de los hábitos y logros.
- **Personalización:** temas claro y oscuro, colores de acento, estilos de paleta, colores del sistema y movimiento reducido.
- **Tus datos:** guardados en el dispositivo, con exportación e importación en un archivo JSON.
- **Idiomas:** inglés, español, portugués y chino.

## Plataformas

| Plataforma | Recordatorios | Datos |
| --- | --- | --- |
| Android | Sí | SQLite |
| iOS | Sí | SQLite |
| Web | No | Almacenamiento del navegador |
| macOS | No | SQLite |

## Tecnologías

| Área | Elección |
| --- | --- |
| Interfaz | `material_ui`, sistema de diseño en `packages/app_ui` |
| Estado | Riverpod 3 |
| Navegación | go_router |
| Persistencia | drift, shared_preferences |
| Modelos | freezed |
| Herramientas | FVM, build_runner, very_good_analysis |

## Arquitectura

Cada función es una porción vertical cuyo dominio es Dart puro, y una función solo ve el dominio de otra. Una prueba hace cumplir las reglas. Detalles en [Arquitectura](docs/architecture.es.md).

```
lib/src/
├── core/       lo que no pertenece a una sola función
└── features/   una carpeta por función
    └── <feature>/{data, domain, presentation}

packages/app_ui/   tokens, tema y componentes
```

## Primeros pasos

La versión de Flutter está fijada en `.fvmrc` y todos los comandos pasan por [FVM](https://fvm.app).

```sh
fvm install
fvm flutter pub get
fvm flutter run               # Android, iOS
fvm flutter run -d chrome     # web
fvm flutter run -d macos      # macOS
```

## Pruebas

847 pruebas unitarias, de widgets y golden: 573 en la app y 274 en el sistema de diseño, además de los flujos en un dispositivo. La verificación de calidad falla por debajo de estos mínimos de cobertura:

| Alcance | Mínimo |
| --- | --- |
| App | 90% |
| `app_ui` | 95% |
| Dominios de las funciones | 100% |

```sh
./scripts/verify.sh --all
```

## Documentación

- [Arquitectura](docs/architecture.es.md)
- [Sistema de diseño](docs/design-system.es.md)
- [Rendimiento](docs/performance.es.md)
- [Cómo contribuir](docs/contributing.es.md)
- [Seguridad](docs/security.es.md)
- [Dependencias](docs/dependencies.es.md)
- [Catálogo de componentes](packages/app_ui/README.es.md)

## Licencia

Distribuido bajo la **licencia MIT**. Consulta [LICENSE](LICENSE).

## Autor

[dariomatias-dev](https://github.com/dariomatias-dev)
