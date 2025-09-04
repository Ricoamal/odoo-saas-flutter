import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../core/theme/app_theme.dart';
import 'icon_preloader.dart';

import 'notification_badge.dart';
import 'glassmorphic_drawer.dart';

class AdminLayout extends ConsumerStatefulWidget {
  final Widget child;
  final String? title;

  const AdminLayout({super.key, required this.child, this.title});

  @override
  ConsumerState<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends ConsumerState<AdminLayout> {
  int _selectedIndex = 0;
  bool _isDrawerOpen = true;

  List<AdminNavigationItem> get _navigationItems {
    final currentUser = ref.read(currentUserProvider);
    
    if (currentUser?.isProvider == true) {
      // Provider navigation items
      return [
        AdminNavigationItem(
          title: 'Dashboard',
          icon: 'assets/icons/dashboards.png',
          route: '/provider/dashboard',
          index: 0,
        ),
        AdminNavigationItem(
          title: 'Tenants',
          icon: 'assets/icons/crm.png',
          route: '/provider/tenants',
          index: 1,
        ),
        AdminNavigationItem(
          title: 'Subscriptions',
          icon: 'assets/icons/invoicing.png',
          route: '/provider/subscriptions',
          index: 2,
        ),
        AdminNavigationItem(
          title: 'Revenue',
          icon: 'assets/icons/dashboards.png',
          route: '/provider/revenue',
          index: 3,
        ),
        AdminNavigationItem(
          title: 'Support',
          icon: 'assets/icons/support.png',
          route: '/provider/support',
          index: 4,
        ),
        AdminNavigationItem(
          title: 'Analytics',
          icon: 'assets/icons/dashboards.png',
          route: '/provider/revenue-analytics',
          index: 5,
        ),
      ];
    } else {
      // Admin navigation items
      return [
        AdminNavigationItem(
          title: 'Dashboard',
          icon: 'assets/icons/dashboards.png',
          route: '/admin/dashboard',
          index: 0,
        ),
        AdminNavigationItem(
          title: 'Providers',
          icon: 'assets/icons/crm.png',
          route: '/admin/providers',
          index: 1,
        ),
        AdminNavigationItem(
          title: 'Users',
          icon: 'assets/icons/sales.png',
          route: '/admin/users',
          index: 2,
        ),
        AdminNavigationItem(
          title: 'Subscriptions',
          icon: 'assets/icons/invoicing.png',
          route: '/admin/subscriptions',
          index: 3,
        ),
        AdminNavigationItem(
          title: 'Monitoring',
          icon: 'assets/icons/dashboards.png',
          route: '/admin/monitoring',
          index: 4,
        ),
        AdminNavigationItem(
          title: 'Billing',
          icon: 'assets/icons/invoicing.png',
          route: '/admin/billing',
          index: 5,
        ),
        AdminNavigationItem(
          title: 'Controls',
          icon: 'assets/icons/settings.png',
          route: '/admin/controls',
          index: 6,
        ),
        AdminNavigationItem(
          title: 'Reports',
          icon: 'assets/icons/dashboards.png',
          route: '/admin/reports',
          index: 7,
        ),
        AdminNavigationItem(
          title: 'Support Tickets',
          icon: 'assets/icons/support.png',
          route: '/admin/support-tickets',
          index: 8,
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(currentUserProvider);
    final themeMode = ref.watch(themeModeNotifierProvider);
    final isSmallScreen = MediaQuery.of(context).size.width < 768;

    // Determine the correct selected index based on current route
    _updateSelectedIndex();

    if (isSmallScreen) {
      return _buildMobileLayout();
    }

    return _buildDesktopLayout();
  }

  void _updateSelectedIndex() {
    final currentRoute = GoRouterState.of(context).uri.path;
    final navigationItems = _navigationItems;
    
    for (int i = 0; i < navigationItems.length; i++) {
      if (currentRoute.startsWith(navigationItems[i].route)) {
        _selectedIndex = i;
        break;
      }
    }
  }

  Widget _buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          // Side Navigation
          NavigationRail(
            extended: _isDrawerOpen,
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
      userType: 'admin',
      menuItems: menuItems,
      onLogout: _logout,
      child: Scaffold(
        body: _buildMainContent(),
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
          if (_isDrawerOpen) ...[
            const Text(
              'Odoo SaaS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const Text(
              'Admin Panel',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTrailingActions() {
    return Column(
      children: [
        IconButton(
          icon: Icon(_isDrawerOpen ? Icons.chevron_left : Icons.chevron_right),
          onPressed: () {
            setState(() {
              _isDrawerOpen = !_isDrawerOpen;
            });
          },
        ),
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
          count: 3, // Example notification count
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
                  currentUser?.name.substring(0, 1).toUpperCase() ?? 'A',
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
    // Get the current user to determine the correct profile route
    final currentUser = ref.read(currentUserProvider);
    String profileRoute = '/admin/profile'; // Default for admin
    
    if (currentUser != null) {
      if (currentUser.isProvider) {
        profileRoute = '/provider/profile';
      } else if (currentUser.isTenant) {
        profileRoute = '/customer/profile';
      }
    }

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
                  currentUser?.name ?? 'Admin User',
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
        context.go(profileRoute);
      } else if (value == 'settings') {
        _showSettingsDialog(context);
      } else if (value == 'logout') {
        _logout();
      }
      // Ignore 'divider' value
    });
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

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.darkBackground,
          title: Row(
            children: [
              Icon(
                Icons.settings,
                color: AppTheme.accentGreen,
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                'Settings',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSettingsOption(
                  Icons.notifications,
                  'Notifications',
                  'Manage notification preferences',
                  () => _showNotificationSettings(),
                ),
                const SizedBox(height: 12),
                _buildSettingsOption(
                  Icons.security,
                  'Security',
                  'Password and security settings',
                  () => _showSecuritySettings(),
                ),
                const SizedBox(height: 12),
                _buildSettingsOption(
                  Icons.palette,
                  'Appearance',
                  'Theme and display settings',
                  () => _showAppearanceSettings(),
                ),
                const SizedBox(height: 12),
                _buildSettingsOption(
                  Icons.language,
                  'Language',
                  'Language and regional settings',
                  () => _showLanguageSettings(),
                ),
                const SizedBox(height: 12),
                _buildSettingsOption(
                  Icons.privacy_tip,
                  'Privacy',
                  'Privacy and data settings',
                  () => _showPrivacySettings(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Close',
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingsOption(IconData icon, String title, String description, VoidCallback onTap) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pop();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppTheme.accentGreen,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.white.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _showNotificationSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notification settings coming soon!'),
        backgroundColor: AppTheme.accentYellow,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }

  void _showSecuritySettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Security settings coming soon!'),
        backgroundColor: AppTheme.accentYellow,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }

  void _showAppearanceSettings() {
    // Navigate directly without trying to pop
    context.go('/admin/theme-settings');
  }

  void _showLanguageSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Language settings coming soon!'),
        backgroundColor: AppTheme.accentYellow,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }

  void _showPrivacySettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Privacy settings coming soon!'),
        backgroundColor: AppTheme.accentYellow,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }
}

class AdminNavigationItem {
  final String title;
  final dynamic icon; // Can be IconData or String (image path)
  final String route;
  final int index;

  AdminNavigationItem({
    required this.title,
    required this.icon,
    required this.route,
    required this.index,
  });
}
