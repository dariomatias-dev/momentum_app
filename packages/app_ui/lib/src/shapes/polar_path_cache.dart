import 'dart:math' as math;

import 'package:app_ui/src/shapes/m_shape.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

// Unit-circle tables: building a path needs no trigonometry per frame.
final List<double> _cos = List<double>.generate(
  kShapeSamples,
  (i) => math.cos(i / kShapeSamples * 2 * math.pi),
  growable: false,
);
final List<double> _sin = List<double>.generate(
  kShapeSamples,
  (i) => math.sin(i / kShapeSamples * 2 * math.pi),
  growable: false,
);

/// Most canonical paths kept at once.
const int kPolarPathCacheSize = 128;

// Paths of canonical (non-morphing) shapes are reused across paints, least
// recently used evicted first. A morph's radii are a fresh list each frame
// and never cached.
final Map<(Object, Rect, double), Path> _cache = {};

/// The closed path of [radii] stretched to fill [rect], turned by [rotation]
/// radians.
Path polarPath(Rect rect, List<double> radii, {double rotation = 0}) {
  final canonical = MShape.isCanonical(radii);
  final key = (radii, rect, rotation);
  if (canonical) {
    final hit = _cache.remove(key);
    if (hit != null) return _cache[key] = hit;
  }

  final path = Path();
  final cx = rect.center.dx;
  final cy = rect.center.dy;
  final hw = rect.width / 2;
  final hh = rect.height / 2;
  final cr = math.cos(rotation);
  final sr = math.sin(rotation);
  for (var i = 0; i < kShapeSamples; i++) {
    // cos/sin(θ + rotation) through the angle-sum identities.
    final c = _cos[i] * cr - _sin[i] * sr;
    final s = _sin[i] * cr + _cos[i] * sr;
    final x = cx + hw * radii[i] * c;
    final y = cy + hh * radii[i] * s;
    if (i == 0) {
      path.moveTo(x, y);
    } else {
      path.lineTo(x, y);
    }
  }
  path.close();

  if (canonical) {
    if (_cache.length >= kPolarPathCacheSize) _cache.remove(_cache.keys.first);
    _cache[key] = path;
  }
  return path;
}

/// Number of paths currently cached.
@visibleForTesting
int get debugPolarPathCacheLength => _cache.length;

/// Whether the path of [radii] in [rect] is cached.
@visibleForTesting
bool debugPolarPathCached(
  Rect rect,
  List<double> radii, {
  double rotation = 0,
}) => _cache.containsKey((radii, rect, rotation));

/// Empties the path cache.
@visibleForTesting
void debugClearPolarPathCache() => _cache.clear();
