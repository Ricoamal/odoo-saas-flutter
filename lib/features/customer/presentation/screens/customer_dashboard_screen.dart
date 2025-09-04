import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';
import '../../../../shared/presentation/widgets/metric_card.dart';


class CustomerDashboardScreen extends ConsumerStatefulWidget {
  const CustomerDashboardScreen({super.key});

  @override
  ConsumerState<CustomerDashboardScreen> createState() => _CustomerDashboardScreenState();
}

class _CustomerDashboardScreenState extends ConsumerState<CustomerDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(MediaQuery.of(context).size.width > 600 ? 24.0 : 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Text(
            'Welcome back!',
            style: (MediaQuery.of(context).size.width > 600 
                ? Theme.of(context).textTheme.headlineMedium 
                : Theme.of(context).textTheme.titleLarge)?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Here\'s your business overview for today',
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
                  icon: 'assets/icons/sales.png',
                  title: 'New Order',
                  color: const Color(0xFF6366F1), // Bright Indigo
                  onTap: () => context.go('/customer/sales/new-order'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/crm.png',
                  title: 'Add Lead',
                  color: const Color(0xFFEC4899), // Bright Pink
                  onTap: () => context.go('/customer/crm/new-lead'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/inventory.png',
                  title: 'Check Stock',
                  color: const Color(0xFF10B981), // Bright Emerald
                  onTap: () => context.go('/customer/inventory'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/invoicing.png',
                  title: 'Create Invoice',
                  color: const Color(0xFFF59E0B), // Bright Amber
                  onTap: () => context.go('/customer/accounting/new-invoice'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/sales.png',
                  title: 'View Sales',
                  color: const Color(0xFF8B5CF6), // Bright Purple
                  onTap: () => context.go('/customer/sales'),
                ),
                const SizedBox(width: 24),
                _buildCircularQuickAction(
                  icon: 'assets/icons/crm.png',
                  title: 'CRM Dashboard',
                  color: const Color(0xFF06B6D4), // Bright Cyan
                  onTap: () => context.go('/customer/crm'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Key Metrics
          Text(
            'Business Overview',
            style: (MediaQuery.of(context).size.width > 600 
                ? Theme.of(context).textTheme.titleLarge 
                : Theme.of(context).textTheme.titleMedium)?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.width > 600 ? 16 : 12),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 2 : 2, // 2 columns for clean layout
            crossAxisSpacing: MediaQuery.of(context).size.width > 600 ? 24 : 16,
            mainAxisSpacing: MediaQuery.of(context).size.width > 600 ? 24 : 16,
            childAspectRatio: MediaQuery.of(context).size.width > 600 ? 1.2 : 1.1, // Better aspect ratio for white cards
            children: [
              MetricCard(
                title: 'Total Sales',
                value: '\$68,575',
                change: '+12%',
                changeType: ChangeType.positive,
                icon: 'assets/icons/sales.png',
                color: AppTheme.primaryPurple,
                onTap: () => context.go('/customer/sales'),
              ),
              MetricCard(
                title: 'Active Leads',
                value: '24',
                change: '+3',
                changeType: ChangeType.positive,
                icon: 'assets/icons/crm.png',
                color: AppTheme.primaryPink,
                onTap: () => context.go('/customer/crm'),
              ),
              MetricCard(
                title: 'Opportunities',
                value: '8',
                change: '+2',
                changeType: ChangeType.positive,
                icon: 'assets/icons/sales.png',
                color: AppTheme.accentBlue,
                onTap: () => context.go('/customer/opportunities'),
              ),
              MetricCard(
                title: 'Inventory Items',
                value: '156',
                change: '+8',
                changeType: ChangeType.positive,
                icon: 'assets/icons/inventory.png',
                color: AppTheme.accentGreen,
                onTap: () => context.go('/customer/inventory'),
              ),
              MetricCard(
                title: 'Stock Movements',
                value: '23',
                change: 'Today',
                changeType: ChangeType.positive,
                icon: 'assets/icons/inventory.png',
                color: AppTheme.accentOrange,
                onTap: () => context.go('/customer/stock-movements'),
              ),
              MetricCard(
                title: 'Pending Invoices',
                value: '12',
                change: '-2',
                changeType: ChangeType.negative,
                icon: 'assets/icons/invoicing.png',
                color: AppTheme.accentYellow,
                onTap: () => context.go('/customer/accounting'),
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Recent Activity
          Text(
            'Recent Activity',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          Container(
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
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildActivityItem(
                    icon: 'assets/icons/sales.png',
                    title: 'New Order Received',
                    subtitle: 'Order #ORD-2024-001 for \$2,450',
                    time: '1 hour ago',
                    color: AppTheme.accentGreen,
                  ),
                  const Divider(),
                  _buildActivityItem(
                    icon: 'assets/icons/crm.png',
                    title: 'New Lead Created',
                    subtitle: 'John Smith from TechCorp Inc.',
                    time: '3 hours ago',
                    color: AppTheme.primaryPurple,
                  ),
                  const Divider(),
                  _buildActivityItem(
                    icon: 'assets/icons/inventory.png',
                    title: 'Low Stock Alert',
                    subtitle: 'Product XYZ is running low on stock',
                    time: '5 hours ago',
                    color: AppTheme.accentYellow,
                  ),
                  const Divider(),
                  _buildActivityItem(
                    icon: 'assets/icons/invoicing.png',
                    title: 'Payment Received',
                    subtitle: 'Invoice #INV-2024-005 paid',
                    time: '1 day ago',
                    color: AppTheme.accentGreen,
                  ),
                ],
              ),
            ),
          ),
          

        ],
      ),
    );
  }

  Widget _buildActivityItem({
    required dynamic icon, // Can be IconData or String (image path)
    required String title,
    required String subtitle,
    required String time,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: icon is IconData
                ? Icon(icon, color: color, size: 20)
                : ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      icon,
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.image_not_supported,
                          color: color,
                          size: 20,
                        );
                      },
                    ),
                  ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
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
          Text(
            time,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 12,
            ),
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
