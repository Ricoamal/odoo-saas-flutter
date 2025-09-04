import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';


class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width > 600 ? 24.0 : 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Text(
            'Owner Dashboard',
            style: (MediaQuery.of(context).size.width > 600 
                ? Theme.of(context).textTheme.headlineMedium 
                : Theme.of(context).textTheme.titleLarge)?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Platform overview and provider management',
            style: (MediaQuery.of(context).size.width > 600 
                ? Theme.of(context).textTheme.bodyLarge 
                : Theme.of(context).textTheme.bodyMedium)?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          
          SizedBox(height: MediaQuery.of(context).size.width > 600 ? 32 : 24),
          
          // Quick Actions
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          // Clean Circular Quick Actions Design
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCircularQuickAction(
                  icon: 'assets/icons/crm.png',
                  title: 'Manage Providers',
                  color: const Color(0xFF6366F1), // Bright Indigo
                  onTap: () => context.go('/admin/providers'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/sales.png',
                  title: 'User Management',
                  color: const Color(0xFFEC4899), // Bright Pink
                  onTap: () => context.go('/admin/users'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/invoicing.png',
                  title: 'Subscriptions',
                  color: const Color(0xFF10B981), // Bright Emerald
                  onTap: () => context.go('/admin/subscriptions'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/dashboards.png',
                  title: 'System Monitoring',
                  color: const Color(0xFFF59E0B), // Bright Amber
                  onTap: () => context.go('/admin/monitoring'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/helpdesk.png',
                  title: 'Support Center',
                  color: const Color(0xFF8B5CF6), // Bright Purple
                  onTap: () => context.go('/admin/support'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/settings.png',
                  title: 'System Controls',
                  color: const Color(0xFF06B6D4), // Bright Cyan
                  onTap: () => context.go('/admin/controls'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Key Metrics
          Text(
            'Platform Overview',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.width > 600 ? 16 : 12),
          
          // Platform Overview Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildCompactStat(
                  icon: 'assets/icons/crm.png',
                  title: 'Total Providers',
                  value: '12',
                  change: '+2',
                  changeType: ChangeType.positive,
                  color: AppTheme.primaryPurple,
                  onTap: () => context.go('/admin/providers'),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildCompactStat(
                  icon: 'assets/icons/sales.png',
                  title: 'Active Tenants',
                  value: '205',
                  change: '+12.6%',
                  changeType: ChangeType.positive,
                  color: AppTheme.primaryPink,
                  onTap: () => context.go('/admin/users'),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildCompactStat(
                  icon: 'assets/icons/invoicing.png',
                  title: 'Monthly Revenue',
                  value: '\$22,534',
                  change: '+7.4%',
                  changeType: ChangeType.positive,
                  color: AppTheme.accentGreen,
                  onTap: () => context.go('/admin/reports'),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildCompactStat(
                  icon: 'assets/icons/dashboards.png',
                  title: 'System Uptime',
                  value: '99.9%',
                  change: '+0.1%',
                  changeType: ChangeType.positive,
                  color: AppTheme.accentYellow,
                  onTap: () => context.go('/admin/monitoring'),
                ),
              ),
            ],
          ),
          

        ],
      ),
    );
  }

  Widget _buildCompactStat({
    required dynamic icon,
    required String title,
    required String value,
    required String change,
    required ChangeType changeType,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: icon is IconData
                  ? Icon(
                      icon,
                      color: color,
                      size: 18,
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        icon,
                        width: 18,
                        height: 18,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.image_not_supported,
                            color: color,
                            size: 18,
                          );
                        },
                      ),
                    ),
            ),
            const SizedBox(height: 8),
            
            // Value
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            
            // Title
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 4),
            
            // Change indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: changeType == ChangeType.positive 
                    ? AppTheme.accentGreen.withOpacity(0.1)
                    : AppTheme.accentRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                change,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: changeType == ChangeType.positive 
                      ? AppTheme.accentGreen
                      : AppTheme.accentRed,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircularQuickAction({
    required dynamic icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        // Clean Circle with Icon
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(40),
              child: Center(
                child: icon is IconData
                    ? Icon(
                        icon,
                        color: Colors.white,
                        size: 32,
                      )
                    : Image.asset(
                        icon,
                        width: 32,
                        height: 32,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.image_not_supported,
                            color: Colors.white,
                            size: 32,
                          );
                        },
                      ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Title below the circle
        SizedBox(
          width: 100,
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
