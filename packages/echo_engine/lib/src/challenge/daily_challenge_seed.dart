/// Deterministic daily challenge seed (RFC-008, MR-010 UTC date).
class DailyChallengeSeed {
  const DailyChallengeSeed._();

  /// Hash of `YYYY-MM-DD` (UTC) into a positive int seed.
  static int fromUtcDate(DateTime utc) {
    final date = DateTime.utc(utc.year, utc.month, utc.day);
    final key =
        '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    return hashDateString(key);
  }

  static int hashDateString(String yyyyMmDd) {
    var hash = 0;
    for (var i = 0; i < yyyyMmDd.length; i++) {
      hash = 0x1fffffff & (hash + yyyyMmDd.codeUnitAt(i));
      hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
      hash ^= hash >> 6;
    }
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    hash ^= hash >> 11;
    hash = 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
    return hash.abs() == 0 ? 1 : hash.abs();
  }
}
