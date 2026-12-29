import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Returns the style in the brand font, keeping its size, weight and color.
typedef FontBuilder = TextStyle Function(TextStyle style);

abstract final class AppTheme {
  /// [font] applies the brand font. Tests leave it out, as it needs a download.
  static ThemeData light({FontBuilder? font}) => _build(
    const ColorScheme.light(
      surface: Color(0xFFEEF2F8),
      surfaceContainer: Color(0xFFFFFFFF),
      onSurface: Color(0xFF121826),
      onSurfaceVariant: Color(0xFF566074),
      outlineVariant: Color(0xFFE0E6EF),
      primary: Color(0xFF1D55E8),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFE4ECFF),
      onPrimaryContainer: Color(0xFF1440B5),
      error: Color(0xFFC4314B),
    ),
    AppColors.light,
    font,
  );

  static ThemeData dark({FontBuilder? font}) => _build(
    const ColorScheme.dark(
      surface: Color(0xFF0D1017),
      surfaceContainer: Color(0xFF171B25),
      onSurface: Color(0xFFEEF1F8),
      onSurfaceVariant: Color(0xFFA4ADC0),
      outlineVariant: Color(0xFF272D3B),
      primary: Color(0xFF9DB8FF),
      onPrimary: Color(0xFF0B1F5C),
      primaryContainer: Color(0xFF22305C),
      onPrimaryContainer: Color(0xFFD6E1FF),
      error: Color(0xFFFF9DAE),
    ),
    AppColors.dark,
    font,
  );

  static ThemeData _build(ColorScheme scheme, AppColors colors, FontBuilder? font) {
    final text = _textTheme(font ?? (style) => style)
        .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: text,
      extensions: [colors],
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 32),
          textStyle: text.titleMedium,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 44),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          textStyle: text.labelLarge,
        ),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }

  static TextTheme _textTheme(FontBuilder font) {
    TextStyle style(double size, double lineHeight, FontWeight weight) => font(
      TextStyle(
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        // Material's defaults add spacing that the design doesn't have.
        letterSpacing: size >= 26 ? size * -0.01 : 0,
      ),
    );

    return TextTheme(
      // Customer name in the wide pane.
      displaySmall: style(30, 36, FontWeight.w700),
      headlineMedium: style(28, 36, FontWeight.w700),
      headlineSmall: style(26, 32, FontWeight.w700),
      titleLarge: style(22, 28, FontWeight.w700),
      titleMedium: style(16, 22, FontWeight.w600),
      // Heading of a card.
      titleSmall: style(17, 24, FontWeight.w700),
      bodyLarge: style(16, 23, FontWeight.w500),
      bodyMedium: style(14, 20, FontWeight.w400),
      labelLarge: style(14, 20, FontWeight.w600),
      // Longer running text, such as error messages, and the search field.
      labelMedium: style(16, 24, FontWeight.w400),
    );
  }
}

extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;

  /// Text is enlarged so much that single lines should wrap instead.
  bool get hasLargeText => MediaQuery.textScalerOf(this).scale(10) > 13;

  bool get isTwoPane => MediaQuery.sizeOf(this).width >= 840;
}
