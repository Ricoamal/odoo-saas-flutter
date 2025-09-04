import 'package:flutter/material.dart';
import 'dart:ui';
import '../../../core/theme/app_theme.dart';

class GlassmorphicDrawer extends StatefulWidget {
  final Widget child;
  final List<DrawerMenuItem> menuItems;
  final String currentModule;
  final VoidCallback? onLogout;
  final String userType; // 'admin', 'provider', 'customer'

  const GlassmorphicDrawer({
    super.key,
    required this.child,
    required this.menuItems,
    required this.currentModule,
    required this.userType,
    this.onLogout,
  });

  @override
  State<GlassmorphicDrawer> createState() => _GlassmorphicDrawerState();
}

class _GlassmorphicDrawerState extends State<GlassmorphicDrawer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _expandAnimation;
  late Animation<double> _luminousAnimation;
  bool _isOpen = false;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: -1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 0.6,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _expandAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _luminousAnimation = Tween<double>(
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

        // Menu trigger button (top-left) - wrapped in SafeArea
        Positioned(
          top: 0,
          left: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildMenuTrigger(),
            ),
          ),
        ),

        // Backdrop with blur effect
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

        // Glassmorphic sliding menu
        AnimatedBuilder(
          animation: _slideAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(
                _slideAnimation.value * MediaQuery.of(context).size.width * (_isExpanded ? 0.7 : 0.2),
                0,
              ),
              child: _buildGlassmorphicMenu(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMenuTrigger() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryPurple.withOpacity(0.9),
            AppTheme.primaryPurple.withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryPurple.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _toggleMenu,
          child: Container(
            padding: const EdgeInsets.all(12),
            child: AnimatedBuilder(
              animation: _luminousAnimation,
              builder: (context, child) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryPurple.withOpacity(0.4 * _luminousAnimation.value),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassmorphicMenu() {
    return Material(
      elevation: 0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        width: MediaQuery.of(context).size.width * (_isExpanded ? 0.7 : 0.2),
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.black.withOpacity(0.25),
              Colors.black.withOpacity(0.15),
              Colors.black.withOpacity(0.08),
            ],
          ),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          border: Border.all(
            color: Colors.black.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Column(
              children: [
                // Header with luminous effects
                _buildGlassmorphicHeader(),
                
                // Menu items
                Expanded(
                  child: _buildMenuItems(),
                ),

                // Expand/Collapse button
                _buildExpandButton(),

                // Logout section
                if (widget.onLogout != null)
                  _buildLogoutSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassmorphicHeader() {
    return Container(
      padding: EdgeInsets.all(_isExpanded ? 20 : 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.black.withOpacity(0.2),
            Colors.black.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(
          bottom: BorderSide(
            color: Colors.black.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: _isExpanded ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
        children: [
          if (_isExpanded) ...[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.currentModule,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: AppTheme.primaryPurple,
                      shadows: [
                        Shadow(
                          color: AppTheme.primaryPurple.withOpacity(0.3),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.userType.toUpperCase()} Dashboard',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _buildLuminousCloseButton(),
          ],
        ],
      ),
    );
  }

  Widget _buildLuminousCloseButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.black.withOpacity(0.3),
            Colors.black.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.black.withOpacity(0.4),
          width: 1,
        ),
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
          onTap: _closeMenu,
          child: const Padding(
            padding: EdgeInsets.all(10),
            child: Icon(
              Icons.close,
              size: 20,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItems() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(
        vertical: 12,
        horizontal: _isExpanded ? 12 : 6,
      ),
      itemCount: widget.menuItems.length,
      itemBuilder: (context, index) {
        final item = widget.menuItems[index];
        return _buildGlassmorphicMenuItem(item);
      },
    );
  }

  Widget _buildGlassmorphicMenuItem(DrawerMenuItem item) {
    final isSelected = item.title == widget.currentModule;
    
    Widget buildIcon({required double size, required double iconSize}) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryPurple : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(size * 0.3),
          border: Border.all(
            color: isSelected 
                ? AppTheme.primaryPurple
                : Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Center(
          child: item.icon is IconData
              ? Icon(
                  item.icon,
                  color: isSelected ? Colors.white : Colors.white,
                  size: iconSize,
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(size * 0.25),
                  child: Image.asset(
                    item.icon,
                    width: iconSize,
                    height: iconSize,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.image_not_supported,
                        color: isSelected ? Colors.white : Colors.white,
                        size: iconSize * 0.9,
                      );
                    },
                  ),
                ),
        ),
      );
    }

    Widget buildExpandedContent() {
      return Row(
        children: [
          buildIcon(size: 40, iconSize: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isSelected)
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                size: 12,
                color: Colors.white,
              ),
            ),
        ],
      );
    }

    Widget buildCompactContent() {
      return Center(
        child: buildIcon(size: 32, iconSize: 18),
      );
    }

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: _isExpanded ? 8 : 2,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isSelected ? Border.all(
          color: AppTheme.primaryPurple,
          width: 1,
        ) : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            item.onTap?.call();
            if (!_isExpanded) {
              _toggleExpand();
            }
            _closeMenu();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: _isExpanded ? 16 : 8,
              vertical: 12,
            ),
            child: _isExpanded ? buildExpandedContent() : buildCompactContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _toggleExpand,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentGreen,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.accentGreen,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _isExpanded ? Icons.keyboard_arrow_left : Icons.keyboard_arrow_right,
                  color: Colors.white,
                  size: 18,
                ),
                if (_isExpanded) ...[
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'Collapse',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                      overflow: TextOverflow.ellipsis,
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

  Widget _buildLogoutSection() {
    return Container(
      margin: const EdgeInsets.all(12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: widget.onLogout,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.red,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.white,
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.logout,
                    color: Colors.red,
                    size: 18,
                  ),
                ),
                if (_isExpanded) ...[
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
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

class DrawerMenuItem {
  final String title;
  final dynamic icon; // Can be IconData or String (image path)
  final VoidCallback? onTap;
  final List<DrawerMenuItem>? subItems;

  const DrawerMenuItem({
    required this.title,
    required this.icon,
    this.onTap,
    this.subItems,
  });
}
