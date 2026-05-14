import 'package:flutter/material.dart';

class AppTheme {
  // ── Palette principale ──────────────────────────────────────────
  static const Color primary     = Color(0xFF00E5A0);   // vert néon
  static const Color secondary   = Color(0xFF7B61FF);   // violet
  static const Color accent      = Color(0xFFFF6B6B);   // rouge corail
  static const Color gold        = Color(0xFFFFCB47);   // or

  static const Color bgDark      = Color(0xFF0D0F14);   // fond principal
  static const Color bgCard      = Color(0xFF161A23);   // fond carte
  static const Color bgElevated  = Color(0xFF1E2330);   // fond surélevé
  static const Color border      = Color(0xFF262C3A);   // bordures

  static const Color textPrimary   = Color(0xFFF0F2F8);
  static const Color textSecondary = Color(0xFF8892A4);
  static const Color textMuted     = Color(0xFF505869);

  // ── Couleurs par catégorie ──────────────────────────────────────
  static const Map<String, Map<String, Color>> categoryColors = {
    'Électronique': {
      'primary': Color(0xFF00E5A0),
      'soft':    Color(0xFF00E5A015),
    },
    'Vêtements': {
      'primary': Color(0xFFFF6B6B),
      'soft':    Color(0xFFFF6B6B15),
    },
    'Livres': {
      'primary': Color(0xFF7B61FF),
      'soft':    Color(0xFF7B61FF15),
    },
    'default': {
      'primary': Color(0xFFFFCB47),
      'soft':    Color(0xFFFFCB4715),
    },
  };

  static Map<String, Color> colorsFor(String nom) =>
      categoryColors[nom] ?? categoryColors['default']!;

  // ── ThemeData ───────────────────────────────────────────────────
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bgDark,
    fontFamily: 'Roboto',
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: bgCard,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: bgDark,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
  );
}
