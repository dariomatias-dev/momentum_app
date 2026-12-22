# Contribuir

<p align="center">
<a href="contributing.md">English</a> · <strong>Español</strong> · <a href="contributing.pt-BR.md">Português (BR)</a>
</p>

## Preparación

La versión de Flutter está fijada en `.fvmrc` y cada comando se ejecuta mediante FVM.

```sh
fvm install
fvm flutter pub get
fvm dart run build_runner build
fvm flutter gen-l10n
fvm flutter run
```

Los archivos generados se versionan. Ejecuta de nuevo los generadores tras cambiar una clase anotada o un archivo ARB.

Quien mantiene el proyecto activa los hooks de Git una vez:

```sh
git config core.hooksPath .githooks
```

## Antes de abrir un pull request

```sh
./scripts/verify.sh        # what changed
./scripts/verify.sh --all  # everything
```

La puerta falla si la regeneración cambia un archivo, y luego revisa formato, análisis, pruebas y cobertura. `./scripts/verify.sh --app` y `--app-ui` revisan un solo paquete.

Las pruebas de capturas llevan la etiqueta `golden`. Actualiza una con `fvm flutter test <file> --update-goldens` y revisa la imagen antes de versionarla. Las capturas pintan cada texto e icono como un bloque de su color, así salen iguales en macOS y Linux; los glifos reales se verifican en la comparación con las imágenes de referencia. Los flujos en un dispositivo no forman parte de la puerta:

```sh
fvm flutter test integration_test/*_flow_test.dart -d <device>
```

## Web

`fvm flutter run -d chrome` ejecuta la app en un navegador y `fvm flutter build web` la compila en `build/web/`. El navegador no dispara recordatorios, así que allí la app no los ofrece.

## macOS

`fvm flutter run -d macos` ejecuta la app en el Mac y `fvm flutter build macos` la compila. Necesita Xcode. Como en la web, no ofrece recordatorios.

## Capturas y videos

`./scripts/media/devices.sh` crea e inicia los dispositivos Android e iOS de los medios, y `./scripts/media/devices.sh down` los apaga. Necesita las herramientas de línea de comandos de Android y Xcode. Luego `./scripts/media/screenshots.sh` captura en ellos cada pantalla en `docs/media/`. `./scripts/media/record.sh` graba un recorrido por la app en el teléfono y en el plegable: las vistas previas en GIF van allí y los MP4 a `build/media/`. Necesita `ffmpeg`. `./scripts/media/capture_all.sh` ejecuta ambos y [el índice de medios](media/README.es.md) lista el resultado.

## Cambios

- Escribe la prueba en la carpeta de `test/` que refleja el archivo y luego el código.
- El texto visible va en los cuatro archivos ARB de `lib/l10n/`.
- La documentación va en inglés, español y portugués, con las mismas secciones.
- Los commits siguen Conventional Commits: un tipo, un alcance opcional, un asunto en minúsculas e imperativo de hasta 72 caracteres y líneas de cuerpo de hasta 80.

## Qué revisa la CI

El flujo se ejecuta en pull requests y en pushes a `main`.

| Trabajo | Qué hace |
| --- | --- |
| Vulnerabilities | revisa ambos lockfiles contra la base OSV |
| Documentation | enlaces relativos, secciones en los tres idiomas, rutas citadas y tamaño de los medios |
| momentum | la puerta de la app, con cobertura a Codecov |
| packages/app_ui | la puerta del sistema de diseño |
| Integration | los flujos de dispositivo en un emulador Android |
| Performance | tiempos de fotograma, solo a mano |
| Build APK | compila y conserva un APK de release |

El hook `pre-push` ejecuta la puerta completa. En macOS, donde hay imágenes de referencia instaladas, también compara las pantallas con ellas.

Cuando la CI pasa en `main`, `pages.yaml` publica la versión web en GitHub Pages. El repositorio debe tener Pages configurado para desplegar desde GitHub Actions.

## Trabajar con un agente de IA

`CLAUDE.md` contiene las reglas que un agente sigue aquí. Los agentes no ejecutan comandos de Git que escriben; los commits son de quien mantiene el proyecto.
