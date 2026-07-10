import '../core/board.dart';
import '../core/coordinate.dart';
import '../core/piece.dart';
import 'match_detector.dart';

/// Special tile to place after a match clear.
class PendingSpecial {
  const PendingSpecial({
    required this.at,
    required this.piece,
  });

  final Coordinate at;
  final Piece piece;
}

/// Computes specials from match-4/5 and L/T shapes (MR-007).
List<PendingSpecial> computeSpecialsFromRuns(
  Board board,
  List<MatchRun> runs,
) {
  final pending = <PendingSpecial>[];
  final usedAnchors = <Coordinate>{};

  for (final run in runs) {
    if (run.size < 4 && !_isPartOfLT(run, runs)) {
      continue;
    }

    final color = board.cellAt(run.cells.first).piece?.color;
    if (color == null) {
      continue;
    }

    final anchor = run.cells[run.cells.length ~/ 2];
    if (usedAnchors.contains(anchor)) {
      continue;
    }

    final kind = _kindForRun(run, runs);
    if (kind == PieceKind.normal) {
      continue;
    }

    usedAnchors.add(anchor);
    pending.add(
      PendingSpecial(
        at: anchor,
        piece: Piece(color: color, kind: kind),
      ),
    );
  }

  return pending;
}

Board placePendingSpecials(Board board, List<PendingSpecial> specials) {
  var updated = board;
  for (final special in specials) {
    final cell = updated.cellAt(special.at);
    updated = updated.withCell(
      special.at,
      cell.withPiece(special.piece),
    );
  }
  return updated;
}

PieceKind _kindForRun(MatchRun run, List<MatchRun> allRuns) {
  final hasOverlap = allRuns.any(
    (other) =>
        !identical(other, run) &&
        other.cells.any(run.cells.contains),
  );
  if (hasOverlap) {
    return PieceKind.cross;
  }
  if (run.size >= 5) {
    return PieceKind.bomb;
  }
  if (run.size == 4) {
    return _isHorizontal(run) ? PieceKind.lineRow : PieceKind.lineCol;
  }
  return PieceKind.normal;
}

bool _isPartOfLT(MatchRun run, List<MatchRun> allRuns) {
  return allRuns.any(
    (other) =>
        !identical(other, run) &&
        other.cells.any(run.cells.contains),
  );
}

bool _isHorizontal(MatchRun run) {
  if (run.cells.length < 2) {
    return true;
  }
  return run.cells.first.row == run.cells[1].row;
}
