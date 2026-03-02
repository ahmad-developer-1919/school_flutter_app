import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF6366F1); // Modern Indigo
  static const Color lightSecondary = Color(0xFF8B5CF6); // Modern Purple
  static const Color lightAccent = Color(0xFF10B981); // Modern Emerald
  static const Color lightSurface = Color(0xFFFFFFFF); // Pure White
  static const Color lightBackground = Color(0xFFF9FAFB); // Very Light Gray
  static const Color lightCard = Color(0xFFFFFFFF); // White
  static const Color lightError = Color(0xFFEF4444); // Modern Red
  static const Color lightWarning = Color(0xFFF59E0B); // Modern Amber
  static const Color lightSuccess = Color(0xFF10B981); // Modern Emerald
  static const Color lightInfo = Color(0xFF3B82F6); // Modern Blue

  // Dark Theme Colors - True Black Mode
  static const Color darkPrimary = Color(0xFF818CF8); // Lighter Indigo for dark
  static const Color darkSecondary = Color(
    0xFFA78BFA,
  ); // Lighter Purple for dark
  static const Color darkAccent = Color(0xFF34D399); // Lighter Emerald for dark
  static const Color darkSurface = Color(0xFF0A0A0A); // Pure Black Surface
  static const Color darkBackground = Color(
    0xFF000000,
  ); // Pure Black Background
  static const Color darkCard = Color(0xFF0F0F0F); // Very Dark Black
  static const Color darkError = Color(0xFFF87171); // Lighter Red for dark
  static const Color darkWarning = Color(0xFFFBBF24); // Lighter Amber for dark
  static const Color darkSuccess = Color(
    0xFF34D399,
  ); // Lighter Emerald for dark
  static const Color darkInfo = Color(0xFF60A5FA); // Lighter Blue for dark

  // Text Colors
  static const Color lightTextPrimary = Color(0xFF111827); // Dark Gray
  static const Color lightTextSecondary = Color(0xFF6B7280); // Medium Gray
  static const Color lightTextTertiary = Color(0xFF9CA3AF); // Light Gray

  static const Color darkTextPrimary = Color(0xFFF9FAFB); // Very Light Gray
  static const Color darkTextSecondary = Color(0xFFD1D5DB); // Light Gray
  static const Color darkTextTertiary = Color(0xFF9CA3AF); // Medium Gray

  // Border Colors
  static const Color lightBorder = Color(0xFFE5E7EB); // Light Gray
  static const Color darkBorder = Color.fromARGB(
    166,
    72,
    150,
    60,
  ); // Medium Dark Gray

  // Shadow Colors
  static const Color lightShadow = Color.fromARGB(
    150,
    196,
    239,
    253,
  ); // Light Black Shadow
  static const Color darkShadow = Color(
    0x33000000,
  ); // Darker Shadow for dark theme

  // Gradient Colors for Premium Look
  static const List<Color> lightPrimaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> darkPrimaryGradient = [
    Color.fromARGB(255, 47, 51, 90),
    Color.fromARGB(255, 74, 80, 144),
  ];

  static const List<Color> lightCardGradient = [
    Color(0xFFFFC371),
    Color(0xFFFF8A80),
    Color(0xFF8EC5FF),
    Color(0xFFA18AFF),
  ];

  static const List<Color> darkCardGradient = [
    Color.fromARGB(255, 0, 37, 61),
    Color.fromARGB(255, 50, 62, 59),
  ];

  static const List<Color> darkCardGradientspecial = [
    Color(0xFF2B2D42), // سرمه‌ای خیلی تیره
    Color(0xFF1F1F2E), // مشکی دودی
  ];

  static const List<Color> lightCardGradientspecial = [
    Color(0xFFFFADAD),
    Color(0xFFFFD6A5),
    Color(0xFFFDFFB6),
    Color(0xFFCAFFBF),
    Color(0xFF9BFBC0),
    Color(0xFFA0C4FF),
    Color(0xFFBDB2FF),
    Color(0xFFFFC6FF),
  ];
  // Get theme-aware colors
  static Color getPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkPrimary
        : lightPrimary;
  }

  static Color getSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSecondary
        : lightSecondary;
  }

  static Color getAccent(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkAccent
        : lightAccent;
  }

  static Color getSurface(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSurface
        : lightSurface;
  }

  static Color getBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBackground
        : lightBackground;
  }

  static Color getCard(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCard
        : lightCard;
  }

  static Color getTextPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextPrimary
        : lightTextPrimary;
  }

  static Color getTextSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextSecondary
        : lightTextSecondary;
  }

  static Color getTextTertiary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextTertiary
        : lightTextTertiary;
  }

  static Color getBorder(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBorder
        : lightBorder;
  }

  static Color getError(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkError
        : lightError;
  }

  static Color getSuccess(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSuccess
        : lightSuccess;
  }

  static Color getWarning(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkWarning
        : lightWarning;
  }

  static Color getInfo(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkInfo
        : lightInfo;
  }

  static BoxDecoration getPremiumCardDecoration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BoxDecoration(
      color: isDark
          ? const Color(0xFF1E1E2C).withValues(alpha: 0.8)
          : Colors.white.withValues(alpha: 0.3),

      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark ? darkCardGradient : lightCardGradient,
      ),

      borderRadius: BorderRadius.circular(24),

      border: Border.all(
        color: Colors.white.withValues(alpha: 0.5),
        width: 1.5,
      ),

      boxShadow: [
        BoxShadow(
          color: isDark
              ? const Color(0xFF818CF8).withValues(alpha: 0.2)
              : const Color(0xFFBDB2FF).withValues(alpha: 0.4),
          blurRadius: 25,
          spreadRadius: 2,
          offset: const Offset(0, 10), 
        ),
        
        if (!isDark)
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
      ],
    );
  }

  static BoxDecoration getPremiumPrimaryDecoration(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark ? darkPrimaryGradient : lightPrimaryGradient,
      ),
      borderRadius: isDark
          ? BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            )
          : BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: (isDark ? darkPrimary : lightPrimary).withValues(alpha: 0.3),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
        if (isDark)
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.9),
            blurRadius: 25,
            offset: const Offset(0, 12),
            spreadRadius: 2,
          ),
      ],
    );
  }

  // Premium Text Styles
  static TextStyle getHeadingStyle(BuildContext context) {
    return TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: getTextPrimary(context),
      letterSpacing: -0.5,
    );
  }

  static TextStyle getSubheadingStyle(BuildContext context) {
    return TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: getTextPrimary(context),
      letterSpacing: -0.25,
    );
  }

  static TextStyle getBodyStyle(BuildContext context) {
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: getTextSecondary(context),
      height: 1.5,
    );
  }

  static TextStyle getCaptionStyle(BuildContext context) {
    return TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: getTextTertiary(context),
    );
  }

  // Premium Button Styles
  static ButtonStyle getPrimaryButtonStyle(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ElevatedButton.styleFrom(
      backgroundColor: isDark ? darkPrimary : lightPrimary,
      foregroundColor: Colors.white,
      elevation: isDark ? 12 : 8,
      shadowColor: (isDark ? darkPrimary : lightPrimary).withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    );
  }

  static ButtonStyle getSecondaryButtonStyle(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return OutlinedButton.styleFrom(
      backgroundColor: Colors.transparent,
      foregroundColor: isDark ? darkPrimary : lightPrimary,
      side: BorderSide(color: isDark ? darkPrimary : lightPrimary, width: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    );
  }

  // Theme Data
  static ThemeData getLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: lightPrimary,
        brightness: Brightness.light,
        primary: lightPrimary,
        secondary: lightSecondary,
        tertiary: lightAccent,
        surface: lightSurface,
        error: lightError,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onTertiary: Colors.white,
        onSurface: lightTextPrimary,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: lightSurface,
        foregroundColor: lightTextPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: lightTextPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 4,
        shadowColor: lightShadow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightPrimary,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: lightPrimary.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: lightPrimary,
          side: const BorderSide(color: lightPrimary, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        // filled: true,
        fillColor: lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: lightPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: lightError),
        ),
        labelStyle: const TextStyle(color: lightTextSecondary),
        hintStyle: const TextStyle(color: lightTextTertiary),
      ),
    );
  }

  static ThemeData getDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: darkPrimary,
        brightness: Brightness.dark,
        primary: darkPrimary,
        secondary: darkSecondary,
        tertiary: darkAccent,
        surface: darkSurface,
        error: darkError,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onTertiary: Colors.white,
        onSurface: darkTextPrimary,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: darkBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: darkSurface,
        foregroundColor: darkTextPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: darkTextPrimary,
        ),
        shadowColor: const Color(0xFF000000).withValues(alpha: 0.8),
      ),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 8,
        shadowColor: const Color(0xFF000000).withValues(alpha: 0.9),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkPrimary,
          foregroundColor: Colors.white,
          elevation: 12,
          shadowColor: darkPrimary.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: darkPrimary,
          side: const BorderSide(color: darkPrimary, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1A1A1A)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1A1A1A)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: darkPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: darkError),
        ),
        labelStyle: const TextStyle(color: darkTextSecondary),
        hintStyle: const TextStyle(color: darkTextTertiary),
      ),
    );
  }
}
