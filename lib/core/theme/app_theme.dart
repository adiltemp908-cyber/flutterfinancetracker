import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final mode = ValueNotifier(ThemeMode.system);
  static const _seed = Color(0xFF0A6CDB);

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) => ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: _seed, brightness: brightness),
        inputDecorationTheme:
            const InputDecorationTheme(border: OutlineInputBorder()),
      );

  static Color amountColor(ColorScheme scheme, {required bool isIncome}) {
    if (!isIncome) return scheme.error;
    return scheme.brightness == Brightness.light
        ? const Color(0xFF137A3F)
        : const Color(0xFF6DD58C);
  }
}
