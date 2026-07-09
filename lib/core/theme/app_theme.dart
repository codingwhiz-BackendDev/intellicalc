import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';

/// Theme configuration for IntelliCalc
class AppThemeConfig {
  static ThemeData getTheme(AppTheme theme, bool darkMode, bool amoledMode) {
    final baseTheme = darkMode ? ThemeData.dark() : ThemeData.light();
    
    if (amoledMode && darkMode) {
      return _getAmoledTheme();
    }
    
    switch (theme) {
      case AppTheme.minimal:
        return _getMinimalTheme(baseTheme, darkMode);
      case AppTheme.gradient:
        return _getGradientTheme(baseTheme, darkMode);
      case AppTheme.glass:
        return _getGlassTheme(baseTheme, darkMode);
      case AppTheme.neon:
        return _getNeonTheme(baseTheme, darkMode);
      case AppTheme.classic:
        return _getClassicTheme(baseTheme, darkMode);
      case AppTheme.amoled:
        return _getAmoledTheme();
      case AppTheme.blue:
        return _getBlueTheme(baseTheme, darkMode);
      case AppTheme.purple:
        return _getPurpleTheme(baseTheme, darkMode);
      case AppTheme.green:
        return _getGreenTheme(baseTheme, darkMode);
      case AppTheme.orange:
        return _getOrangeTheme(baseTheme, darkMode);
    }
  }

  static ThemeData _getMinimalTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? const ColorScheme.dark(
              primary: Colors.white,
              secondary: Colors.grey,
              surface: Color(0xFF1a1a1a),
              background: Color(0xFF000000),
            )
          : const ColorScheme.light(
              primary: Colors.black,
              secondary: Colors.grey,
              surface: Color(0xFFF5F5F5),
              background: Color(0xFFFFFFFF),
            ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode ? Colors.black : Colors.white,
      cardTheme: CardTheme(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  static ThemeData _getGradientTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? ColorScheme.dark(
              primary: Colors.purple.shade300,
              secondary: Colors.blue.shade300,
              surface: Colors.grey.shade900,
              background: Colors.grey.shade950,
            )
          : ColorScheme.light(
              primary: Colors.purple.shade700,
              secondary: Colors.blue.shade700,
              surface: Colors.grey.shade100,
              background: Colors.grey.shade50,
            ),
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode 
          ? const Color(0xFF0D0D1A) 
          : const Color(0xFFF0F0FF),
      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  static ThemeData _getGlassTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? const ColorScheme.dark(
              primary: Colors.cyan,
              secondary: Colors.teal,
              surface: Color(0x1FFFFFFF),
              background: Color(0xFF0A0A0A),
            )
          : const ColorScheme.light(
              primary: Colors.blue,
              secondary: Colors.cyan,
              surface: Color(0x80FFFFFF),
              background: Color(0xFFE0E0FF),
            ),
      textTheme: GoogleFonts.robotoTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode 
          ? Colors.black 
          : const Color(0xFFE8EAF6),
      cardTheme: CardTheme(
        elevation: 0,
        color: darkMode 
            ? Colors.white.withOpacity(0.1) 
            : Colors.white.withOpacity(0.8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }

  static ThemeData _getNeonTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? const ColorScheme.dark(
              primary: Color(0xFF00FF00),
              secondary: Color(0xFFFF00FF),
              surface: Color(0xFF0D0D0D),
              background: Color(0xFF000000),
            )
          : const ColorScheme.light(
              primary: Color(0xFF00AA00),
              secondary: Color(0xFFAA00AA),
              surface: Color(0xFFF0FFF0),
              background: Color(0xFFFFFFFF),
            ),
      textTheme: GoogleFonts.orbitronTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode ? Colors.black : Colors.white,
      cardTheme: CardTheme(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: darkMode ? const Color(0xFF00FF00) : const Color(0xFF00AA00),
            width: 2,
          ),
        ),
      ),
    );
  }

  static ThemeData _getClassicTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? const ColorScheme.dark(
              primary: Colors.orange,
              secondary: Colors.amber,
              surface: Color(0xFF2C2C2C),
              background: Color(0xFF1C1C1C),
            )
          : const ColorScheme.light(
              primary: Colors.orange,
              secondary: Colors.amber,
              surface: Color(0xFFF5F5DC),
              background: Color(0xFFFFFAF0),
            ),
      textTheme: GoogleFonts.merriweatherTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode 
          ? const Color(0xFF1C1C1C) 
          : const Color(0xFFFFFAF0),
      cardTheme: CardTheme(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  static ThemeData _getAmoledTheme() {
    return ThemeData.dark(
      useMaterial3: true,
    ).copyWith(
      colorScheme: const ColorScheme.dark(
        primary: Colors.white,
        secondary: Colors.grey,
        surface: Colors.black,
        background: Colors.black,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      scaffoldBackgroundColor: Colors.black,
      cardTheme: CardTheme(
        elevation: 0,
        color: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  static ThemeData _getBlueTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? ColorScheme.dark(
              primary: Colors.blue.shade300,
              secondary: Colors.lightBlue.shade300,
              surface: Colors.blue.shade950,
              background: Colors.black,
            )
          : ColorScheme.light(
              primary: Colors.blue.shade700,
              secondary: Colors.lightBlue.shade700,
              surface: Colors.blue.shade50,
              background: Colors.white,
            ),
      textTheme: GoogleFonts.robotoTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode ? Colors.black : Colors.white,
      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  static ThemeData _getPurpleTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? ColorScheme.dark(
              primary: Colors.purple.shade300,
              secondary: Colors.deepPurple.shade300,
              surface: Colors.purple.shade950,
              background: Colors.black,
            )
          : ColorScheme.light(
              primary: Colors.purple.shade700,
              secondary: Colors.deepPurple.shade700,
              surface: Colors.purple.shade50,
              background: Colors.white,
            ),
      textTheme: GoogleFonts.robotoTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode ? Colors.black : Colors.white,
      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  static ThemeData _getGreenTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? ColorScheme.dark(
              primary: Colors.green.shade300,
              secondary: Colors.teal.shade300,
              surface: Colors.green.shade950,
              background: Colors.black,
            )
          : ColorScheme.light(
              primary: Colors.green.shade700,
              secondary: Colors.teal.shade700,
              surface: Colors.green.shade50,
              background: Colors.white,
            ),
      textTheme: GoogleFonts.robotoTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode ? Colors.black : Colors.white,
      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  static ThemeData _getOrangeTheme(ThemeData base, bool darkMode) {
    return base.copyWith(
      useMaterial3: true,
      colorScheme: darkMode
          ? ColorScheme.dark(
              primary: Colors.orange.shade300,
              secondary: Colors.deepOrange.shade300,
              surface: Colors.orange.shade950,
              background: Colors.black,
            )
          : ColorScheme.light(
              primary: Colors.orange.shade700,
              secondary: Colors.deepOrange.shade700,
              surface: Colors.orange.shade50,
              background: Colors.white,
            ),
      textTheme: GoogleFonts.robotoTextTheme(base.textTheme),
      scaffoldBackgroundColor: darkMode ? Colors.black : Colors.white,
      cardTheme: CardTheme(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
