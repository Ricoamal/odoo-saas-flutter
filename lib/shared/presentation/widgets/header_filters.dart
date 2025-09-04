import 'package:flutter/material.dart';
import 'dart:async';
import '../../../core/theme/app_theme.dart';

class HeaderFilters extends StatefulWidget {
  final String title;
  final String subtitle;
  final String searchHint;
  final String? searchQuery;
  final Function(String)? onSearchChanged;
  final List<FilterOption> filters;
  final String? actionButtonText;
  final IconData? actionButtonIcon;
  final VoidCallback? onActionPressed;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const HeaderFilters({
    super.key,
    required this.title,
    required this.subtitle,
    this.searchHint = '',
    this.searchQuery,
    this.onSearchChanged,
    this.filters = const [],
    this.actionButtonText,
    this.actionButtonIcon,
    this.onActionPressed,
    this.showBackButton = false,
    this.onBackPressed,
  });

  @override
  State<HeaderFilters> createState() => _HeaderFiltersState();
}

class _HeaderFiltersState extends State<HeaderFilters> {
  Timer? _debounceTimer;
  late TextEditingController _searchController;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery ?? '');
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _isSearching = true;
    });

    // Cancel previous timer
    _debounceTimer?.cancel();

    // Set new timer for debounced search
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      setState(() {
        _isSearching = false;
      });
      widget.onSearchChanged?.call(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Compact Header Section
        Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button and title on same row
              Row(
                children: [
                  if (widget.showBackButton) ...[
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withOpacity(0.2)),
                      ),
                      child: IconButton(
                        onPressed: widget.onBackPressed ?? () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.subtitle,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Integrated Search and Filters Section
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isSmallScreen = constraints.maxWidth < 600;
              
              if (isSmallScreen) {
                // Stack vertically on small screens
                return Column(
                  children: [
                    _buildIntegratedSearchAndFilters(),
                    const SizedBox(height: 12),
                    if (widget.actionButtonText != null)
                      SizedBox(
                        width: double.infinity,
                        child: _buildActionButton(),
                      ),
                  ],
                );
              } else {
                // Row layout on larger screens
                return Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: _buildIntegratedSearchAndFilters(),
                    ),
                    const SizedBox(width: 16),
                    if (widget.actionButtonText != null) _buildActionButton(),
                  ],
                );
              }
            },
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildIntegratedSearchAndFilters() {
    return Row(
      children: [
        // Search Field
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: TextField(
              onChanged: _onSearchChanged,
              controller: _searchController,
              decoration: InputDecoration(
                hintText: widget.searchHint,
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: Colors.white.withOpacity(0.7),
                  size: 22,
                ),
                suffixIcon: _isSearching
                    ? Container(
                        width: 20,
                        height: 20,
                        margin: const EdgeInsets.all(8),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppTheme.primaryPurple.withOpacity(0.8),
                          ),
                        ),
                      )
                    : null,
                filled: true,
                fillColor: Colors.transparent,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.primaryPurple.withOpacity(0.8),
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        
        // Simple Filter Icon
        if (widget.filters.isNotEmpty) ...[
          const SizedBox(width: 16),
          _buildSimpleFilterIcon(),
        ],
      ],
    );
  }

  Widget _buildSimpleFilterIcon() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _showFilterDialog(),
          child: Container(
            padding: const EdgeInsets.all(14),
            child: Icon(
              Icons.filter_list_rounded,
              color: Colors.white.withOpacity(0.7),
              size: 22,
            ),
          ),
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.darkBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Filter Options',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: widget.filters.map((filter) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Status',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...filter.options.map((option) {
                        final isSelected = option.value == filter.selectedValue;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(8),
                              onTap: () {
                                filter.onChanged?.call(option.value);
                                Navigator.of(context).pop();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? _getFilterColor(option.value).withOpacity(0.2)
                                      : Colors.white.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isSelected
                                        ? _getFilterColor(option.value)
                                        : Colors.white.withOpacity(0.1),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    if (option.icon != null) ...[
                                      Icon(
                                        option.icon,
                                        size: 16,
                                        color: isSelected
                                            ? _getFilterColor(option.value)
                                            : Colors.white.withOpacity(0.7),
                                      ),
                                      const SizedBox(width: 8),
                                    ],
                                    Expanded(
                                      child: Text(
                                        option.label,
                                        style: TextStyle(
                                          color: isSelected
                                              ? _getFilterColor(option.value)
                                              : Colors.white,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                    if (isSelected)
                                      Icon(
                                        Icons.check,
                                        size: 16,
                                        color: _getFilterColor(option.value),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        );
      },
    );
  }



  Widget _buildCompactFilterDropdown(FilterOption filter) {
    return Container(
      constraints: const BoxConstraints(minWidth: 120),
      decoration: BoxDecoration(
        color: _getFilterColor(filter.selectedValue).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _getFilterColor(filter.selectedValue).withOpacity(0.3)),
      ),
      child: DropdownButton<String>(
        value: filter.selectedValue,
        dropdownColor: AppTheme.darkBackground,
        style: TextStyle(
          color: Colors.white, 
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        underline: const SizedBox(),
        icon: Icon(
          Icons.keyboard_arrow_down, 
          color: _getFilterColor(filter.selectedValue),
          size: 16,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        items: filter.options.map((option) {
          return DropdownMenuItem<String>(
            value: option.value,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (option.icon != null) ...[
                  Icon(
                    option.icon, 
                    size: 14, 
                    color: _getFilterColor(option.value),
                  ),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    option.label,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        onChanged: filter.onChanged,
      ),
    );
  }

  Color _getFilterColor(String value) {
    switch (value) {
      case 'all':
        return Colors.blue;
      case 'active':
        return Colors.green;
      case 'inactive':
        return Colors.red;
      case 'cancelled':
        return Colors.orange;
      case 'expired':
        return Colors.purple;
      case 'pending':
        return Colors.yellow;
      case 'owner':
        return Colors.indigo;
      case 'provider':
        return Colors.teal;
      case 'tenant':
        return Colors.cyan;
      case 'basic':
        return Colors.blue;
      case 'pro':
        return Colors.purple;
      case 'enterprise':
        return Colors.amber;
      default:
        return AppTheme.primaryPurple;
    }
  }

  Widget _buildActionButton() {
    return ElevatedButton.icon(
      onPressed: widget.onActionPressed,
      icon: Icon(widget.actionButtonIcon ?? Icons.add, size: 18),
      label: Text(
        widget.actionButtonText!,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.accentGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 2,
        shadowColor: AppTheme.accentGreen.withOpacity(0.3),
      ),
    );
  }
}

class FilterOption {
  final String selectedValue;
  final List<FilterItem> options;
  final Function(String?)? onChanged;

  FilterOption({
    required this.selectedValue,
    required this.options,
    this.onChanged,
  });
}

class FilterItem {
  final String value;
  final String label;
  final IconData? icon;

  FilterItem({
    required this.value,
    required this.label,
    this.icon,
  });
}
