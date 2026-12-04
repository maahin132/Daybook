
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // Brand colors
  static const Color midnightBlue = Color(0xFF303B59);
  static const Color silver = Color(0xFF9DADCB);
  static const Color softOffWhite = Color(0xFFF1F2F7);

  // Dark surfaces
  static const Color darkBackground = Color(0xFF171D2B);
  static const Color darkSurface = Color(0xFF252E40);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: softOffWhite,
      colorScheme: const ColorScheme.light(
        primary: midnightBlue,
        secondary: silver,
        surface: Colors.white,
        onPrimary: Colors.white,
        onSecondary: midnightBlue,
        onSurface: midnightBlue,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: softOffWhite,
        foregroundColor: midnightBlue,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: silver,
        secondary: midnightBlue,
        surface: darkSurface,
        onPrimary: darkBackground,
        onSecondary: Colors.white,
        onSurface: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
