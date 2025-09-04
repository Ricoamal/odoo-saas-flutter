import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import 'icon_preloader.dart';

import 'notification_badge.dart';
import 'glassmorphic_drawer.dart';

class CustomerLayout extends ConsumerStatefulWidget {
  final Widget child;
  final String? title;

  const CustomerLayout({super.key, required this.child, this.title});

  @override
  ConsumerState<CustomerLayout> createState() => _CustomerLayoutState();
}

class _CustomerLayoutState extends ConsumerState<CustomerLayout> {
  int _selectedIndex = 0;

  final List<CustomerNavigationItem> _navigationItems = [
    CustomerNavigationItem(
      title: 'Dashboard',
      icon: 'assets/icons/dashboards.png',
      route: '/customer/dashboard',
      index: 0,
    ),
    CustomerNavigationItem(
      title: 'CRM',
      icon: 'assets/icons/crm.png',
      route: '/customer/crm',
      index: 1,
    ),
    CustomerNavigationItem(
      title: 'Opportunities',
      icon: 'assets/icons/sales.png',
      route: '/customer/opportunities',
      index: 2,
    ),
    CustomerNavigationItem(
      title: 'Sales',
      icon: 'assets/icons/screens.png',
      route: '/customer/sales',
      index: 3,
    ),
    CustomerNavigationItem(
      title: 'Inventory',
      icon: 'assets/icons/inventory.png',
      route: '/customer/inventory',
      index: 4,
    ),
    CustomerNavigationItem(
      title: 'Stock Movements',
      icon: 'assets/icons/inventory.png',
      route: '/customer/stock-movements',
      index: 5,
    ),
    CustomerNavigationItem(
      title: 'HR',
      icon: 'assets/icons/employees.png',
      route: '/customer/hr',
      index: 6,
    ),
    CustomerNavigationItem(
      title: 'Accounting',
      icon: 'assets/icons/Accounting.png',
      route: '/customer/accounting',
      index: 7,
    ),
    CustomerNavigationItem(
      title: 'Projects',
      icon: 'assets/icons/icon (1).png',
      route: '/customer/projects',
      index: 8,
    ),
    CustomerNavigationItem(
      title: 'Profile',
      icon: 'assets/icons/settings.png',
      route: '/customer/profile',
      index: 9,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 768;

    if (isSmallScreen) {
      return _buildMobileLayout();
    }

    return _buildDesktopLayout();
  }

  Widget _buildMobileLayout() {
    final menuItems = _navigationItems.map((item) => DrawerMenuItem(
      title: item.title,
      icon: item.icon, // Pass the actual icon (IconData or String)
      onTap: () {
        setState(() {
          _selectedIndex = item.index;
        });
        context.go(item.route);
      },
    )).toList();

    return GlassmorphicDrawer(
      currentModule: _navigationItems[_selectedIndex].title,
      userType: 'customer',
      menuItems: menuItems,
      onLogout: _logout,
      child: Scaffold(
        body: _buildMainContent(),
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          // Side Navigation
          NavigationRail(
            extended: true,
            minExtendedWidth: 200,
            minWidth: 72,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
              final route = _navigationItems[index].route;
              context.go(route);
            },
            destinations: _navigationItems.map((item) {
              return NavigationRailDestination(
                icon: item.icon is IconData
                    ? Icon(item.icon)
                    : Container(
                        width: 24,
                        height: 24,
                        child: Image.asset(
                          item.icon,
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.image_not_supported,
                              size: 24,
                            );
                          },
                        ),
                      ),
                selectedIcon: item.icon is IconData
                    ? Icon(item.icon, color: AppTheme.primaryPurple)
                    : Container(
                        width: 24,
                        height: 24,
                        child: Image.asset(
                          item.icon,
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.image_not_supported,
                              color: AppTheme.primaryPurple,
                              size: 24,
                            );
                          },
                        ),
                      ),
                label: Text(item.title),
              );
            }).toList(),
            leading: _buildHeader(),
            trailing: _buildTrailingActions(),
          ),
          
          // Main Content
          Expanded(
            child: _buildMainContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          IconPreloader(
            size: 48,
            child: ClipOval(
                              child: Image.asset(
                  'assets/logo.png',
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to icon if image fails to load
                  return const Icon(
                    Icons.business,
                    color: Colors.white,
                    size: 24,
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Odoo SaaS',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const Text(
            'Business Portal',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrailingActions() {
    return Column(
      children: [
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.brightness_6),
          onPressed: () {
            ref.read(themeModeNotifierProvider.notifier).toggleTheme();
          },
        ),
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: _logout,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildMainContent() {
    final isSmallScreen = MediaQuery.of(context).size.width < 768;
    
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        child: Column(
        children: [
          // Top Bar
          Container(
            padding: EdgeInsets.all(isSmallScreen ? 12 : 16), // Reduced padding for small screens
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            child: Row(
              children: [
                // Add left margin to avoid overlap with menu button on mobile
                SizedBox(width: isSmallScreen ? 70 : 0), // Reduced margin for small screens
                Expanded( // Wrap title in Expanded to prevent overflow
                  child: Text(
                    widget.title ?? _navigationItems[_selectedIndex].title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: isSmallScreen ? 18 : null, // Reduced font size for small screens
                    ),
                    overflow: TextOverflow.ellipsis, // Prevent text overflow
                  ),
                ),
                const SizedBox(width: 8), // Reduced spacing
                _buildUserInfo(),
              ],
            ),
          ),
          
          // Main Content Area
          Expanded(
            child: widget.child,
          ),
        ],
      ),
    ),
  );
  }

  Widget _buildUserInfo() {
    final currentUser = ref.watch(currentUserProvider);
    
    return Row(
      children: [
        NotificationBadge(
          count: 2, // Example notification count
          hasNotifications: true,
          onPressed: () {
            // TODO: Show notifications
          },
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => _showUserMenu(context),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.primaryPurple.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Container(
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppTheme.primaryPurple,
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: AppTheme.primaryPurple.withOpacity(0.1),
                child: Text(
                  currentUser?.name.substring(0, 1).toUpperCase() ?? 'U',
                  style: TextStyle(
                    color: AppTheme.primaryPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
  
  void _showUserMenu(BuildContext context) {
    final currentUser = ref.read(currentUserProvider);
    
    // Position the menu below the avatar
    final RenderBox button = context.findRenderObject() as RenderBox;
    final RenderBox overlay = Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
      ),
      Offset.zero & overlay.size,
    );

    showMenu(
      context: context,
      position: position,
      color: AppTheme.darkBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      items: [
        // User Info Section
        PopupMenuItem(
          value: 'user_info',
          enabled: false,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentUser?.name ?? 'User',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  currentUser?.companyName ?? 'Company',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                Text(
                  currentUser?.email ?? 'email@example.com',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        const PopupMenuItem(
          value: 'divider1',
          enabled: false,
          child: SizedBox(height: 1, child: Divider(color: Colors.white24)),
        ),
        PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(
                Icons.person_outline,
                color: Colors.white.withOpacity(0.7),
                size: 20,
              ),
              const SizedBox(width: 12),
              const Text(
                'Profile',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'settings',
          child: Row(
            children: [
              Icon(
                Icons.settings_outlined,
                color: Colors.white.withOpacity(0.7),
                size: 20,
              ),
              const SizedBox(width: 12),
              const Text(
                'Settings',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'divider2',
          enabled: false,
          child: SizedBox(height: 1, child: Divider(color: Colors.white24)),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(
                Icons.logout,
                color: AppTheme.accentRed.withOpacity(0.8),
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                'Logout',
                style: TextStyle(
                  color: AppTheme.accentRed.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ],
    ).then((value) {
      if (value == 'profile') {
        // Navigate to profile page (already exists in customer layout)
        context.go('/customer/profile');
      } else if (value == 'settings') {
        _showSettingsDialog(context);
      } else if (value == 'logout') {
        _logout();
      }
      // Ignore 'divider' value
    });
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.settings, color: AppTheme.primaryPurple, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Settings',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const SizedBox(
          width: 400,
          child: Text(
            'Settings functionality coming soon!',
            style: TextStyle(color: Colors.white70),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    try {
      await ref.read(authNotifierProvider.notifier).logout();
      if (mounted) {
        context.go('/splash');
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Logout failed: $error'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }
}

class CustomerNavigationItem {
  final String title;
  final dynamic icon; // Can be IconData or String (image path)
  final String route;
  final int index;

  CustomerNavigationItem({
    required this.title,
    required this.icon,
    required this.route,
    required this.index,
  });
}
