# Notas sobre dependencias

<p align="center">
<a href="dependencies.md">English</a> · <strong>Español</strong> · <a href="dependencies.pt-BR.md">Português (BR)</a>
</p>

Las versiones de `pubspec.yaml` son rangos con acento circunflejo; los lockfiles versionados deciden lo que se compila. Aquí solo aparece lo que merece una nota.

## Flutter 3.50.1

Fijado en `.fvmrc`, para que las ejecuciones locales y la CI usen el mismo SDK.

## `material_ui`

Material viene de este paquete, porque la biblioteca incluida en el SDK está obsoleta.

## `intl`

Su versión la dicta `flutter_localizations`.

## `sqlite3`

La versión 3 incluye los binarios nativos de SQLite, así que `sqlite3_flutter_libs` no hace falta.

## SQLite en la web

El navegador no tiene SQLite nativo, así que `web/` incluye `sqlite3.wasm`, de las publicaciones de `sqlite3`, y `drift_worker.js`, de las de `drift`. Cada uno debe coincidir con la versión de `pubspec.lock`: cámbialos al actualizar cualquiera de los dos paquetes.

## `json_annotation`

Requerido directamente, porque el código de serialización generado usa sus tipos.

## Dobles de prueba

`fake_async` controla los temporizadores. `file_picker_platform_interface` y `shared_preferences_platform_interface` sustituyen al selector de archivos y a las preferencias.

## Compilación Android

Gradle 9.5.0, plugin de Android para Gradle 9.3.1 y Kotlin 2.4.20. La app compila contra el SDK 37, que necesitan los plugins de notificaciones y permisos, y aplica desugaring a la biblioteca de tiempo de Java que usan en sistemas antiguos.

## Buscar actualizaciones

Las actualizaciones se hacen a mano:

```sh
fvm flutter pub outdated
```
