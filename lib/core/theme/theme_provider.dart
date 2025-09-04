import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// Theme configuration class
class ThemeConfig {
  final String name;
  final Color primaryColor;
  final Color secondaryColor;
  final Color accentColor;
  final double borderRadius;
  final double cardElevation;
  final double iconSize;
  final double spacing;
  final bool useShadows;
  final bool useGradients;
  final String fontFamily;

  ThemeConfig({
    required this.name,
    required this.primaryColor,
    required this.secondaryColor,
    required this.accentColor,
    required this.borderRadius,
    required this.cardElevation,
    required this.iconSize,
    required this.spacing,
    required this.useShadows,
    required this.useGradients,
    required this.fontFamily,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'primaryColor': primaryColor.value,
      'secondaryColor': secondaryColor.value,
      'accentColor': accentColor.value,
      'borderRadius': borderRadius,
      'cardElevation': cardElevation,
      'iconSize': iconSize,
      'spacing': spacing,
      'useShadows': useShadows,
      'useGradients': useGradients,
      'fontFamily': fontFamily,
    };
  }

  factory ThemeConfig.fromJson(Map<String, dynamic> json) {
    return ThemeConfig(
      name: json['name'] ?? 'Default',
      primaryColor: Color(json['primaryColor'] ?? 0xFF6366F1),
      secondaryColor: Color(json['secondaryColor'] ?? 0xFFEC4899),
      accentColor: Color(json['accentColor'] ?? 0xFF10B981),
      borderRadius: json['borderRadius']?.toDouble() ?? 8.0,
      cardElevation: json['cardElevation']?.toDouble() ?? 1.0,
      iconSize: json['iconSize']?.toDouble() ?? 16.0,
      spacing: json['spacing']?.toDouble() ?? 8.0,
      useShadows: json['useShadows'] ?? true,
      useGradients: json['useGradients'] ?? false,
      fontFamily: json['fontFamily'] ?? 'Poppins',
    );
  }

  ThemeConfig copyWith({
    String? name,
    Color? primaryColor,
    Color? secondaryColor,
    Color? accentColor,
    double? borderRadius,
    double? cardElevation,
    double? iconSize,
    double? spacing,
    bool? useShadows,
    bool? useGradients,
    String? fontFamily,
  }) {
    return ThemeConfig(
      name: name ?? this.name,
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      accentColor: accentColor ?? this.accentColor,
      borderRadius: borderRadius ?? this.borderRadius,
      cardElevation: cardElevation ?? this.cardElevation,
      iconSize: iconSize ?? this.iconSize,
      spacing: spacing ?? this.spacing,
      useShadows: useShadows ?? this.useShadows,
      useGradients: useGradients ?? this.useGradients,
      fontFamily: fontFamily ?? this.fontFamily,
    );
  }
}

