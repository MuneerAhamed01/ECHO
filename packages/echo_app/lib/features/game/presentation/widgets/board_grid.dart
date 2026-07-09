import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/features/game/presentation/widgets/board_cell.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';

/// Renders the match-3 board grid from [GameViewState].
class BoardGrid extends StatelessWidget {
  const BoardGrid({
    super.key,
    required this.state,
    required this.onCellTap,
  });

  final GameViewState state;
  final void Function(int row, int col) onCellTap;

  @override
  Widget build(BuildContext context) {
    final echoTheme = Theme.of(context).extension<EchoTheme>()!;

    return AspectRatio(
      aspectRatio: state.cols / state.rows,
      child: Padding(
        padding: EdgeInsets.all(echoTheme.spacing.sm),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: state.cols,
            crossAxisSpacing: echoTheme.spacing.xs,
            mainAxisSpacing: echoTheme.spacing.xs,
          ),
          itemCount: state.rows * state.cols,
          itemBuilder: (context, index) {
            final row = index ~/ state.cols;
            final col = index % state.cols;
            final coordinate = Coordinate(row: row, col: col);

            return BoardCell(
              cell: state.cells[row][col],
              isSelected: state.selectedCell == coordinate,
              isEchoHighlight: state.echoHighlightCells.contains(coordinate),
              isClearing: state.clearingCells.contains(coordinate),
              onTap: state.isPlaying ? () => onCellTap(row, col) : null,
            );
          },
        ),
      ),
    );
  }
}
