import 'package:flutter/material.dart';

class AppColors {
  static const Color brandPrimary = Color(0xFF4B662C);
  static const Color brandSecondary = Color(0xFF506528);
  static const Color brandTertiary = Color(0xFF386663);
  static const Color brandError = Color(0xFF904A43);

  static const Color lightBackground = Color(0xFFF9FAEF);
  static const Color lightOnBackground = Color(0xFF1A1C16);
  static const Color lightSurface = Color(0xFFF5FBF7);
  static const Color lightOnSurface = Color(0xFF171D1B);
  static const Color lightSurfaceVariant = Color(0xFFDDE5DB);
  static const Color lightOnSurfaceVariant = Color(0xFF414942);
  static const Color lightOutline = Color(0xFF717971);
  static const Color lightOutlineVariant = Color(0xFFC0C9BF);
  static const Color lightSurfaceTint = Color(0xFF4B662C);
  static const Color lightInverseSurface = Color(0xFF2B3230);
  static const Color lightInverseOnSurface = Color(0xFFECF2EF);
  static const Color lightInversePrimary = Color(0xFFB1D18A);

  static const Color lightPrimaryFixed = Color(0xFFCCEDA4);
  static const Color lightOnPrimaryFixed = Color(0xFF0F2000);
  static const Color lightPrimaryFixedDim = Color(0xFFB1D18A);
  static const Color lightOnPrimaryFixedVariant = Color(0xFF344E16);
  static const Color lightSecondaryFixed = Color(0xFFD2EC9F);
  static const Color lightOnSecondaryFixed = Color(0xFF131F00);
  static const Color lightSecondaryFixedDim = Color(0xFFB6D086);
  static const Color lightOnSecondaryFixedVariant = Color(0xFF394D12);
  static const Color lightTertiaryFixed = Color(0xFFBBECE8);
  static const Color lightOnTertiaryFixed = Color(0xFF00201F);
  static const Color lightTertiaryFixedDim = Color(0xFFA0CFCC);
  static const Color lightOnTertiaryFixedVariant = Color(0xFF1F4E4B);

  static const Color darkBackground = Color(0xFF12140E);
  static const Color darkOnBackground = Color(0xFFE2E3D8);
  static const Color darkSurface = Color(0xFF0E1513);
  static const Color darkOnSurface = Color(0xFFDEE4E0);
  static const Color darkSurfaceVariant = Color(0xFF414942);
  static const Color darkOnSurfaceVariant = Color(0xFFC0C9BF);
  static const Color darkOutline = Color(0xFF8B938A);
  static const Color darkOutlineVariant = Color(0xFF414942);
  static const Color darkSurfaceTint = Color(0xFFB1D18A);
  static const Color darkInverseSurface = Color(0xFFDEE4E0);
  static const Color darkInverseOnSurface = Color(0xFF2B3230);
  static const Color darkInversePrimary = Color(0xFF4B662C);

  static const Color darkPrimaryFixed = Color(0xFFCCEDA4);
  static const Color darkOnPrimaryFixed = Color(0xFF0F2000);
  static const Color darkPrimaryFixedDim = Color(0xFFB1D18A);
  static const Color darkOnPrimaryFixedVariant = Color(0xFF344E16);
  static const Color darkSecondaryFixed = Color(0xFFD2EC9F);
  static const Color darkOnSecondaryFixed = Color(0xFF131F00);
  static const Color darkSecondaryFixedDim = Color(0xFFB6D086);
  static const Color darkOnSecondaryFixedVariant = Color(0xFF394D12);
  static const Color darkTertiaryFixed = Color(0xFFBBECE8);
  static const Color darkOnTertiaryFixed = Color(0xFF00201F);
  static const Color darkTertiaryFixedDim = Color(0xFFA0CFCC);
  static const Color darkOnTertiaryFixedVariant = Color(0xFF1F4E4B);

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF4B662C),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFCCEDA4),
    onPrimaryContainer: Color(0xFF344E16),
    secondary: Color(0xFF506528),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFD2EC9F),
    onSecondaryContainer: Color(0xFF394D12),
    tertiary: Color(0xFF386663),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFBBECE8),
    onTertiaryContainer: Color(0xFF1F4E4B),
    error: Color(0xFF904A43),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF73332E),
    surface: lightSurface,
    onSurface: lightOnSurface,
    surfaceDim: Color(0xFFD5DBD7),
    surfaceBright: Color(0xFFF5FBF7),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF0F5F1),
    surfaceContainer: Color(0xFFEAEFEB),
    surfaceContainerHigh: Color(0xFFE4EAE5),
    surfaceContainerHighest: Color(0xFFDEE4E0),
    onSurfaceVariant: lightOnSurfaceVariant,
    outline: lightOutline,
    outlineVariant: lightOutlineVariant,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: lightInverseSurface,
    onInverseSurface: lightInverseOnSurface,
    inversePrimary: lightInversePrimary,
    surfaceTint: lightSurfaceTint,
  );

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFB1D18A),
    onPrimary: Color(0xFF1E3702),
    primaryContainer: Color(0xFF344E16),
    onPrimaryContainer: Color(0xFFCCEDA4),
    secondary: Color(0xFFB6D086),
    onSecondary: Color(0xFF243600),
    secondaryContainer: Color(0xFF394D12),
    onSecondaryContainer: Color(0xFFD2EC9F),
    tertiary: Color(0xFFA0CFCC),
    onTertiary: Color(0xFF003735),
    tertiaryContainer: Color(0xFF1F4E4B),
    onTertiaryContainer: Color(0xFFBBECE8),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF561E19),
    errorContainer: Color(0xFF73332E),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: darkSurface,
    onSurface: darkOnSurface,
    surfaceDim: Color(0xFF0E1513),
    surfaceBright: Color(0xFF343B38),
    surfaceContainerLowest: Color(0xFF09100E),
    surfaceContainerLow: Color(0xFF171D1B),
    surfaceContainer: Color(0xFF1B211F),
    surfaceContainerHigh: Color(0xFF252C29),
    surfaceContainerHighest: Color(0xFF303633),
    onSurfaceVariant: darkOnSurfaceVariant,
    outline: darkOutline,
    outlineVariant: darkOutlineVariant,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: darkInverseSurface,
    onInverseSurface: darkInverseOnSurface,
    inversePrimary: darkInversePrimary,
    surfaceTint: darkSurfaceTint,
  );
}
