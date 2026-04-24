import 'package:flutter/material.dart';

class AppType {
  static const String brandFontFamily = 'Google Sans Flex';
  static const String plainFontFamily = 'Google Sans Flex';

  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight bold = FontWeight.w700;

  static TextTheme buildTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      displayLarge: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 57,
        lineHeight: 64,
        letterSpacing: -0.25,
        color: colorScheme.onSurface,
      ),
      displayMedium: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 45,
        lineHeight: 52,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      displaySmall: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 36,
        lineHeight: 44,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      headlineLarge: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 32,
        lineHeight: 40,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      headlineMedium: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 28,
        lineHeight: 36,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      headlineSmall: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 24,
        lineHeight: 32,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      titleLarge: _style(
        fontFamily: brandFontFamily,
        fontWeight: regular,
        fontSize: 22,
        lineHeight: 28,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      titleMedium: _style(
        fontFamily: plainFontFamily,
        fontWeight: medium,
        fontSize: 16,
        lineHeight: 24,
        letterSpacing: 0.15,
        color: colorScheme.onSurface,
      ),
      titleSmall: _style(
        fontFamily: plainFontFamily,
        fontWeight: medium,
        fontSize: 14,
        lineHeight: 20,
        letterSpacing: 0.1,
        color: colorScheme.onSurface,
      ),
      bodyLarge: _style(
        fontFamily: plainFontFamily,
        fontWeight: regular,
        fontSize: 16,
        lineHeight: 24,
        letterSpacing: 0.5,
        color: colorScheme.onSurface,
      ),
      bodyMedium: _style(
        fontFamily: plainFontFamily,
        fontWeight: regular,
        fontSize: 14,
        lineHeight: 20,
        letterSpacing: 0.25,
        color: colorScheme.onSurfaceVariant,
      ),
      bodySmall: _style(
        fontFamily: plainFontFamily,
        fontWeight: regular,
        fontSize: 12,
        lineHeight: 16,
        letterSpacing: 0.4,
        color: colorScheme.onSurfaceVariant,
      ),
      labelLarge: _style(
        fontFamily: plainFontFamily,
        fontWeight: medium,
        fontSize: 14,
        lineHeight: 20,
        letterSpacing: 0.1,
        color: colorScheme.onPrimary,
      ),
      labelMedium: _style(
        fontFamily: plainFontFamily,
        fontWeight: medium,
        fontSize: 12,
        lineHeight: 16,
        letterSpacing: 0.5,
        color: colorScheme.onSurface,
      ),
      labelSmall: _style(
        fontFamily: plainFontFamily,
        fontWeight: medium,
        fontSize: 11,
        lineHeight: 16,
        letterSpacing: 0.5,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }

  static TextStyle _style({
    required String fontFamily,
    required FontWeight fontWeight,
    required double fontSize,
    required double lineHeight,
    required double letterSpacing,
    required Color color,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontWeight: fontWeight,
      fontSize: fontSize,
      height: lineHeight / fontSize,
      letterSpacing: letterSpacing,
      color: color,
    );
  }
}
