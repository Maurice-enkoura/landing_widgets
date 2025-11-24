import 'package:flutter/material.dart';

class AppTheme {
  static const Color _seedColor = Color(0xFF6750A4);
  static const Color _secondaryColor = Color(0xFFE8DEF8);
  static const Color _errorColor = Color(0xFFBA1A1A);

  static const String _fontFamily = 'Inter';
  static const double _headlineLargeSize = 36.0;
  static const double _headlineMediumSize = 28.0;
  static const double _titleLargeSize = 22.0;
  static const double _bodyLargeSize = 16.0;
  static const double _bodyMediumSize = 14.0;

  // ===================== LIGHT THEME =====================
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
      secondary: _secondaryColor,
      error: _errorColor,
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      fontFamily: _fontFamily,
      scaffoldBackgroundColor: colorScheme.background,

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: _titleLargeSize,
          fontWeight: FontWeight.w700,
          color: colorScheme.onSurface,
          fontFamily: _fontFamily,
        ),
        iconTheme: IconThemeData(color: colorScheme.onSurface),
      ),

      textTheme: _buildTextTheme(colorScheme, Brightness.light),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(
            fontSize: _bodyLargeSize,
            fontWeight: FontWeight.w600,
            fontFamily: _fontFamily,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          shadowColor: Colors.black.withOpacity(0.1),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(
            fontSize: _bodyLargeSize,
            fontWeight: FontWeight.w600,
            fontFamily: _fontFamily,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(color: colorScheme.primary),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        filled: true,
        fillColor: colorScheme.surfaceVariant.withOpacity(0.3),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: TextStyle(
          color: colorScheme.onSurface.withOpacity(0.4),
          fontFamily: _fontFamily,
        ),
      ),

      // ✓ Correction Material 3 : CardThemeData
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: colorScheme.surface,
        margin: EdgeInsets.zero,
        shadowColor: Colors.black.withOpacity(0.1),
        surfaceTintColor: Colors.transparent,
      ),

      dividerTheme: DividerThemeData(
        color: colorScheme.outline.withOpacity(0.3),
        thickness: 1,
        space: 1,
      ),

      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  // ===================== DARK THEME =====================
  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
      secondary: _secondaryColor,
      error: _errorColor,
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      fontFamily: _fontFamily,
      scaffoldBackgroundColor: colorScheme.background,

      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontSize: _titleLargeSize,
          fontWeight: FontWeight.w700,
          color: colorScheme.onSurface,
          fontFamily: _fontFamily,
        ),
        iconTheme: IconThemeData(color: colorScheme.onSurface),
      ),

      textTheme: _buildTextTheme(colorScheme, Brightness.dark),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(
            fontSize: _bodyLargeSize,
            fontWeight: FontWeight.w600,
            fontFamily: _fontFamily,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          shadowColor: Colors.black.withOpacity(0.3),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: const TextStyle(
            fontSize: _bodyLargeSize,
            fontWeight: FontWeight.w600,
            fontFamily: _fontFamily,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(color: colorScheme.primary),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        filled: true,
        fillColor: colorScheme.surfaceVariant.withOpacity(0.2),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: TextStyle(
          color: colorScheme.onSurface.withOpacity(0.5),
          fontFamily: _fontFamily,
        ),
      ),

      // ✓ Correction Material 3 : CardThemeData
      cardTheme: CardThemeData(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: colorScheme.surface,
        margin: EdgeInsets.zero,
        shadowColor: Colors.black.withOpacity(0.4),
        surfaceTintColor: Colors.transparent,
      ),

      dividerTheme: DividerThemeData(
        color: colorScheme.outline.withOpacity(0.4),
        thickness: 1,
        space: 1,
      ),

      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  // ===================== TEXT THEME =====================
  static TextTheme _buildTextTheme(ColorScheme colorScheme, Brightness brightness) {
    final textColor = brightness == Brightness.light ? Colors.black87 : Colors.white;
    final secondaryTextColor = brightness == Brightness.light ? Colors.black54 : Colors.white70;

    return TextTheme(
      displayLarge: TextStyle(
        fontSize: _headlineLargeSize,
        fontWeight: FontWeight.w800,
        color: textColor,
        fontFamily: _fontFamily,
        height: 1.1,
        letterSpacing: -0.5,
      ),
      displayMedium: TextStyle(
        fontSize: _headlineMediumSize,
        fontWeight: FontWeight.w700,
        color: textColor,
        fontFamily: _fontFamily,
        height: 1.2,
        letterSpacing: -0.3,
      ),
      titleLarge: TextStyle(
        fontSize: _titleLargeSize,
        fontWeight: FontWeight.w600,
        color: textColor,
        fontFamily: _fontFamily,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        fontSize: _bodyLargeSize,
        fontWeight: FontWeight.w400,
        color: textColor,
        fontFamily: _fontFamily,
        height: 1.6,
      ),
      bodyMedium: TextStyle(
        fontSize: _bodyMediumSize,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
        fontFamily: _fontFamily,
        height: 1.5,
      ),
      labelLarge: TextStyle(
        fontSize: _bodyLargeSize,
        fontWeight: FontWeight.w600,
        color: colorScheme.onPrimary,
        fontFamily: _fontFamily,
      ),
      labelMedium: TextStyle(
        fontSize: _bodyMediumSize,
        fontWeight: FontWeight.w500,
        color: colorScheme.primary,
        fontFamily: _fontFamily,
      ),
    );
  }

  static List<BoxShadow> getBoxShadows(Brightness brightness) {
    return brightness == Brightness.light
        ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ]
        : [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ];
  }

  static BorderRadius getBorderRadius() => BorderRadius.circular(16);
}
