import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.hero,
    required this.heroButton,
    required this.heroPattern,
    required this.focusRing,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.skeleton,
    required this.chart1,
    required this.chart2,
    required this.chart3,
  });

  static const light = AppColors(
    hero: Color(0xFF1D55E8),
    heroButton: Color(0xFF1644C4),
    heroPattern: Color(0xFF2B62F0),
    focusRing: Color(0xFFA9C2FF),
    warningContainer: Color(0xFFFFEFCC),
    onWarningContainer: Color(0xFF5C3900),
    skeleton: Color(0xFFE3E8F1),
    chart1: Color(0xFF12357F),
    chart2: Color(0xFF1D55E8),
    chart3: Color(0xFF8DB0FF),
  );

  static const dark = AppColors(
    hero: Color(0xFF17338A),
    heroButton: Color(0xFF102566),
    heroPattern: Color(0xFF1D3C9C),
    focusRing: Color(0xFF7C9BF5),
    warningContainer: Color(0xFF3A2A08),
    onWarningContainer: Color(0xFFFFD78A),
    skeleton: Color(0xFF262C3A),
    chart1: Color(0xFFDDE7FF),
    chart2: Color(0xFF86A8FF),
    chart3: Color(0xFF3E63D0),
  );

  /// Photo backgrounds, picked with customer id % 6. The same in both themes.
  static const photoBackgrounds = [
    Color(0xFFD9E6FF),
    Color(0xFFFFE3D3),
    Color(0xFFD8F2E1),
    Color(0xFFF1DEFA),
    Color(0xFFFFEDBD),
    Color(0xFFD3EFF3),
  ];
  static const onPhotoBackground = Color(0xFF26334D);

  final Color hero;
  final Color heroButton;
  final Color heroPattern;
  final Color focusRing;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color skeleton;
  final Color chart1;
  final Color chart2;
  final Color chart3;

  List<Color> get chart => [chart1, chart2, chart3];

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      hero: mix(hero, other.hero),
      heroButton: mix(heroButton, other.heroButton),
      heroPattern: mix(heroPattern, other.heroPattern),
      focusRing: mix(focusRing, other.focusRing),
      warningContainer: mix(warningContainer, other.warningContainer),
      onWarningContainer: mix(onWarningContainer, other.onWarningContainer),
      skeleton: mix(skeleton, other.skeleton),
      chart1: mix(chart1, other.chart1),
      chart2: mix(chart2, other.chart2),
      chart3: mix(chart3, other.chart3),
    );
  }
}
