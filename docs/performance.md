# Performance

<p align="center">
<strong>English</strong> · <a href="performance.es.md">Español</a> · <a href="performance.pt-BR.md">Português (BR)</a>
</p>

The target is smooth frames at 60 and 120 Hz, and no work while nothing on screen changes.

## Rules

1. **Derive once.** Statistics, grouping and ordering are providers, computed again only when their data changes.
2. **Rebuild little.** A widget watches only what it shows, with `select` when it needs one part, as low in the tree as it can.
3. **No idle animation.** A running ticker forces a frame at every refresh. Loops stop when there is nothing to show and when motion is reduced.
4. **Isolate what repaints.** Waves, charts, the calendar, spinning shapes and the backdrop of the hero sit behind a `RepaintBoundary`.
5. **Cheap shapes.** Paths of the resting shapes are cached, up to `kPolarPathCacheSize`. Shapes in the middle of a morph are not, since every frame is new.
6. **Writes outside the frame.** The state changes at once and the disk is written behind.
7. **Screens stay alive.** The four tabs keep their state in a pager, and only the navigation bar follows its position.
8. **No forced wait at launch.** The opening animation runs while the data loads, and is skipped with reduced motion.
9. **Theme ready before the first frame.** Settings and the system accent are read first, with 300 ms at most for the accent. Schemes and themes are cached.
10. **Long lists build lazily**, with the builder constructors.

## How to measure

Never measure a debug build. `integration_test/perf_test.dart` scrolls 500 tasks, switches tabs and checks a habit, and fails when the 90th percentile of build or raster passes 16 ms:

```sh
fvm flutter drive --profile --no-dds \
  --driver test_driver/perf_driver.dart \
  --target integration_test/perf_test.dart
```

The timings go to `build/perf_report.json` when the run passes, and to the log in every case. Measure on a physical device: the raster times of an emulator vary too much to judge by. The same run is available by hand in the CI.

In DevTools, the performance view shows frames over budget, widget rebuild tracking shows what rebuilds, and repaint highlighting shows what repaints.

## Before opening a pull request

- No repeating animation without a condition to stop.
- New derivations in a provider, not in `build`.
- Long lists use builders.
- `./scripts/verify.sh` passes.
