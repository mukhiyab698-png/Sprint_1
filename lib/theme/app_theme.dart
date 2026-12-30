import 'package:material_ui/material_ui.dart';

abstract final class MithilaColors {
  static const paper = Color(0xFFFBFAF2);
  static const green = Color(0xFF204D3B);
  static const greenDark = Color(0xFF153C2D);
  static const muted = Color(0xFF7F8377);
  static const line = Color(0xFFE6E5DA);
  static const cream = Color(0xFFF1EDCF);
  static const paleGreen = Color(0xFFF0F2E9);
  static const gold = Color(0xFFF2C54E);
  static const maroon = Color(0xFF6D1649);
}

abstract final class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: MithilaColors.green,
      primary: MithilaColors.green,
      surface: MithilaColors.paper,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MithilaColors.paper,
      fontFamily: 'DMSans',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: MithilaColors.greenDark,
          fontFamily: 'Lora',
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: TextStyle(
          color: MithilaColors.greenDark,
          fontFamily: 'Lora',
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: MithilaColors.greenDark,
          fontWeight: FontWeight.w700,
        ),
        bodyMedium: TextStyle(color: MithilaColors.greenDark),
        labelLarge: TextStyle(
          color: MithilaColors.greenDark,
          fontWeight: FontWeight.w600,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: MithilaColors.paper,
        foregroundColor: MithilaColors.greenDark,
        surfaceTintColor: Colors.transparent,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: MithilaColors.paleGreen,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? MithilaColors.greenDark : MithilaColors.muted,
            fontSize: 10,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: MithilaColors.muted, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: MithilaColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: MithilaColors.green, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
        ),
      ),
    );
  }
}
