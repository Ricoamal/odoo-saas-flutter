import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';

class AdminControlsScreen extends ConsumerStatefulWidget {
  const AdminControlsScreen({super.key});

  @override
  ConsumerState<AdminControlsScreen> createState() => _AdminControlsScreenState();
}

class _AdminControlsScreenState extends ConsumerState<AdminControlsScreen> {
  bool _maintenanceMode = false;
  bool _debugMode = false;
  bool _autoBackup = true;
  String _selectedBackupFrequency = 'daily';
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Standardized Header
            HeaderFilters(
              title: 'Admin Controls & System',
              subtitle: 'Manage system settings, security, and administrative controls',
              searchHint: 'Search settings...',
              searchQuery: '',
              onSearchChanged: (value) {},
              filters: [],
              showBackButton: true,
              onBackPressed: () => context.go('/admin/dashboard'),
            ),

            // Controls Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // System Controls
                  _buildSectionCard(
                    'System Controls',
                    Icons.settings,
                    [
                      _buildSwitchControl(
                        'Maintenance Mode',
                        'Enable maintenance mode to restrict access',
                        _maintenanceMode,
                        (value) => setState(() => _maintenanceMode = value),
                        AppTheme.accentRed,
                      ),
                      _buildSwitchControl(
                        'Debug Mode',
                        'Enable debug logging and development features',
                        _debugMode,
                        (value) => setState(() => _debugMode = value),
                        AppTheme.accentYellow,
                      ),
                      _buildSwitchControl(
                        'Auto Backup',
                        'Automatically backup system data',
                        _autoBackup,
                        (value) => setState(() => _autoBackup = value),
                        AppTheme.accentGreen,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Backup Configuration
                  if (_autoBackup) _buildSectionCard(
                    'Backup Configuration',
                    Icons.backup,
                    [
                      _buildDropdownControl(
                        'Backup Frequency',
                        'How often to perform automatic backups',
                        _selectedBackupFrequency,
                        ['hourly', 'daily', 'weekly', 'monthly'],
                        (value) => setState(() => _selectedBackupFrequency = value!),
                      ),
                      _buildButtonControl(
                        'Manual Backup',
                        'Create a backup now',
                        Icons.backup,
                        () => _performManualBackup(),
                        AppTheme.primaryPurple,
                      ),
                      _buildButtonControl(
                        'View Backup History',
                        'Check previous backup status',
                        Icons.history,
                        () => _viewBackupHistory(),
                        AppTheme.primaryPink,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Security Controls
                  _buildSectionCard(
                    'Security Controls',
                    Icons.security,
                    [
                      _buildButtonControl(
                        'Password Policy',
                        'Configure password requirements',
                        Icons.lock,
                        () => _configurePasswordPolicy(),
                        AppTheme.accentGreen,
                      ),
                      _buildButtonControl(
                        'Session Management',
                        'Manage active user sessions',
                        Icons.people,
                        () => _manageSessions(),
                        AppTheme.primaryPurple,
                      ),
                      _buildButtonControl(
                        'Access Logs',
                        'View system access logs',
                        Icons.visibility,
                        () => _viewAccessLogs(),
                        AppTheme.primaryPink,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // System Operations
                  _buildSectionCard(
                    'System Operations',
                    Icons.build,
                    [
                      _buildButtonControl(
                        'System Health Check',
                        'Run comprehensive system diagnostics',
                        Icons.health_and_safety,
                        () => _runHealthCheck(),
                        AppTheme.accentGreen,
                      ),
                      _buildButtonControl(
                        'Cache Management',
                        'Clear system caches',
                        Icons.cleaning_services,
                        () => _clearCaches(),
                        AppTheme.accentYellow,
                      ),
                      _buildButtonControl(
                        'Database Optimization',
                        'Optimize database performance',
                        Icons.storage,
                        () => _optimizeDatabase(),
                        AppTheme.primaryPurple,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Emergency Controls
                  _buildSectionCard(
                    'Emergency Controls',
                    Icons.emergency,
                    [
                      _buildButtonControl(
                        'Emergency Shutdown',
                        'Gracefully shutdown the system',
                        Icons.power_settings_new,
                        () => _emergencyShutdown(),
                        AppTheme.accentRed,
                        isDestructive: true,
                      ),
                      _buildButtonControl(
                        'Force Restart',
                        'Force restart all services',
                        Icons.restart_alt,
                        () => _forceRestart(),
                        AppTheme.accentOrange,
                        isDestructive: true,
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),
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

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPurple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: AppTheme.primaryPurple, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          ...children.map((child) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: child,
          )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSwitchControl(String title, String subtitle, bool value, ValueChanged<bool> onChanged, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: color,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownControl(String title, String subtitle, String value, List<String> options, ValueChanged<String> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<String>(
              value: value,
              dropdownColor: AppTheme.darkBackground,
              style: const TextStyle(color: Colors.white),
              underline: const SizedBox(),
              items: options.map((option) => DropdownMenuItem(
                value: option,
                child: Text(option.capitalize()),
              )).toList(),
              onChanged: (newValue) => onChanged(newValue!),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonControl(String title, String subtitle, IconData icon, VoidCallback onTap, Color color, {bool isDestructive = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: onTap,
            icon: Icon(icon),
            label: Text(title),
            style: ElevatedButton.styleFrom(
              backgroundColor: isDestructive ? AppTheme.accentRed : color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _performManualBackup() {
    setState(() => _isLoading = true);
    
    // Simulate backup process
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Manual backup completed successfully!'),
          backgroundColor: AppTheme.accentGreen,
        ),
      );
    });
  }

  void _viewBackupHistory() {
    // TODO: Implement backup history view
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Backup history view coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _configurePasswordPolicy() {
    // TODO: Implement password policy configuration
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password policy configuration coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _manageSessions() {
    // TODO: Implement session management
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Session management coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _viewAccessLogs() {
    // TODO: Implement access logs view
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Access logs view coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _runHealthCheck() {
    setState(() => _isLoading = true);
    
    // Simulate health check
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('System health check completed! All systems operational.'),
          backgroundColor: AppTheme.accentGreen,
        ),
      );
    });
  }

  void _clearCaches() {
    setState(() => _isLoading = true);
    
    // Simulate cache clearing
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('System caches cleared successfully!'),
          backgroundColor: AppTheme.accentGreen,
        ),
      );
    });
  }

  void _optimizeDatabase() {
    setState(() => _isLoading = true);
    
    // Simulate database optimization
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Database optimization completed!'),
          backgroundColor: AppTheme.accentGreen,
        ),
      );
    });
  }

  void _emergencyShutdown() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.warning, color: AppTheme.accentRed, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Emergency Shutdown',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to perform an emergency shutdown? This will affect all users and services.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Implement emergency shutdown
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency shutdown initiated!'),
                  backgroundColor: AppTheme.accentRed,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentRed,
              foregroundColor: Colors.white,
            ),
            child: const Text('Shutdown'),
          ),
        ],
      ),
    );
  }

  void _forceRestart() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.warning, color: AppTheme.accentOrange, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Force Restart',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to force restart all services? This may cause temporary service interruption.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Implement force restart
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Force restart initiated!'),
                  backgroundColor: AppTheme.accentOrange,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentOrange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
