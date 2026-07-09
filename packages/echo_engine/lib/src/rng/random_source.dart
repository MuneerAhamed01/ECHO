/// Injectable randomness for deterministic engine simulation.
abstract class RandomSource {
  int nextInt(int max);

  double nextDouble();
}
