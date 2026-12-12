import 'dart:math' as math;

/// Number of angles every shape is sampled at.
///
/// All shapes share the same sampling, so any two can be morphed by
/// interpolating their radii index by index.
const int kShapeSamples = 180;

/// The expressive shape library.
///
/// Every shape is a radius function r(θ) sampled at [kShapeSamples] angles,
/// which powers the shape-morphing buttons, checkboxes, progress orbs and
/// loading indicator. The catalog is an original implementation inspired by
/// the Material 3 Expressive shape set (cookies, clovers, bursts), not a port
/// of the official library.
enum MShape {
  /// A circle.
  circle(_Spec(lobes: 0, amplitude: 0)),

  /// A square with slightly rounded corners.
  square(_Spec(lobes: 0, amplitude: 0, squareness: 4.2)),

  /// A squircle.
  softSquare(_Spec(lobes: 0, amplitude: 0, squareness: 3)),

  /// A rounded triangle pointing up.
  triangle(_Spec(lobes: 3, amplitude: 0.16, sharpness: 0.9, rotation: -90)),

  /// A rounded pentagon pointing up.
  pentagon(_Spec(lobes: 5, amplitude: 0.07, sharpness: 1.4, rotation: -90)),

  /// A rounded hexagonal gem.
  gem(_Spec(lobes: 6, amplitude: 0.06, sharpness: 1.6, rotation: -90)),

  /// A cookie with 4 lobes.
  cookie4(_Spec(lobes: 4, amplitude: 0.08, sharpness: 0.55, rotation: 45)),

  /// A cookie with 6 lobes.
  cookie6(_Spec(lobes: 6, amplitude: 0.07, sharpness: 0.55)),

  /// A cookie with 9 lobes.
  cookie9(_Spec(lobes: 9, amplitude: 0.055, sharpness: 0.6)),

  /// A cookie with 12 lobes.
  cookie12(_Spec(lobes: 12, amplitude: 0.045, sharpness: 0.6)),

  /// A clover with 4 leaves.
  clover4(_Spec(lobes: 4, amplitude: 0.2, sharpness: 0.45, rotation: 45)),

  /// A clover with 8 leaves.
  clover8(_Spec(lobes: 8, amplitude: 0.12, sharpness: 0.45)),

  /// A flower with 7 petals.
  flower(_Spec(lobes: 7, amplitude: 0.16, sharpness: 0.5, rotation: -90)),

  /// A sun with 8 short rays.
  sunny(_Spec(lobes: 8, amplitude: 0.06, sharpness: 1.5)),

  /// A burst with 12 pointy rays.
  burst(_Spec(lobes: 12, amplitude: 0.1, sharpness: 2.2)),

  /// A soft, puffy cloud.
  puffy(_Spec(lobes: 10, amplitude: 0.04, sharpness: 0.35, squareness: 2.6));

  new(this._spec);

  final _Spec _spec;

  /// Shapes that read well as a habit avatar.
  static const avatarShapes = <MShape>[
    cookie9,
    clover4,
    sunny,
    flower,
    cookie4,
    gem,
    pentagon,
    softSquare,
    burst,
    clover8,
    puffy,
    circle,
  ];

  /// Shape cycle of the loading indicator.
  static const loadingCycle = <MShape>[
    cookie9,
    pentagon,
    clover4,
    sunny,
    cookie4,
    flower,
    softSquare,
  ];

  /// The sampled radii, computed once and shared: the same list instance is
  /// returned on every call.
  List<double> get radii => _cache[this] ??= _spec.sample();

  static final Map<MShape, List<double>> _cache = {};

  /// Whether [radii] is one of the shared shape tables, compared by identity.
  ///
  /// A morph produces a fresh list each frame, which is never canonical.
  static bool isCanonical(List<double> radii) {
    for (final table in _cache.values) {
      if (identical(table, radii)) return true;
    }
    return false;
  }

  /// The shape called [name], or [fallback] when there is none, such as for
  /// data saved by a version with a shape that no longer exists.
  static MShape byName(String? name, {MShape fallback = MShape.cookie9}) =>
      MShape.values.firstWhere((s) => s.name == name, orElse: () => fallback);
}

class _Spec {
  const new({
    required this.lobes,
    required this.amplitude,
    this.sharpness = 1,
    this.squareness = 2,
    this.rotation = 0,
  });

  final int lobes;
  final double amplitude;

  /// Below 1, rounded lobes with pinched valleys (cookie); above 1, pointy
  /// (burst).
  final double sharpness;

  /// Super-ellipse exponent: 2 is a circle, larger is squarer.
  final double squareness;

  /// Rotation in degrees.
  final double rotation;

  List<double> sample() {
    final radii = List<double>.filled(kShapeSamples, 1);
    final rotationRadians = rotation * math.pi / 180;
    for (var i = 0; i < kShapeSamples; i++) {
      final theta = i / kShapeSamples * 2 * math.pi;
      final t = theta - rotationRadians;
      final c = math.cos(t).abs();
      final s = math.sin(t).abs();
      final p = squareness;
      final base = math.pow(math.pow(c, p) + math.pow(s, p), -1 / p).toDouble();
      var wave = 0.0;
      if (lobes > 0) {
        final u = (math.cos(lobes * t) + 1) / 2;
        wave = 2 * math.pow(u, sharpness).toDouble() - 1;
      }
      radii[i] = base * (1 + amplitude * wave);
    }
    // Normalize so the shape touches its bounding box (|x| or |y| == 1).
    var maxExtent = 0.0;
    for (var i = 0; i < kShapeSamples; i++) {
      final theta = i / kShapeSamples * 2 * math.pi;
      maxExtent = math.max(
        maxExtent,
        math.max(
          (radii[i] * math.cos(theta)).abs(),
          (radii[i] * math.sin(theta)).abs(),
        ),
      );
    }
    return List<double>.unmodifiable([for (final r in radii) r / maxExtent]);
  }
}

/// Interpolates two radius tables at [t], for morphing between shapes.
///
/// Returns [a] or [b] themselves at the ends, so a finished morph is
/// canonical again and its path can be cached.
List<double> lerpRadii(List<double> a, List<double> b, double t) {
  if (identical(a, b) || t == 0) return a;
  if (t == 1) return b;
  return List<double>.generate(
    kShapeSamples,
    (i) => a[i] + (b[i] - a[i]) * t,
    growable: false,
  );
}
