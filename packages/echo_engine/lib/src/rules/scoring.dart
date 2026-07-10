/// Points awarded for clearing a single match run (before combo multiplier).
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

/// Combo multiplier for cascade step (1-based).
///
/// Formula (MR-001): `1.0 + 0.25 × (cascadeStep - 1)`, capped at 3.0.
double comboMultiplierForStep(int cascadeStep) {
  if (cascadeStep < 1) {
    return 1.0;
  }
  final multiplier = 1.0 + (0.25 * (cascadeStep - 1));
  return multiplier > 3.0 ? 3.0 : multiplier;
}

/// Points for a match at a given cascade step (rounded).
int scoreForMatchWithCombo(int matchSize, int cascadeStep) {
  final base = scoreForMatch(matchSize);
  if (base == 0) {
    return 0;
  }
  return (base * comboMultiplierForStep(cascadeStep)).round();
}
