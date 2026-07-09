import 'package:echo_app/theme/app_colors.dart';
import 'package:echo_engine/echo_engine.dart';
import 'package:flutter/material.dart';

/// Maps engine [PieceColor] values to theme token colors.
Color colorForPiece(PieceColor pieceColor) {
  return switch (pieceColor) {
    PieceColor.red => AppColors.pieceRed,
    PieceColor.blue => AppColors.pieceBlue,
    PieceColor.green => AppColors.pieceGreen,
    PieceColor.yellow => AppColors.pieceYellow,
    PieceColor.purple => AppColors.piecePurple,
    PieceColor.orange => AppColors.pieceOrange,
  };
}
