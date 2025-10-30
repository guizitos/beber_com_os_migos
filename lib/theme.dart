import 'package:flutter/material.dart';

// A small ThemeExtension that holds the app's palette to be used across screens.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color gradientStart;
  final Color gradientMiddle;
  final Color gradientEnd;
  final Color cardSurface;
  final Color bannerBg;
  final Color bannerBorder;
  final Color onSurfaceText;
  final Color accent;

  const AppPalette({
    required this.gradientStart,
    required this.gradientMiddle,
    required this.gradientEnd,
    required this.cardSurface,
    required this.bannerBg,
    required this.bannerBorder,
    required this.onSurfaceText,
    required this.accent,
  });

  @override
  AppPalette copyWith({
    Color? gradientStart,
    Color? gradientMiddle,
    Color? gradientEnd,
    Color? cardSurface,
    Color? bannerBg,
    Color? bannerBorder,
    Color? onSurfaceText,
    Color? accent,
  }) {
    return AppPalette(
      gradientStart: gradientStart ?? this.gradientStart,
      gradientMiddle: gradientMiddle ?? this.gradientMiddle,
      gradientEnd: gradientEnd ?? this.gradientEnd,
      cardSurface: cardSurface ?? this.cardSurface,
      bannerBg: bannerBg ?? this.bannerBg,
      bannerBorder: bannerBorder ?? this.bannerBorder,
      onSurfaceText: onSurfaceText ?? this.onSurfaceText,
      accent: accent ?? this.accent,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      gradientStart: Color.lerp(gradientStart, other.gradientStart, t)!,
      gradientMiddle: Color.lerp(gradientMiddle, other.gradientMiddle, t)!,
      gradientEnd: Color.lerp(gradientEnd, other.gradientEnd, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      bannerBg: Color.lerp(bannerBg, other.bannerBg, t)!,
      bannerBorder: Color.lerp(bannerBorder, other.bannerBorder, t)!,
      onSurfaceText: Color.lerp(onSurfaceText, other.onSurfaceText, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
    );
  }

  static const AppPalette light = AppPalette(
    gradientStart: Color(0xFF1e3c72),
    gradientMiddle: Color(0xFF2a5298),
    gradientEnd: Color(0xFF7C3AED),
    cardSurface: Color(0xFFFFFFFF),
    bannerBg: Color(0xFFFFF3CD),
    bannerBorder: Color(0xFFFFD54F),
    onSurfaceText: Color(0xFF1F2937),
    accent: Color(0xFF7C3AED),
  );

  static const AppPalette dark = AppPalette(
    gradientStart: Color(0xFF0F2027),
    gradientMiddle: Color(0xFF203A43),
    gradientEnd: Color(0xFF2C5364),
    cardSurface: Color(0xFF0B1220),
    bannerBg: Color(0xFF4B2E00),
    bannerBorder: Color(0xFFFFB74D),
    onSurfaceText: Color(0xFFE6EEF8),
    accent: Color(0xFF82B1FF),
  );
}

ThemeData appTheme({required Brightness brightness}) {
  final bool dark = brightness == Brightness.dark;
  final seed = const Color(0xFF7C3AED);

  final base = ThemeData(
    colorSchemeSeed: seed,
    brightness: brightness,
    useMaterial3: true,
  );

  final palette = dark ? AppPalette.dark : AppPalette.light;

  return base.copyWith(
    textTheme: base.textTheme,
    extensions: [palette],
  );
}
