import 'dart:math';

import 'random_source.dart';

/// Deterministic [RandomSource] backed by [Random].
class SeededRandom implements RandomSource {
  SeededRandom(int seed) : _random = Random(seed);

  final Random _random;

  @override
  int nextInt(int max) {
    if (max <= 0) {
      throw ArgumentError.value(max, 'max', 'Must be positive');
    }
    return _random.nextInt(max);
  }

  @override
  double nextDouble() => _random.nextDouble();
}
