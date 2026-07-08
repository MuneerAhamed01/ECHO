import 'package:echo_app/theme/app_colors.dart';
import 'package:echo_app/theme/app_icons.dart';
import 'package:echo_app/theme/app_radius.dart';
import 'package:echo_app/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// Bundled design tokens accessible via ThemeExtension.
@immutable
class EchoTheme extends ThemeExtension<EchoTheme> {
  const EchoTheme({
    required this.spacing,
    required this.radius,
    required this.iconSizes,
    required this.echo,
    required this.echoGlow,
    required this.durationFast,
    required this.durationNormal,
    required this.durationSlow,
  });

  final AppSpacingTokens spacing;
  final AppRadiusTokens radius;
  final AppIconSizeTokens iconSizes;
  final Color echo;
  final Color echoGlow;
  final Duration durationFast;
  final Duration durationNormal;
  final Duration durationSlow;

  static const light = EchoTheme(
    spacing: AppSpacingTokens(),
    radius: AppRadiusTokens(),
    iconSizes: AppIconSizeTokens(),
    echo: AppColors.echo,
    echoGlow: AppColors.echoGlow,
    durationFast: Duration(milliseconds: 150),
    durationNormal: Duration(milliseconds: 300),
    durationSlow: Duration(milliseconds: 500),
  );

  static const dark = EchoTheme(
    spacing: AppSpacingTokens(),
    radius: AppRadiusTokens(),
    iconSizes: AppIconSizeTokens(),
    echo: AppColors.echo,
    echoGlow: AppColors.echoGlow,
    durationFast: Duration(milliseconds: 150),
    durationNormal: Duration(milliseconds: 300),
    durationSlow: Duration(milliseconds: 500),
  );

  @override
  EchoTheme copyWith({
    AppSpacingTokens? spacing,
    AppRadiusTokens? radius,
    AppIconSizeTokens? iconSizes,
    Color? echo,
    Color? echoGlow,
    Duration? durationFast,
    Duration? durationNormal,
    Duration? durationSlow,
  }) {
    return EchoTheme(
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      iconSizes: iconSizes ?? this.iconSizes,
      echo: echo ?? this.echo,
      echoGlow: echoGlow ?? this.echoGlow,
      durationFast: durationFast ?? this.durationFast,
      durationNormal: durationNormal ?? this.durationNormal,
      durationSlow: durationSlow ?? this.durationSlow,
    );
  }

  @override
  EchoTheme lerp(ThemeExtension<EchoTheme>? other, double t) {
    if (other is! EchoTheme) return this;
    return EchoTheme(
      spacing: spacing,
      radius: radius,
      iconSizes: iconSizes,
      echo: Color.lerp(echo, other.echo, t) ?? echo,
      echoGlow: Color.lerp(echoGlow, other.echoGlow, t) ?? echoGlow,
      durationFast: durationFast,
      durationNormal: durationNormal,
      durationSlow: durationSlow,
    );
  }
}

@immutable
class AppSpacingTokens {
  const AppSpacingTokens({
    this.xs = AppSpacing.xs,
    this.sm = AppSpacing.sm,
    this.md = AppSpacing.md,
    this.lg = AppSpacing.lg,
    this.xl = AppSpacing.xl,
    this.xxl = AppSpacing.xxl,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
}

@immutable
class AppRadiusTokens {
  const AppRadiusTokens({
    this.sm = AppRadius.sm,
    this.md = AppRadius.md,
    this.lg = AppRadius.lg,
    this.xl = AppRadius.xl,
    this.full = AppRadius.full,
  });

  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double full;
}

@immutable
class AppIconSizeTokens {
  const AppIconSizeTokens({
    this.sm = AppIconSizes.sm,
    this.md = AppIconSizes.md,
    this.lg = AppIconSizes.lg,
    this.xl = AppIconSizes.xl,
  });

  final double sm;
  final double md;
  final double lg;
  final double xl;
}
