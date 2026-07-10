import 'package:echo_app/features/game/presentation/models/game_view_state.dart';
import 'package:echo_app/features/settings/application/gameplay_settings_controller.dart';
import 'package:echo_app/theme/app_piece_colors.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders a single candy cell with selection, echo, obstacles, and specials.
class BoardCell extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final echoTheme = theme.extension<EchoTheme>()!;
    final colorBlind =
        ref.watch(gameplaySettingsControllerProvider).valueOrNull?.colorBlindMode ??
            false;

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
                    : cell.portalPairId != null
                        ? theme.colorScheme.tertiary
                        : Colors.transparent,
            width: isSelected || isEchoHighlight || cell.portalPairId != null
                ? 2
                : 1,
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
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (cell.obstacleType != null)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: _obstacleColor(theme, cell.obstacleType!)
                        .withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(echoTheme.radius.sm),
                  ),
                  child: Center(
                    child: Text(
                      _obstacleGlyph(cell.obstacleType!),
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                ),
              ),
            AnimatedScale(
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
                        child: Center(
                          child: Text(
                            _pieceGlyph(cell, colorBlind),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _pieceGlyph(CellViewModel cell, bool colorBlind) {
    if (cell.pieceKind != PieceKind.normal) {
      return switch (cell.pieceKind) {
        PieceKind.lineRow => '—',
        PieceKind.lineCol => '|',
        PieceKind.bomb => '●',
        PieceKind.cross => '+',
        PieceKind.rainbow => '★',
        PieceKind.normal => '',
      };
    }
    if (!colorBlind || cell.color == null) {
      return '';
    }
    return switch (cell.color!) {
      PieceColor.red => '▲',
      PieceColor.blue => '■',
      PieceColor.green => '●',
      PieceColor.yellow => '◆',
      PieceColor.purple => '★',
      PieceColor.orange => '▼',
    };
  }

  String _obstacleGlyph(ObstacleType type) {
    return switch (type) {
      ObstacleType.ice => 'I',
      ObstacleType.crate => 'C',
      ObstacleType.stone => 'S',
    };
  }

  Color _obstacleColor(ThemeData theme, ObstacleType type) {
    return switch (type) {
      ObstacleType.ice => theme.colorScheme.secondary,
      ObstacleType.crate => theme.colorScheme.tertiary,
      ObstacleType.stone => theme.colorScheme.outline,
    };
  }
}
