import 'package:flutter/material.dart';

class AppTheme {
  static const saffron = Color(0xFFE8772E);
  static const green = Color(0xFF2E7D5B);
  static const amber = Color(0xFFD99A00);
  static const danger = Color(0xFFD64545);

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness b) {
    final base = ColorScheme.fromSeed(seedColor: saffron, brightness: b);
    final scheme = b == Brightness.light
        ? base.copyWith(
            primary: saffron,
            onPrimary: Colors.white,
            primaryContainer: const Color(0xFFFCE6D6),
            onPrimaryContainer: const Color(0xFF8A3F12),
            surface: const Color(0xFFFFF8F2),
            outlineVariant: const Color(0xFFF0E2D6),
          )
        : base;
    final radius = BorderRadius.circular(14);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: 'Mukta',
      fontFamilyFallback: const ['MuktaDeva'],
      visualDensity: VisualDensity.standard,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: radius),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(borderRadius: radius),
        ),
      ),
    );
  }
}

String fmtTod(TimeOfDay t) {
  final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
  final m = t.minute.toString().padLeft(2, '0');
  return '$h:$m ${t.hour < 12 ? 'AM' : 'PM'}';
}

String fmtTime(DateTime d) => fmtTod(TimeOfDay.fromDateTime(d));
