import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  // DAYBOOK brand colors
  static const Color midnightBlue = Color(0xFF303B59);
  static const Color silver = Color(0xFF9DADCB);
  static const Color softOffWhite = Color(0xFFF1F2F7);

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
}
