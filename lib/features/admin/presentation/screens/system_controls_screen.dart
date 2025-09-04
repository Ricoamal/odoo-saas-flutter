import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';

class SystemControlsScreen extends ConsumerStatefulWidget {
  const SystemControlsScreen({super.key});

  @override
  ConsumerState<SystemControlsScreen> createState() => _SystemControlsScreenState();
}

class _SystemControlsScreenState extends ConsumerState<SystemControlsScreen> {
  bool _isLoading = true;
  
  // Mock data for demonstration
  Map<String, dynamic> _systemSettings = {
    'maintenance_mode': false,
    'registration_enabled': true,
    'email_notifications': true,
    'sms_notifications': false,
    'two_factor_auth': true,
    'api_rate_limiting': true,
    'backup_frequency': 'daily',
    'log_retention_days': 30,
    'max_file_upload_size': 10,
    'session_timeout_minutes': 60,
  };

  List<Map<String, dynamic>> _securitySettings = [
    {
      'name': 'Two-Factor Authentication',
      'description': 'Require 2FA for all user accounts',
      'enabled': true,
      'category': 'security',
    },
    {
      'name': 'Password Policy',
      'description': 'Enforce strong password requirements',
      'enabled': true,
      'category': 'security',
    },
    {
      'name': 'Session Management',
      'description': 'Auto-logout inactive sessions',
      'enabled': true,
      'category': 'security',
    },
    {
      'name': 'IP Whitelisting',
      'description': 'Restrict access to specific IP addresses',
      'enabled': false,
      'category': 'security',
    },
  ];

  List<Map<String, dynamic>> _notificationSettings = [
    {
      'name': 'Email Notifications',
      'description': 'Send notifications via email',
      'enabled': true,
      'category': 'notifications',
    },
    {
      'name': 'SMS Notifications',
      'description': 'Send notifications via SMS',
      'enabled': false,
      'category': 'notifications',
    },
    {
      'name': 'Push Notifications',
      'description': 'Send push notifications to mobile apps',
      'enabled': true,
      'category': 'notifications',
    },
    {
      'name': 'System Alerts',
      'description': 'Receive system health alerts',
      'enabled': true,
      'category': 'notifications',
    },
  ];

  List<Map<String, dynamic>> _backupSettings = [
    {
      'name': 'Database Backup',
      'description': 'Automated database backups',
      'enabled': true,
      'frequency': 'daily',
      'retention': '30 days',
    },
    {
      'name': 'File Backup',
      'description': 'Backup uploaded files',
      'enabled': true,
      'frequency': 'weekly',
      'retention': '90 days',
    },
    {
      'name': 'Configuration Backup',
      'description': 'Backup system configurations',
      'enabled': true,
      'frequency': 'monthly',
      'retention': '1 year',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadSystemSettings();
  }

  Future<void> _loadSystemSettings() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API call
      // final apiService = ref.read(apiServiceProvider);
      // final settings = await apiService.getSystemSettings();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load system settings: $e'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              HeaderFilters(
                title: 'System Controls',
                subtitle: 'Manage platform settings and configurations',
                searchHint: 'Search settings...',
                searchQuery: '',
                onSearchChanged: (value) {},
                filters: [],
                showBackButton: true,
                onBackPressed: () => context.go('/admin/monitoring'),
                actionButtonText: 'Save Changes',
                actionButtonIcon: Icons.save,
                onActionPressed: () => _saveSettings(),
              ),

              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Actions',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildQuickActions(),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Security Settings
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.accentRed.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.security,
                            color: AppTheme.accentRed,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Security Settings',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildSettingsGrid(_securitySettings),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Notification Settings
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.accentYellow.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.notifications,
                            color: AppTheme.accentYellow,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Notification Settings',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildSettingsGrid(_notificationSettings),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Backup Settings
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.accentGreen.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.backup,
                            color: AppTheme.accentGreen,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Backup Settings',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildBackupSettingsGrid(),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 800;
        
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: isSmallScreen ? 2 : 4,
          childAspectRatio: isSmallScreen ? 1.5 : 2.0,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildQuickActionCard(
              'Maintenance Mode',
              Icons.build,
              AppTheme.accentYellow,
              _systemSettings['maintenance_mode'],
              (value) => setState(() => _systemSettings['maintenance_mode'] = value),
            ),
            _buildQuickActionCard(
              'Registration',
              Icons.person_add,
              AppTheme.accentGreen,
              _systemSettings['registration_enabled'],
              (value) => setState(() => _systemSettings['registration_enabled'] = value),
            ),
            _buildQuickActionCard(
              'Email Notifications',
              Icons.email,
              AppTheme.primaryPurple,
              _systemSettings['email_notifications'],
              (value) => setState(() => _systemSettings['email_notifications'] = value),
            ),
            _buildQuickActionCard(
              'API Rate Limiting',
              Icons.speed,
              AppTheme.accentRed,
              _systemSettings['api_rate_limiting'],
              (value) => setState(() => _systemSettings['api_rate_limiting'] = value),
            ),
          ],
        );
      },
    );
  }

  Widget _buildQuickActionCard(String title, IconData icon, Color color, bool value, Function(bool) onChanged) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.1),
            color.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: color,
              activeTrackColor: color.withOpacity(0.3),
              inactiveTrackColor: Colors.grey.withOpacity(0.3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsGrid(List<Map<String, dynamic>> settings) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 800;
        
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isSmallScreen ? 1 : 2,
            childAspectRatio: isSmallScreen ? 3.0 : 2.5,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: settings.length,
          itemBuilder: (context, index) {
            final setting = settings[index];
            return _buildSettingCard(setting);
          },
        );
      },
    );
  }

  Widget _buildSettingCard(Map<String, dynamic> setting) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    setting['name'] ?? 'Unknown Setting',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Switch(
                  value: setting['enabled'] ?? false,
                  onChanged: (value) {
                    setState(() {
                      setting['enabled'] = value;
                    });
                  },
                  activeColor: AppTheme.accentGreen,
                  activeTrackColor: AppTheme.accentGreen.withOpacity(0.3),
                  inactiveTrackColor: Colors.grey.withOpacity(0.3),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              setting['description'] ?? 'No description available',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackupSettingsGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 800;
        
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isSmallScreen ? 1 : 3,
            childAspectRatio: isSmallScreen ? 2.5 : 2.0,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _backupSettings.length,
          itemBuilder: (context, index) {
            final setting = _backupSettings[index];
            return _buildBackupSettingCard(setting);
          },
        );
      },
    );
  }

  Widget _buildBackupSettingCard(Map<String, dynamic> setting) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    setting['name'] ?? 'Unknown Setting',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Switch(
                  value: setting['enabled'] ?? false,
                  onChanged: (value) {
                    setState(() {
                      setting['enabled'] = value;
                    });
                  },
                  activeColor: AppTheme.accentGreen,
                  activeTrackColor: AppTheme.accentGreen.withOpacity(0.3),
                  inactiveTrackColor: Colors.grey.withOpacity(0.3),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              setting['description'] ?? 'No description available',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[400],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Frequency',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        setting['frequency'] ?? 'N/A',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Retention',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        setting['retention'] ?? 'N/A',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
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
    );
  }

  void _saveSettings() {
    // TODO: Implement save settings functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Settings saved successfully!'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }
}
