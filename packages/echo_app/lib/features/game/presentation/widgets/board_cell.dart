import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/theme/app_piece_colors.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';

/// Renders a single candy cell with selection, echo, and clear animations.
class BoardCell extends StatelessWidget {
  const BoardCell({
    super.key,
    required this.cell,
    required this.isSelected,
    required this.isEchoHighlight,
    required this.isClearing,
    required this.onTap,
  });

  final CellViewModel cell;
  final bool isSelected;
  final bool isEchoHighlight;
  final bool isClearing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: echoTheme.durationFast,
        margin: EdgeInsets.all(echoTheme.spacing.xs / 2),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(echoTheme.radius.sm),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : isEchoHighlight
                    ? echoTheme.echo
                    : Colors.transparent,
            width: isSelected || isEchoHighlight ? 2 : 1,
          ),
          boxShadow: isEchoHighlight
              ? [
                  BoxShadow(
                    color: echoTheme.echoGlow,
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: AnimatedScale(
            duration: echoTheme.durationNormal,
            scale: isClearing ? 0.2 : 1,
            child: AnimatedOpacity(
              duration: echoTheme.durationNormal,
              opacity: isClearing ? 0 : 1,
              child: cell.isEmpty
                  ? const SizedBox.shrink()
                  : Container(
                      width: double.infinity,
                      height: double.infinity,
                      margin: EdgeInsets.all(echoTheme.spacing.xs),
                      decoration: BoxDecoration(
                        color: colorForPiece(cell.color!),
                        borderRadius:
                            BorderRadius.circular(echoTheme.radius.full),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
