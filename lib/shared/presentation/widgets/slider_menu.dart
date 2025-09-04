import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class SliderMenu extends StatefulWidget {
  final Widget child;
  final List<MenuItem> menuItems;
  final String currentModule;
  final VoidCallback? onLogout;

  const SliderMenu({
    super.key,
    required this.child,
    required this.menuItems,
    required this.currentModule,
    this.onLogout,
  });

  @override
  State<SliderMenu> createState() => _SliderMenuState();
}

class _SliderMenuState extends State<SliderMenu>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _expandAnimation;
  bool _isOpen = false;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: -1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _expandAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    if (_isOpen) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }
    setState(() {
      _isOpen = !_isOpen;
    });
  }

  void _closeMenu() {
    if (_isOpen) {
      _animationController.reverse();
      setState(() {
        _isOpen = false;
        _isExpanded = false;
      });
    }
  }

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Main content
        widget.child,

        // Menu trigger button (top-left)
        Positioned(
          top: 16,
          left: 16,
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.primaryPurple,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: _toggleMenu,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  child: Image.asset(
                    'assets/icons/dashboards.png',
                    width: 24,
                    height: 24,
                    color: Colors.white,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.grid_view_rounded,
                        color: Colors.white,
                        size: 24,
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),

        // Backdrop
        if (_isOpen)
          AnimatedBuilder(
            animation: _fadeAnimation,
            builder: (context, child) {
              return GestureDetector(
                onTap: _closeMenu,
                child: Container(
                  color: Colors.black.withOpacity(_fadeAnimation.value),
                ),
              );
            },
          ),

        // Sliding menu
        AnimatedBuilder(
          animation: _slideAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                _slideAnimation.value * MediaQuery.of(context).size.width * (_isExpanded ? 0.65 : 0.18), // Updated to match new widths
                0,
              ),
              child: _buildMenu(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMenu() {
    return Material(
      elevation: 8,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: MediaQuery.of(context).size.width * (_isExpanded ? 0.65 : 0.18), // Reduced widths to prevent overflow
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.all(_isExpanded ? 16 : 8), // Reduced padding
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple.withOpacity(0.05),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey.withOpacity(0.2),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min, // Prevent row from expanding
                mainAxisAlignment: _isExpanded ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
                children: [
                  // Current module name (only visible when expanded)
                  if (_isExpanded) ...[
                    Expanded(
                      child: Text(
                        widget.currentModule,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: AppTheme.primaryPurple,
                        ),
                        overflow: TextOverflow.ellipsis, // Prevent text overflow
                      ),
                    ),
                  ],
                  
                  // Close button (only visible when expanded)
                  if (_isExpanded) ...[
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: _closeMenu,
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Icon(
                              Icons.close,
                              size: 18, // Reduced size
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Menu items
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: _isExpanded ? 8 : 4, // Reduced horizontal padding
                ),
                itemCount: widget.menuItems.length,
                itemBuilder: (context, index) {
                  final item = widget.menuItems[index];
                  return _buildMenuItem(item);
                },
              ),
            ),

            // Logout section
            if (widget.onLogout != null)
              Container(
                padding: EdgeInsets.all(_isExpanded ? 16 : 12), // Reduced padding
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Colors.grey.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: widget.onLogout,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      padding: EdgeInsets.symmetric(
                        horizontal: _isExpanded ? 12 : 6, // Reduced padding
                        vertical: 10, // Reduced padding
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: _isExpanded ? MainAxisAlignment.start : MainAxisAlignment.center,
                        children: [
                          // Logout icon with hover animation
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                            width: _isExpanded ? 36 : 24, // Reduced sizes
                            height: _isExpanded ? 36 : 24, // Reduced sizes
                            decoration: _isExpanded ? BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.red.withOpacity(0.2),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ) : null,
                            child: Icon(
                              Icons.logout,
                              color: Colors.red,
                              size: _isExpanded ? 18 : 16, // Reduced sizes
                            ),
                          ),
                          // Logout text and arrow (only visible when expanded)
                          if (_isExpanded) ...[
                            const SizedBox(width: 12), // Reduced spacing
                            Expanded(
                              child: AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 200),
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14, // Reduced font size
                                ),
                                child: const Text('Logout'),
                              ),
                            ),
                            // Subtle arrow indicator
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              child: const Icon(
                                Icons.arrow_forward_ios,
                                size: 14, // Reduced size
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

    Widget _buildMenuItem(MenuItem item) {
    final isSelected = item.title == widget.currentModule;
    
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: _isExpanded ? 12 : 4, // Reduced margins
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryPurple.withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            item.onTap?.call();
            if (!_isExpanded) {
              _toggleExpand();
            }
            _closeMenu();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: EdgeInsets.symmetric(
              horizontal: _isExpanded ? 12 : 6, // Reduced padding
              vertical: 10, // Reduced padding
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: _isExpanded ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                // Icon with hover animation
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  width: _isExpanded ? 36 : 24, // Reduced sizes
                  height: _isExpanded ? 36 : 24, // Reduced sizes
                  decoration: _isExpanded ? BoxDecoration(
                    color: isSelected 
                        ? AppTheme.primaryPurple.withOpacity(0.2)
                        : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected 
                            ? AppTheme.primaryPurple.withOpacity(0.3)
                            : Colors.grey.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ) : null,
                  child: item.icon is IconData
                      ? Icon(
                          item.icon,
                          color: isSelected ? AppTheme.primaryPurple : Colors.grey[600],
                          size: _isExpanded ? 18 : 16, // Reduced sizes
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(
                            item.icon,
                            width: _isExpanded ? 18 : 16, // Reduced sizes
                            height: _isExpanded ? 18 : 16, // Reduced sizes
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.image_not_supported,
                                color: isSelected ? AppTheme.primaryPurple : Colors.grey[600],
                                size: _isExpanded ? 16 : 14, // Reduced sizes
                              );
                            },
                          ),
                        ),
                ),
                // Title and arrow (only visible when expanded)
                if (_isExpanded) ...[
                  const SizedBox(width: 12), // Reduced spacing
                  Expanded(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextStyle(
                        color: isSelected ? AppTheme.primaryPurple : Colors.black87,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        fontSize: 14, // Reduced font size
                      ),
                      child: Text(
                        item.title,
                        overflow: TextOverflow.ellipsis, // Prevent text overflow
                      ),
                    ),
                  ),
                  // Subtle arrow indicator
                  if (isSelected)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 14, // Reduced size
                        color: AppTheme.primaryPurple,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MenuItem {
  final String title;
  final dynamic icon; // Can be IconData or String (image path)
  final VoidCallback? onTap;
  final List<MenuItem>? subItems;

  const MenuItem({
    required this.title,
    required this.icon,
    this.onTap,
    this.subItems,
  });
}
