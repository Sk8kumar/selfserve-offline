import 'package:flutter/material.dart';

import '../tokens/app_elevation.dart';
import '../tokens/app_shapes.dart';
import '../tokens/app_spacing.dart';

class ButtonTokens {
  static ButtonStyle primary(ColorScheme colorScheme) {
    return FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(56),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      shape: AppShapes.button,
      elevation: AppElevation.level1,
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
    );
  }
}
