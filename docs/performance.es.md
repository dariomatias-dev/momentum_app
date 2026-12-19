# Rendimiento

<p align="center">
<a href="performance.md">English</a> · <strong>Español</strong> · <a href="performance.pt-BR.md">Português (BR)</a>
</p>

El objetivo son fotogramas fluidos a 60 y 120 Hz, y ningún trabajo mientras nada cambia en pantalla.

## Reglas

1. **Derivar una vez.** Estadísticas, agrupaciones y ordenamientos son providers, recalculados solo cuando cambian sus datos.
2. **Reconstruir poco.** Un widget observa solo lo que muestra, con `select` cuando necesita una parte, lo más abajo posible del árbol.
3. **Ninguna animación ociosa.** Un ticker activo obliga a un fotograma en cada refresco. Los bucles paran cuando no hay nada que mostrar y con movimiento reducido.
4. **Aislar lo que repinta.** Ondas, gráficos, calendario, formas giratorias y el fondo del héroe van detrás de un `RepaintBoundary`.
5. **Formas baratas.** Los trazos de las formas en reposo se cachean, hasta `kPolarPathCacheSize`. Las formas en plena transformación no, porque cada fotograma es nuevo.
6. **Escrituras fuera del fotograma.** El estado cambia al instante y el disco se escribe por detrás.
7. **Las pantallas siguen vivas.** Las cuatro pestañas conservan su estado en un paginador, y solo la barra de navegación sigue su posición.
8. **Sin espera forzada al abrir.** La animación de apertura corre mientras cargan los datos, y se omite con movimiento reducido.
9. **Tema listo antes del primer fotograma.** Primero se leen los ajustes y el acento del sistema, con 300 ms como máximo para el acento. Esquemas y temas se cachean.
10. **Las listas largas se construyen bajo demanda**, con los constructores builder.

## Cómo medir

Nunca midas una compilación debug. `integration_test/perf_test.dart` desplaza 500 tareas, cambia de pestaña y marca un hábito, y falla cuando el percentil 90 de build o raster pasa de 16 ms:

```sh
fvm flutter drive --profile --no-dds \
  --driver test_driver/perf_driver.dart \
  --target integration_test/perf_test.dart
```

Los tiempos van a `build/perf_report.json` cuando la ejecución pasa, y al registro en todos los casos. Mide en un dispositivo físico: los tiempos de raster de un emulador varían demasiado para juzgar. La misma ejecución está disponible a mano en la CI.

En DevTools, la vista de rendimiento muestra los fotogramas fuera de presupuesto, el seguimiento de reconstrucciones muestra qué se reconstruye y el resaltado de repintado muestra qué se repinta.

## Antes de abrir un pull request

- Ninguna animación repetida sin condición de parada.
- Las derivaciones nuevas van en un provider, no en `build`.
- Las listas largas usan builders.
- `./scripts/verify.sh` pasa.
