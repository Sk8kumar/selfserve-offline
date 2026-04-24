import 'package:flutter/material.dart';

import '../components/button_tokens.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_shapes.dart';
import '../tokens/app_type.dart';

class AppTheme {
  static ThemeData light() {
    final ColorScheme scheme = AppColors.lightScheme;

    return _baseTheme(scheme);
  }

  static ThemeData dark() {
    final ColorScheme scheme = AppColors.darkScheme;

    return _baseTheme(scheme).copyWith(
      colorScheme: scheme,
      textTheme: AppType.buildTextTheme(scheme),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonTokens.primary(scheme),
      ),
    );
  }

  static ThemeData _baseTheme(ColorScheme scheme) {
    final Color background = scheme.brightness == Brightness.light
        ? AppColors.lightBackground
        : AppColors.darkBackground;

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: AppType.buildTextTheme(scheme),
      scaffoldBackgroundColor: background,
      canvasColor: background,
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonTokens.primary(scheme),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          side: BorderSide(color: scheme.outlineVariant),
          shape: AppShapes.button,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: AppShapes.card,
        clipBehavior: Clip.antiAlias,
        color: scheme.surfaceContainerLow,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        hintStyle: TextStyle(color: scheme.onSurfaceVariant),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    );
  }
}
