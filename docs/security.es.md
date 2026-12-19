# Política de seguridad

<p align="center">
<a href="security.md">English</a> · <strong>Español</strong> · <a href="security.pt-BR.md">Português (BR)</a>
</p>

## Versiones con soporte

La única versión con soporte es la rama `main` actual. Las correcciones se aplican allí y no se trasladan a versiones anteriores.

## Reportar una vulnerabilidad

Por favor, no abras un issue público. Repórtala en privado [en GitHub](https://github.com/dariomatias-dev/momentum_app/security/advisories/new), con:

- cuál es el problema y qué permite;
- los pasos para reproducirlo;
- el commit desde el que compilaste y el sistema en que probaste.

Es un proyecto de código abierto de una sola persona, sin plazo formal de respuesta. Todo reporte se lee y se responde.

## Datos y permisos

La app no tiene cuenta ni servidor, y su compilación de release no pide acceso a la red, algo que vigila `test/security/android_permissions_test.dart`. Las tareas y los hábitos se guardan en una base local, sin cifrar, y los ajustes en las preferencias de la plataforma. La copia de seguridad del sistema operativo puede incluirlos.

En Android pide enviar notificaciones y volver a programarlas tras un reinicio, y usa la vibración.

## Alcance

Los problemas relevantes son locales: cómo se trata una copia importada y cómo se guardan los datos. Un archivo de copia tiene tamaño limitado y se verifica entero antes de reemplazar nada. La copia que exportas es un archivo en texto plano: guárdala donde solo tú puedas leerla.
