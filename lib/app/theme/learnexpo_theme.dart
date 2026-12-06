import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

abstract class LearnExpoPalette {
  static const Color midnight = Color(0xFF0B1020);
  static const Color ink = Color(0xFF171C2B);
  static const Color ivory = Color(0xFFFAF9F6);
  static const Color moss = Color(0xFF165C50);
  static const Color mint = Color(0xFF76F2C4);
  static const Color sky = Color(0xFF8ED5FF);
  static const Color sunrise = Color(0xFFFFC46A);
  static const Color coral = Color(0xFFFF8C80);
  static const Color lavender = Color(0xFFC7B4FF);
}

abstract class LearnExpoTheme {
  static ThemeData light() => _base(Brightness.light);

  static ThemeData dark() => _base(Brightness.dark);

  static ThemeData _base(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final Color surface =
        isDark ? LearnExpoPalette.midnight : LearnExpoPalette.ivory;
    final Color onSurface =
        isDark ? const Color(0xFFF5F7FA) : LearnExpoPalette.ink;
    final ColorScheme scheme = ColorScheme(
      brightness: brightness,
      primary: isDark ? LearnExpoPalette.mint : LearnExpoPalette.moss,
      onPrimary: LearnExpoPalette.midnight,
      secondary: isDark ? LearnExpoPalette.sky : const Color(0xFF175C7E),
      onSecondary: Colors.white,
      error: const Color(0xFFD94D4D),
      onError: Colors.white,
      background: surface,
      onBackground: onSurface,
      surface: surface,
      onSurface: onSurface,
    );

    final TextTheme text = Typography.material2021().white.apply(
          bodyColor: onSurface,
          displayColor: onSurface,
          fontFamily: 'Arial',
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: surface,
      textTheme: text.copyWith(
        displayLarge: text.displayLarge!.copyWith(
          fontSize: 72,
          height: 0.96,
          letterSpacing: -2.8,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: text.displayMedium!.copyWith(
          fontSize: 50,
          height: 1.02,
          letterSpacing: -1.8,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: text.headlineMedium!.copyWith(
          fontSize: 32,
          height: 1.14,
          letterSpacing: -0.8,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: text.titleLarge!.copyWith(
          fontSize: 21,
          height: 1.2,
          fontWeight: FontWeight.w700,
        ),
        bodyLarge: text.bodyLarge!.copyWith(
          fontSize: 18,
          height: 1.55,
          letterSpacing: 0.1,
        ),
        bodyMedium: text.bodyMedium!.copyWith(fontSize: 15, height: 1.55),
      ),
      splashFactory: InkSparkle.splashFactory,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
