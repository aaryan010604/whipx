import 'package:flutter/material.dart';

abstract class WhipxColors {
  static const Color accent = Color(0xFFFF2800);
  static const Color background = Color(0xFF080808);
  static const Color surface = Color(0xFF0D0D0D);
  static const Color surfaceVariant = Color(0xFF161616);
  static const Color card = Color(0xFF1A1A1A);
  static const Color cardElevated = Color(0xFF1E1E1E);
  static const Color appBar = Color(0xFF0F0F0F);
  static const Color bottomNav = Color(0xFF0F0F0F);

  static Color accentWithOpacity(double opacity) => accent.withOpacity(opacity);
  static Color whiteWithOpacity(double opacity) => Colors.white.withOpacity(opacity);
}

abstract class WhipxTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        canvasColor: Colors.black,
        primaryColor: WhipxColors.accent,
        colorScheme: const ColorScheme.dark(
          primary: WhipxColors.accent,
          surface: WhipxColors.surface,
          onSurface: Colors.white,
          onSurfaceVariant: Colors.white54,
        ),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      );
}
