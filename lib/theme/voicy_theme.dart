import 'package:flutter/material.dart';

class VoicyColors {
  static const cosmicBlack = Color(0xFF0A0A0F);
  static const surfaceDark = Color(0xFF14141E);
  static const surfaceDarker = Color(0xFF0F0F18);
  static const primary = Color(0xFFC1551F); // Terracotta
  static const primaryLight = Color(0xFFE07040);
  static const neonCyan = Color(0xFF00FFFF);
  static const gold = Color(0xFFD4AF37);
  static const goldLight = Color(0xFFFFD700);
  static const goldShimmer = Color(0xFFFBF5B7);
  static const slate100 = Color(0xFFF1F5F9);
  static const slate200 = Color(0xFFE2E8F0);
  static const slate300 = Color(0xFFCBD5E1);
  static const slate400 = Color(0xFF94A3B8);
  static const slate500 = Color(0xFF64748B);
  static const slate700 = Color(0xFF334155);
  static const slate800 = Color(0xFF1E293B);
  static const glassBorder = Color(0x33FFFFFF);
  static const glassLight = Color(0x0DFFFFFF);
  static const glassPanel = Color(0x14141E26);

  static LinearGradient get goldGradient => const LinearGradient(
        colors: [
          Color(0xFFBF953F),
          Color(0xFFFCF6BA),
          Color(0xFFB38728),
          Color(0xFFFBF5B7),
          Color(0xFFAA771C),
        ],
      );

  static LinearGradient get cosmicBg => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF0A0A0F), Color(0xFF0F0F18), Color(0xFF120D0A)],
      );
}

class VoicyTheme {
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: VoicyColors.cosmicBlack,
        colorScheme: const ColorScheme.dark(
          primary: VoicyColors.primary,
          secondary: VoicyColors.neonCyan,
          tertiary: VoicyColors.gold,
          surface: VoicyColors.surfaceDark,
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onSurface: VoicyColors.slate100,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      );
}
