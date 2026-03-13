import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Terra Kitchen palette
  static const Color primary = Color(0xFFC1694F);     // Terracotta
  static const Color secondary = Color(0xFF6B7F4E);   // Olive
  static const Color accent = Color(0xFFD4A03C);      // Mustard gold
  static const Color surface = Color(0xFFF5F0E8);     // Cream
  static const Color warning = Color(0xFFBF4040);     // Muted red
  static const Color textPrimary = Color(0xFF3A2E28);
  static const Color textSecondary = Color(0xFF8A7D74);

  static const List<Color> chartColors = [
    Color(0xFFC1694F), Color(0xFF6B7F4E), Color(0xFFD4A03C),
    Color(0xFF5B7B8A), Color(0xFF8E6C88), Color(0xFFBF4040),
  ];

  static const List<Color> categoryColors = [
    Color(0xFFC1694F), Color(0xFF6B7F4E), Color(0xFFD4A03C),
    Color(0xFF5B7B8A), Color(0xFF8E6C88), Color(0xFFBF4040),
    Color(0xFF7A9E7E), Color(0xFFB8860B), Color(0xFF6D5D4E), Color(0xFF4E7B6B),
  ];

  static List<BoxShadow> get cardShadow => [
    BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 3)),
  ];

  static List<BoxShadow> get softShadow => [
    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
  ];

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: primary, surface: surface),
    );
    return base.copyWith(
      scaffoldBackgroundColor: surface,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primary.withOpacity(0.12),
        labelTextStyle: WidgetStateProperty.all(const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: primary, width: 1.5)),
      ),
    );
  }
}
