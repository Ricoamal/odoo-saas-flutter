import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_provider.dart';

class AppTheme {
  // Primary Colors (based on reference design)
  static const Color primaryPurple = Color(0xFF6366F1);
  static const Color primaryPink = Color(0xFFEC4899);
  static const Color accentGreen = Color(0xFF00D4AA);
  static const Color accentYellow = Color(0xFFF59E0B);
  static const Color accentRed = Color(0xFFFF1744);
  static const Color accentOrange = Color(0xFFF97316);
  static const Color accentBlue = Color(0xFF3B82F6);
  static const Color accentPurple = Color(0xFF8B5CF6);
  
  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0F0F23);
  static const Color darkSurface = Color(0xFF1A1A2E);
  static const Color darkCard = Color(0xFF16213E);
  static const Color darkBorder = Color(0xFF2D3748);
  static const Color borderColor = Color(0xFF2D3748);
  
  // Light Theme Colors
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF8F9FA);
  static const Color lightBorder = Color(0xFFE2E8F0);
  
  // Minimal Design Constants
  static const double minimalCardPadding = 12.0;
  static const double minimalIconSize = 16.0;
  static const double minimalBorderRadius = 8.0;
  static const double minimalSpacing = 8.0;
  static const double minimalCardElevation = 1.0;

  // Dynamic theme generation based on theme config
  static ThemeData generateLightTheme(ThemeConfig config) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: config.fontFamily,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: config.primaryColor,
        brightness: Brightness.light,
        surface: lightSurface,
        background: lightBackground,
        onSurface: Colors.black87,
        onBackground: Colors.black87,
        primary: config.primaryColor,
        secondary: config.secondaryColor,
        tertiary: config.accentColor,
      ),
      scaffoldBackgroundColor: lightBackground,
      textTheme: TextTheme(
        displayLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w700),
        displayMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        displaySmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        headlineLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        headlineMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w400),
        bodyMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w400),
        bodySmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w400),
        labelLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
      ),
      cardTheme: CardTheme(
        color: lightCard,
        elevation: config.useShadows ? config.cardElevation : 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
        ),
        margin: EdgeInsets.all(config.spacing),
      ),
      appBarTheme: AppBarTheme(
        elevation: config.useShadows ? 2 : 0,
        backgroundColor: lightSurface,
        foregroundColor: Colors.black87,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          fontFamily: config.fontFamily,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: config.useShadows ? 2 : 0,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(config.borderRadius),
          ),
          backgroundColor: config.primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
          borderSide: BorderSide(color: lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
          borderSide: BorderSide(color: lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
          borderSide: BorderSide(color: config.primaryColor, width: 2),
        ),
        filled: true,
        fillColor: lightCard,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: lightSurface,
        selectedItemColor: config.primaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: config.useShadows ? 8 : 0,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: lightSurface,
        selectedIconTheme: IconThemeData(color: config.primaryColor),
        selectedLabelTextStyle: TextStyle(color: config.primaryColor),
        unselectedIconTheme: IconThemeData(color: Colors.grey),
        unselectedLabelTextStyle: TextStyle(color: Colors.grey),
      ),
      iconTheme: IconThemeData(
        size: config.iconSize,
        color: config.primaryColor,
      ),
    );
  }

  static ThemeData generateDarkTheme(ThemeConfig config) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: config.fontFamily,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: config.primaryColor,
        brightness: Brightness.dark,
        surface: darkSurface,
        background: darkBackground,
        onSurface: Colors.white,
        onBackground: Colors.white,
        primary: config.primaryColor,
        secondary: config.secondaryColor,
        tertiary: config.accentColor,
      ),
      scaffoldBackgroundColor: darkBackground,
      textTheme: TextTheme(
        displayLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w700),
        displayMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        displaySmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        headlineLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        headlineMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        headlineSmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w400),
        bodyMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w400),
        bodySmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w400),
        labelLarge: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(fontFamily: config.fontFamily, fontWeight: FontWeight.w500),
      ),
      cardTheme: CardTheme(
        color: darkCard,
        elevation: config.useShadows ? config.cardElevation : 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
        ),
        margin: EdgeInsets.all(config.spacing),
      ),
      appBarTheme: AppBarTheme(
        elevation: config.useShadows ? 2 : 0,
        backgroundColor: darkSurface,
        foregroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          fontFamily: config.fontFamily,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: config.useShadows ? 4 : 0,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(config.borderRadius),
          ),
          backgroundColor: config.primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
          borderSide: BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
          borderSide: BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(config.borderRadius),
          borderSide: BorderSide(color: config.primaryColor, width: 2),
        ),
        filled: true,
        fillColor: darkCard,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: darkSurface,
        selectedItemColor: config.primaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: config.useShadows ? 8 : 0,
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: darkSurface,
        selectedIconTheme: IconThemeData(color: config.primaryColor),
        selectedLabelTextStyle: TextStyle(color: config.primaryColor),
        unselectedIconTheme: IconThemeData(color: Colors.grey),
        unselectedLabelTextStyle: TextStyle(color: Colors.grey),
      ),
      iconTheme: IconThemeData(
        size: config.iconSize,
        color: config.primaryColor,
      ),
    );
  }

  // Legacy static themes for backward compatibility
  static ThemeData get lightTheme => generateLightTheme(PredefinedThemes.themes[0]);
  static ThemeData get darkTheme => generateDarkTheme(PredefinedThemes.themes[0]);
}

// Provider for dynamic theme data
final themeDataProvider = Provider<ThemeData>((ref) {
  final themeConfig = ref.watch(themeProvider);
  final isDark = ref.watch(isDarkModeProvider);
  return isDark 
      ? AppTheme.generateDarkTheme(themeConfig)
      : AppTheme.generateLightTheme(themeConfig);
});

// Dark mode provider (keeping the original dark mode functionality)
class DarkModeNotifier extends StateNotifier<bool> {
  static const String _darkModeKey = 'isDarkMode';

  DarkModeNotifier() : super(true) {
    _loadDarkModePreference();
  }

  Future<void> _loadDarkModePreference() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = prefs.getBool(_darkModeKey) ?? true;
    } catch (e) {
      state = true;
    }
  }

  Future<void> toggleDarkMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = !state;
      await prefs.setBool(_darkModeKey, state);
    } catch (e) {
      // Handle error
    }
  }

  Future<void> setDarkMode(bool isDark) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      state = isDark;
      await prefs.setBool(_darkModeKey, isDark);
    } catch (e) {
      // Handle error
    }
  }
}

final isDarkModeProvider = StateNotifierProvider<DarkModeNotifier, bool>((ref) {
  return DarkModeNotifier();
});