// Predefined theme configurations
class PredefinedThemes {
  static final List<ThemeConfig> themes = [
    ThemeConfig(
      name: 'Default Purple',
      primaryColor: const Color(0xFF6366F1),
      secondaryColor: const Color(0xFFEC4899),
      accentColor: const Color(0xFF10B981),
      borderRadius: 8.0,
      cardElevation: 1.0,
      iconSize: 16.0,
      spacing: 8.0,
      useShadows: true,
      useGradients: false,
      fontFamily: 'Poppins',
    ),
    ThemeConfig(
      name: 'Ocean Blue',
      primaryColor: const Color(0xFF3B82F6),
      secondaryColor: const Color(0xFF06B6D4),
      accentColor: const Color(0xFF10B981),
      borderRadius: 12.0,
      cardElevation: 2.0,
      iconSize: 18.0,
      spacing: 12.0,
      useShadows: true,
      useGradients: true,
      fontFamily: 'Poppins',
    ),
    ThemeConfig(
      name: 'Sunset Orange',
      primaryColor: const Color(0xFFF97316),
      secondaryColor: const Color(0xFFF59E0B),
      accentColor: const Color(0xFFEF4444),
      borderRadius: 16.0,
      cardElevation: 3.0,
      iconSize: 20.0,
      spacing: 16.0,
      useShadows: true,
      useGradients: true,
      fontFamily: 'Poppins',
    ),
    ThemeConfig(
      name: 'Forest Green',
      primaryColor: const Color(0xFF059669),
      secondaryColor: const Color(0xFF10B981),
      accentColor: const Color(0xFF84CC16),
      borderRadius: 6.0,
      cardElevation: 1.0,
      iconSize: 16.0,
      spacing: 8.0,
      useShadows: false,
      useGradients: false,
      fontFamily: 'Poppins',
    ),
    ThemeConfig(
      name: 'Midnight Dark',
      primaryColor: const Color(0xFF1F2937),
      secondaryColor: const Color(0xFF374151),
      accentColor: const Color(0xFF6366F1),
      borderRadius: 4.0,
      cardElevation: 0.0,
      iconSize: 14.0,
      spacing: 6.0,
      useShadows: false,
      useGradients: false,
      fontFamily: 'Poppins',
    ),
    ThemeConfig(
      name: 'Minimalist',
      primaryColor: const Color(0xFF6B7280),
      secondaryColor: const Color(0xFF9CA3AF),
      accentColor: const Color(0xFFD1D5DB),
      borderRadius: 0.0,
      cardElevation: 0.0,
      iconSize: 16.0,
      spacing: 8.0,
      useShadows: false,
      useGradients: false,
      fontFamily: 'Poppins',
    ),
  ];
}

// Theme provider
class ThemeNotifier extends StateNotifier<ThemeConfig> {
  static const String _themeKey = 'app_theme_config';

  ThemeNotifier() : super(PredefinedThemes.themes[0]) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeJson = prefs.getString(_themeKey);
      if (themeJson != null) {
        final themeMap = json.decode(themeJson);
        state = ThemeConfig.fromJson(themeMap);
      }
    } catch (e) {
      // If loading fails, use default theme
      state = PredefinedThemes.themes[0];
    }
  }

  Future<void> updateTheme(ThemeConfig newTheme) async {
    state = newTheme;
    await _saveTheme();
  }

  Future<void> _saveTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeJson = json.encode(state.toJson());
      await prefs.setString(_themeKey, themeJson);
    } catch (e) {
      // Handle save error
    }
  }

  Future<void> resetToDefault() async {
    state = PredefinedThemes.themes[0];
    await _saveTheme();
  }

  Future<void> applyPredefinedTheme(int index) async {
    if (index >= 0 && index < PredefinedThemes.themes.length) {
      state = PredefinedThemes.themes[index];
      await _saveTheme();
    }
  }
}

// Provider
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeConfig>((ref) {
  return ThemeNotifier();
});

// Convenience providers
final primaryColorProvider = Provider<Color>((ref) {
  return ref.watch(themeProvider).primaryColor;
});

final secondaryColorProvider = Provider<Color>((ref) {
  return ref.watch(themeProvider).secondaryColor;
});

final accentColorProvider = Provider<Color>((ref) {
  return ref.watch(themeProvider).accentColor;
});

final borderRadiusProvider = Provider<double>((ref) {
  return ref.watch(themeProvider).borderRadius;
});

final cardElevationProvider = Provider<double>((ref) {
  return ref.watch(themeProvider).cardElevation;
});

final iconSizeProvider = Provider<double>((ref) {
  return ref.watch(themeProvider).iconSize;
});

final spacingProvider = Provider<double>((ref) {
  return ref.watch(themeProvider).spacing;
});

final useShadowsProvider = Provider<bool>((ref) {
  return ref.watch(themeProvider).useShadows;
});

final useGradientsProvider = Provider<bool>((ref) {
  return ref.watch(themeProvider).useGradients;
});

final fontFamilyProvider = Provider<String>((ref) {
  return ref.watch(themeProvider).fontFamily;
});
