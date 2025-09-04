import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';
import '../../../../shared/presentation/widgets/metric_card.dart';


class ProviderDashboardScreen extends ConsumerStatefulWidget {
  const ProviderDashboardScreen({super.key});

  @override
  ConsumerState<ProviderDashboardScreen> createState() => _ProviderDashboardScreenState();
}

class _ProviderDashboardScreenState extends ConsumerState<ProviderDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width > 600 ? 24.0 : 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Text(
            'Provider Dashboard',
            style: (MediaQuery.of(context).size.width > 600 
                ? Theme.of(context).textTheme.headlineMedium 
                : Theme.of(context).textTheme.titleLarge)?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Manage your tenants and monitor performance',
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
                  title: 'Add Tenant',
                  color: const Color(0xFF6366F1), // Bright Indigo
                  onTap: () => context.go('/provider/tenants/new'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/sales.png',
                  title: 'View Subscriptions',
                  color: const Color(0xFFEC4899), // Bright Pink
                  onTap: () => context.go('/provider/subscriptions'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/invoicing.png',
                  title: 'Revenue Report',
                  color: const Color(0xFF10B981), // Bright Emerald
                  onTap: () => context.go('/provider/revenue'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/helpdesk.png',
                  title: 'Support Center',
                  color: const Color(0xFFF59E0B), // Bright Amber
                  onTap: () => context.go('/provider/support'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/dashboards.png',
                  title: 'Revenue Analytics',
                  color: const Color(0xFF8B5CF6), // Bright Purple
                  onTap: () => context.go('/provider/revenue-analytics'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/tenants.png',
                  title: 'Tenant Management',
                  color: const Color(0xFF06B6D4), // Bright Cyan
                  onTap: () => context.go('/provider/tenants'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Key Metrics
          Text(
            'Tenant Overview',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.width > 600 ? 16 : 12),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
            children: [
              MetricCard(
                title: 'Active Tenants',
                value: '45',
                change: '+5',
                changeType: ChangeType.positive,
                icon: 'assets/icons/crm.png',
                color: AppTheme.primaryPurple,
                onTap: () => context.go('/provider/tenants'),
              ),
              MetricCard(
                title: 'Monthly Revenue',
                value: '\$8,750',
                change: '+15.2%',
                changeType: ChangeType.positive,
                icon: 'assets/icons/sales.png',
                color: AppTheme.primaryPink,
                onTap: () => context.go('/provider/revenue'),
              ),
              MetricCard(
                title: 'Revenue Analytics',
                value: 'Detailed',
                change: 'View',
                changeType: ChangeType.positive,
                icon: 'assets/icons/dashboards.png',
                color: AppTheme.accentBlue,
                onTap: () => context.go('/provider/revenue-analytics'),
              ),
              MetricCard(
                title: 'Active Subscriptions',
                value: '42',
                change: '+3',
                changeType: ChangeType.positive,
                icon: 'assets/icons/invoicing.png',
                color: AppTheme.accentGreen,
                onTap: () => context.go('/provider/subscriptions'),
              ),
              MetricCard(
                title: 'Support Tickets',
                value: '8',
                change: '-2',
                changeType: ChangeType.negative,
                icon: 'assets/icons/helpdesk.png',
                color: AppTheme.accentYellow,
                onTap: () => context.go('/provider/support'),
              ),
            ],
          ),
          

        ],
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
