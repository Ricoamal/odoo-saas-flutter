import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';

class ThemeSettingsScreen extends ConsumerStatefulWidget {
  const ThemeSettingsScreen({super.key});

  @override
  ConsumerState<ThemeSettingsScreen> createState() => _ThemeSettingsScreenState();
}

class _ThemeSettingsScreenState extends ConsumerState<ThemeSettingsScreen> {
  late ThemeConfig _currentTheme;
  late Color _primaryColor;
  late Color _secondaryColor;
  late Color _accentColor;
  late double _borderRadius;
  late double _cardElevation;
  late double _iconSize;
  late double _spacing;
  late bool _useShadows;
  late bool _useGradients;
  late String _fontFamily;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // Initialize with default values first
    _currentTheme = PredefinedThemes.themes[0];
    _primaryColor = _currentTheme.primaryColor;
    _secondaryColor = _currentTheme.secondaryColor;
    _accentColor = _currentTheme.accentColor;
    _borderRadius = _currentTheme.borderRadius;
    _cardElevation = _currentTheme.cardElevation;
    _iconSize = _currentTheme.iconSize;
    _spacing = _currentTheme.spacing;
    _useShadows = _currentTheme.useShadows;
    _useGradients = _currentTheme.useGradients;
    _fontFamily = _currentTheme.fontFamily;
  }

  @override
  Widget build(BuildContext context) {
    // Watch the theme provider for changes
    final themeConfig = ref.watch(themeProvider);
    final isDarkMode = ref.watch(isDarkModeProvider);
    
    // Update local state when theme changes
    if (!_isInitialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {
          _currentTheme = themeConfig;
          _primaryColor = themeConfig.primaryColor;
          _secondaryColor = themeConfig.secondaryColor;
          _accentColor = themeConfig.accentColor;
          _borderRadius = themeConfig.borderRadius;
          _cardElevation = themeConfig.cardElevation;
          _iconSize = themeConfig.iconSize;
          _spacing = themeConfig.spacing;
          _useShadows = themeConfig.useShadows;
          _useGradients = themeConfig.useGradients;
          _fontFamily = themeConfig.fontFamily;
          _isInitialized = true;
        });
      });
    }
    
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              HeaderFilters(
                title: 'Theme Settings',
                subtitle: 'Customize your app appearance',
                showBackButton: true,
                onBackPressed: () => context.pop(),
                actionButtonText: 'Save Theme',
                actionButtonIcon: Icons.save,
                onActionPressed: _saveTheme,
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Predefined Themes Section
                    _buildPredefinedThemesSection(),
                    
                    const SizedBox(height: 32),
                    
                    // Color Customization Section
                    _buildColorCustomizationSection(),
                    
                    const SizedBox(height: 32),
                    
                    // Visual Properties Section
                    _buildVisualPropertiesSection(),
                    
                    const SizedBox(height: 32),
                    
                    // Preview Section
                    _buildPreviewSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPredefinedThemesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Predefined Themes',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
          ),
          itemCount: PredefinedThemes.themes.length,
          itemBuilder: (context, index) {
            final theme = PredefinedThemes.themes[index];
            final isSelected = theme.name == _currentTheme.name;
            
            return GestureDetector(
              onTap: () => _applyPredefinedTheme(index),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? _primaryColor : Colors.white.withOpacity(0.2),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Color preview
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: theme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: theme.secondaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: theme.accentColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      theme.name,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Radius: ${theme.borderRadius.toInt()}',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildColorCustomizationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Color Customization',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        // Primary Color
        _buildColorPicker(
          'Primary Color',
          _primaryColor,
          (color) => setState(() => _primaryColor = color),
        ),
        
        const SizedBox(height: 16),
        
        // Secondary Color
        _buildColorPicker(
          'Secondary Color',
          _secondaryColor,
          (color) => setState(() => _secondaryColor = color),
        ),
        
        const SizedBox(height: 16),
        
        // Accent Color
        _buildColorPicker(
          'Accent Color',
          _accentColor,
          (color) => setState(() => _accentColor = color),
        ),
      ],
    );
  }

  Widget _buildColorPicker(String label, Color color, ValueChanged<Color> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: color,
                  inactiveTrackColor: Colors.white.withOpacity(0.2),
                  thumbColor: color,
                  overlayColor: color.withOpacity(0.2),
                ),
                child: Slider(
                  value: color.value.toDouble(),
                  min: 0,
                  max: 0xFFFFFFFF.toDouble(),
                  onChanged: (value) {
                    onChanged(Color(value.toInt()));
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVisualPropertiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Visual Properties',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        // Border Radius
        _buildSliderControl(
          'Border Radius',
          _borderRadius,
          0.0,
          24.0,
          (value) => setState(() => _borderRadius = value),
          '${_borderRadius.toInt()}px',
        ),
        
        const SizedBox(height: 16),
        
        // Card Elevation
        _buildSliderControl(
          'Card Elevation',
          _cardElevation,
          0.0,
          8.0,
          (value) => setState(() => _cardElevation = value),
          '${_cardElevation.toStringAsFixed(1)}',
        ),
        
        const SizedBox(height: 16),
        
        // Icon Size
        _buildSliderControl(
          'Icon Size',
          _iconSize,
          12.0,
          32.0,
          (value) => setState(() => _iconSize = value),
          '${_iconSize.toInt()}px',
        ),
        
        const SizedBox(height: 16),
        
        // Spacing
        _buildSliderControl(
          'Spacing',
          _spacing,
          4.0,
          24.0,
          (value) => setState(() => _spacing = value),
          '${_spacing.toInt()}px',
        ),
        
        const SizedBox(height: 16),
        
        // Toggle Controls
        Row(
          children: [
            Expanded(
              child: _buildToggleControl(
                'Use Shadows',
                _useShadows,
                (value) => setState(() => _useShadows = value),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildToggleControl(
                'Use Gradients',
                _useGradients,
                (value) => setState(() => _useGradients = value),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Font Family
        _buildDropdownControl(
          'Font Family',
          _fontFamily,
          ['Poppins', 'Roboto', 'Inter', 'Open Sans', 'Lato'],
          (value) => setState(() => _fontFamily = value),
        ),
      ],
    );
  }

  Widget _buildSliderControl(
    String label,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
    String displayValue,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              displayValue,
              style: TextStyle(
                color: _primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: _primaryColor,
            inactiveTrackColor: Colors.white.withOpacity(0.2),
            thumbColor: _primaryColor,
            overlayColor: _primaryColor.withOpacity(0.2),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildToggleControl(
    String label,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: _primaryColor,
          activeTrackColor: _primaryColor.withOpacity(0.3),
          inactiveTrackColor: Colors.white.withOpacity(0.2),
        ),
      ],
    );
  }

  Widget _buildDropdownControl(
    String label,
    String value,
    List<String> options,
    ValueChanged<String> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: DropdownButton<String>(
            value: value,
            onChanged: (newValue) {
              if (newValue != null) onChanged(newValue);
            },
            dropdownColor: AppTheme.darkSurface,
            style: const TextStyle(color: Colors.white),
            underline: const SizedBox(),
            items: options.map((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(option),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Theme Preview',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        
        Container(
          padding: EdgeInsets.all(_spacing),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(_borderRadius),
            boxShadow: _useShadows ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: _cardElevation * 2,
                offset: Offset(0, _cardElevation),
              ),
            ] : null,
          ),
          child: Column(
            children: [
              // Sample button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    foregroundColor: Colors.white,
                    elevation: _useShadows ? _cardElevation : 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(_borderRadius),
                    ),
                    padding: EdgeInsets.all(_spacing),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check, size: _iconSize),
                      SizedBox(width: _spacing),
                      Text(
                        'Sample Button',
                        style: TextStyle(fontFamily: _fontFamily),
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: _spacing),
              
              // Sample card
              Container(
                padding: EdgeInsets.all(_spacing),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(_borderRadius),
                  boxShadow: _useShadows ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: _cardElevation * 2,
                      offset: Offset(0, _cardElevation),
                    ),
                  ] : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: _iconSize * 2,
                      height: _iconSize * 2,
                      decoration: BoxDecoration(
                        color: _secondaryColor,
                        borderRadius: BorderRadius.circular(_borderRadius),
                      ),
                      child: Icon(
                        Icons.star,
                        color: Colors.white,
                        size: _iconSize,
                      ),
                    ),
                    SizedBox(width: _spacing),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sample Card',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontFamily: _fontFamily,
                            ),
                          ),
                          Text(
                            'This shows how your theme will look',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontFamily: _fontFamily,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: _accentColor,
                      size: _iconSize,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _applyPredefinedTheme(int index) {
    final theme = PredefinedThemes.themes[index];
    setState(() {
      _currentTheme = theme;
      _primaryColor = theme.primaryColor;
      _secondaryColor = theme.secondaryColor;
      _accentColor = theme.accentColor;
      _borderRadius = theme.borderRadius;
      _cardElevation = theme.cardElevation;
      _iconSize = theme.iconSize;
      _spacing = theme.spacing;
      _useShadows = theme.useShadows;
      _useGradients = theme.useGradients;
      _fontFamily = theme.fontFamily;
    });
  }

  void _saveTheme() {
    final newTheme = _currentTheme.copyWith(
      primaryColor: _primaryColor,
      secondaryColor: _secondaryColor,
      accentColor: _accentColor,
      borderRadius: _borderRadius,
      cardElevation: _cardElevation,
      iconSize: _iconSize,
      spacing: _spacing,
      useShadows: _useShadows,
      useGradients: _useGradients,
      fontFamily: _fontFamily,
    );
    
    ref.read(themeProvider.notifier).updateTheme(newTheme);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Theme saved successfully!'),
        backgroundColor: _primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
      ),
    );
  }
}
