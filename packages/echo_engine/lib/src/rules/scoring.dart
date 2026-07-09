/// Points awarded for clearing a single match run.
int scoreForMatch(int matchSize) {
  if (matchSize < 3) {
    return 0;
  }
  if (matchSize == 3) {
    return 100;
  }
  if (matchSize == 4) {
    return 200;
  }
  return 300 + (50 * (matchSize - 5));
}
