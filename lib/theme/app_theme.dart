import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color background = Color(0xFFFAFAFE);
  static const Color card = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF6C4EC1);
  static const Color secondary = Color(0xFFEFECFD);
  static const Color darkPurple = Color(0xFF463E70);
  static const Color mutedPurple = Color(0xFF887FA6);
  static const Color inputBorder = Color(0xFFCDCDCD);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: secondary,
      surface: card,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: darkPurple,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: card,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: inputBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primary, width: 1.5),
      ),
    ),
  );
}
