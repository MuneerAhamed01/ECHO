import '../actions/player_action.dart';
import '../core/coordinate.dart';
import '../core/piece.dart';
import '../core/piece_color.dart';
import '../events/engine_event.dart';
import '../levels/level_definition.dart';
import '../rng/board_generator.dart';
import '../rng/random_source.dart';
import '../state/game_state.dart';
import 'rules_pipeline.dart';
import 'swap_validator.dart';

/// Result of attempting to apply an action to the board.
class ActionApplyResult {
  const ActionApplyResult._({
    required this.applied,
    this.state,
    this.reason,
    this.rulesResult,
  });

  const ActionApplyResult.applied({
    required GameState state,
    required RulesResult rulesResult,
  }) : this._(applied: true, state: state, rulesResult: rulesResult);

  const ActionApplyResult.rejected(EchoSkipReason reason)
      : this._(applied: false, reason: reason);

  final bool applied;
  final GameState? state;
  final EchoSkipReason? reason;
  final RulesResult? rulesResult;
}

/// Applies player actions to game state using match-3 rules.
class ActionApplier {
  const ActionApplier({
    required this.level,
    required this.random,
  });

  final LevelDefinition level;
  final RandomSource random;

  ActionApplyResult apply({
    required GameState state,
    required PlayerAction action,
    required bool consumeMove,
  }) {
    return switch (action) {
      SwapAction(:final from, :final to) => _applySwap(
          state: state,
          from: from,
          to: to,
          consumeMove: consumeMove,
        ),
      TapAction(:final position) => _applyTap(
          state: state,
          position: position,
          consumeMove: consumeMove,
        ),
      ShuffleAction() => _applyShuffle(
          state: state,
          consumeMove: consumeMove,
        ),
      ExtraMoveAction() => _applyExtraMove(state: state),
    };
  }

  ActionApplyResult _applySwap({
    required GameState state,
    required Coordinate from,
    required Coordinate to,
    required bool consumeMove,
  }) {
    if (!state.board.isInBounds(from) || !state.board.isInBounds(to)) {
      return const ActionApplyResult.rejected(EchoSkipReason.outOfBounds);
    }

    if (!state.board.areAdjacent(from, to)) {
      return const ActionApplyResult.rejected(EchoSkipReason.notAdjacent);
    }

    if (!isValidSwap(state.board, from, to)) {
      return const ActionApplyResult.rejected(EchoSkipReason.noMatchCreated);
    }

    final swapped = state.board.withSwapped(from, to);
    final rules = resolveBoard(
      swapped,
      pieceColorsForCount(level.pieceColorCount),
      random,
    );

    return ActionApplyResult.applied(
      state: _mergeRules(state, rules, consumeMove: consumeMove),
      rulesResult: rules,
    );
  }

  ActionApplyResult _applyTap({
    required GameState state,
    required Coordinate position,
    required bool consumeMove,
  }) {
    if (!state.board.isInBounds(position)) {
      return const ActionApplyResult.rejected(EchoSkipReason.outOfBounds);
    }

    final cell = state.board.cellAt(position);
    final piece = cell.piece;

    if (piece != null && piece.kind != PieceKind.normal) {
      final rules = activateSpecial(
        state.board,
        position,
        pieceColorsForCount(level.pieceColorCount),
        random,
      );
      return ActionApplyResult.applied(
        state: _mergeRules(state, rules, consumeMove: consumeMove),
        rulesResult: rules,
      );
    }

    // Hammer: clear one piece and/or damage obstacle.
    if (piece == null && cell.obstacle == null) {
      return const ActionApplyResult.rejected(EchoSkipReason.invalidAction);
    }

    var board = state.board;
    final collected = <PieceColor, int>{};
    final obstaclesCleared = <String, int>{};

    if (piece != null) {
      collected[piece.color] = 1;
      board = board.withCell(position, cell.withPiece(null));
    }

    final afterClear = board.cellAt(position);
    if (afterClear.obstacle != null) {
      final next = afterClear.obstacle!.damaged();
      if (next == null) {
        obstaclesCleared[afterClear.obstacle!.type.name] = 1;
      }
      board = board.withCell(position, afterClear.withObstacle(next));
    }

    final cascade = resolveBoard(
      board,
      pieceColorsForCount(level.pieceColorCount),
      random,
    );

    final rules = RulesResult(
      board: cascade.board,
      scoreDelta: 50 + cascade.scoreDelta,
      clearedCoordinates: [position, ...cascade.clearedCoordinates],
      cascadeCount: cascade.cascadeCount,
      scoreSteps: cascade.scoreSteps,
      collectedByColor: {
        ...collected,
        for (final e in cascade.collectedByColor.entries)
          e.key: (collected[e.key] ?? 0) + e.value,
      },
      obstaclesCleared: {
        ...obstaclesCleared,
        for (final e in cascade.obstaclesCleared.entries)
          e.key: (obstaclesCleared[e.key] ?? 0) + e.value,
      },
    );

    return ActionApplyResult.applied(
      state: _mergeRules(state, rules, consumeMove: consumeMove),
      rulesResult: rules,
    );
  }

  ActionApplyResult _applyShuffle({
    required GameState state,
    required bool consumeMove,
  }) {
    final generator = BoardGenerator(random);
    final board = generator.generateInitial(
      rows: state.board.rows,
      cols: state.board.cols,
      colors: pieceColorsForCount(level.pieceColorCount),
    );
    final rules = RulesResult(
      board: board,
      scoreDelta: 0,
      clearedCoordinates: const [],
      cascadeCount: 0,
    );
    return ActionApplyResult.applied(
      state: _mergeRules(state, rules, consumeMove: consumeMove),
      rulesResult: rules,
    );
  }

  ActionApplyResult _applyExtraMove({required GameState state}) {
    final emptyRules = RulesResult(
      board: state.board,
      scoreDelta: 0,
      clearedCoordinates: const [],
      cascadeCount: 0,
    );
    return ActionApplyResult.applied(
      state: state.copyWith(movesRemaining: state.movesRemaining + 1),
      rulesResult: emptyRules,
    );
  }

  GameState _mergeRules(
    GameState state,
    RulesResult rules, {
    required bool consumeMove,
  }) {
    final collected = Map<PieceColor, int>.from(state.collectedByColor);
    for (final entry in rules.collectedByColor.entries) {
      collected[entry.key] = (collected[entry.key] ?? 0) + entry.value;
    }
    final obstacles = Map<String, int>.from(state.obstaclesCleared);
    for (final entry in rules.obstaclesCleared.entries) {
      obstacles[entry.key] = (obstacles[entry.key] ?? 0) + entry.value;
    }

    return state.copyWith(
      board: rules.board,
      score: state.score + rules.scoreDelta,
      movesRemaining:
          consumeMove ? state.movesRemaining - 1 : state.movesRemaining,
      comboMultiplierStep: rules.cascadeCount,
      highestComboThisMove: rules.cascadeCount,
      collectedByColor: collected,
      obstaclesCleared: obstacles,
    );
  }
}
