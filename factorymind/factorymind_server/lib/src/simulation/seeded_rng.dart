import 'dart:math' as math;

/// Deterministic seeded PRNG (Mulberry32) so simulations, counterfactuals,
/// and benchmark runs are 100% reproducible given the same seed.
class SeededRng {
  int _state;

  SeededRng(int seed) : _state = seed & 0xFFFFFFFF;

  /// Returns a uniform double in [0, 1).
  double nextDouble() {
    _state = (_state + 0x6D2B79F5) & 0xFFFFFFFF;
    var t = _state;
    t = _imul(t ^ (t >>> 15), t | 1);
    t = (t ^ (t + _imul(t ^ (t >>> 7), t | 61))) & 0xFFFFFFFF;
    final result = (t ^ (t >>> 14)) & 0xFFFFFFFF;
    return result / 4294967296.0;
  }

  /// Returns a zero-mean Gaussian sample via Box-Muller transform.
  double nextGaussian() {
    final u1 = math.max(1e-7, nextDouble());
    final u2 = nextDouble();
    return math.sqrt(-2.0 * math.log(u1)) * math.cos(2.0 * math.pi * u2);
  }

  /// Returns a double in [min, max).
  double range(double min, double max) => min + (max - min) * nextDouble();

  /// Returns an integer in [min, maxInclusive].
  int nextInt(int min, int maxInclusive) {
    if (maxInclusive <= min) return min;
    return min + (nextDouble() * (maxInclusive - min + 1)).floor();
  }

  static int _imul(int a, int b) {
    final aHi = (a >>> 16) & 0xFFFF;
    final aLo = a & 0xFFFF;
    final bHi = (b >>> 16) & 0xFFFF;
    final bLo = b & 0xFFFF;
    return ((aLo * bLo) + (((aHi * bLo + aLo * bHi) << 16) & 0xFFFFFFFF)) &
        0xFFFFFFFF;
  }
}
