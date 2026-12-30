import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const seed = Color(0xFF8A5A2B);
  static const lightBackground = Color(0xFFF7F2EC);
  static const darkBackground = Color(0xFF161210);

  static const heroStart = Color(0xFF5E3818);
  static const heroEnd = Color(0xFF8F5A2B);
  static const heroCream = Color(0xFFF7E8D8);
}

abstract final class AppLayout {
  static const double pageMaxWidth = 1060;
  static const double compactBreakpoint = 600;
  static const double wideBreakpoint = 900;

  static double horizontalPadding(double width) {
    if (width >= wideBreakpoint) return 32;
    if (width >= compactBreakpoint) return 28;
    return 20;
  }

  static int columnCount(
    double width, {
    int maxColumns = 3,
    double minItemWidth = 260,
  }) {
    var columns = (width / minItemWidth).floor();
    if (columns < 1) columns = 1;
    if (columns > maxColumns) columns = maxColumns;
    return columns;
  }
}

abstract final class AppTheme {
  static const seed = AppColors.seed;

  // Uses the platform-native sans-serif (Roboto on Android, Segoe UI on Windows Web)
  // with a tuned Material 3 type scale — no runtime font downloads, fully offline.
  static const TextTheme _textTheme = TextTheme(
    headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.4, height: 1.2),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.3, height: 1.25),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.2, height: 1.3),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.1, height: 1.35),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1, height: 1.35),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0.15, height: 1.5),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, letterSpacing: 0.15, height: 1.5),
    bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0.2, height: 1.4),
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.3, height: 1.3),
  );

  static ThemeData get light => _build(Brightness.light, AppColors.lightBackground);

  static ThemeData get dark => _build(Brightness.dark, AppColors.darkBackground);

  static ThemeData _build(Brightness brightness, Color background) {
    final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
    final buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(14));

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      textTheme: _textTheme.apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          elevation: 0,
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 0.1),
          shape: buttonShape,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          side: BorderSide(color: scheme.outlineVariant),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 0.1),
          shape: buttonShape,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        elevation: 2,
        backgroundColor: scheme.surface,
        indicatorColor: scheme.primaryContainer,
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: _inputBorder(scheme.outlineVariant, 1),
        enabledBorder: _inputBorder(scheme.outlineVariant, 1),
        focusedBorder: _inputBorder(scheme.primary, 1.6),
        errorBorder: _inputBorder(scheme.error, 1),
        focusedErrorBorder: _inputBorder(scheme.error, 1.6),
      ),
    );
  }

  static OutlineInputBorder _inputBorder(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
