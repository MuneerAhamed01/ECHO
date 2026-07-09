import '../actions/player_action.dart';
import '../core/board.dart';
import '../core/coordinate.dart';
import '../core/piece_color.dart';
import '../events/engine_event.dart';
import '../levels/level_definition.dart';
import '../rng/random_source.dart';
import '../state/game_phase.dart';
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
      TapAction() => const ActionApplyResult.rejected(
          EchoSkipReason.invalidAction,
        ),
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

    final movesRemaining =
        consumeMove ? state.movesRemaining - 1 : state.movesRemaining;
    final score = state.score + rules.scoreDelta;

    return ActionApplyResult.applied(
      state: state.copyWith(
        board: rules.board,
        score: score,
        movesRemaining: movesRemaining,
      ),
      rulesResult: rules,
    );
  }
}
