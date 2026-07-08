import 'package:echo_app/theme/app_colors.dart';
import 'package:echo_app/theme/app_theme_extension.dart';
import 'package:echo_app/theme/app_typography.dart';
import 'package:flutter/material.dart';

/// Design tokens and theme configuration.
abstract final class AppTheme {
  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final echoExtension =
        brightness == Brightness.light ? EchoTheme.light : EchoTheme.dark;

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.seed,
        brightness: brightness,
      ),
      textTheme: AppTypography.textTheme(brightness),
      useMaterial3: true,
      extensions: [echoExtension],
    );
  }
}
