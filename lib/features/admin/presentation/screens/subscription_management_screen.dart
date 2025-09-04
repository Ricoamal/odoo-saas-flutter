import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';


class SubscriptionManagementScreen extends ConsumerStatefulWidget {
  const SubscriptionManagementScreen({super.key});

  @override
  ConsumerState<SubscriptionManagementScreen> createState() => _SubscriptionManagementScreenState();
}

class _SubscriptionManagementScreenState extends ConsumerState<SubscriptionManagementScreen> {
  String _searchQuery = '';
  String _filterStatus = 'all';
  String _filterPlan = 'all';

  // Minimal stats data
  final double _totalRevenue = 125000.00;
  final double _monthlyRecurringRevenue = 45000.00;
  final int _activeSubscriptions = 156;

  final List<Map<String, dynamic>> _subscriptions = [
    {
      'id': '1',
      'company_name': 'TechCorp Solutions',
      'plan': 'enterprise',
      'status': 'active',
      'amount': 2500.00,
      'start_date': '2024-01-15',
      'end_date': '2025-01-15',
      'users': 50,
      'contact_email': 'admin@techcorp.com',
    },
    {
      'id': '2',
      'company_name': 'StartupXYZ',
      'plan': 'pro',
      'status': 'active',
      'amount': 500.00,
      'start_date': '2024-02-01',
      'end_date': '2025-02-01',
      'users': 15,
      'contact_email': 'ceo@startupxyz.com',
    },
    {
      'id': '3',
      'company_name': 'Global Industries',
      'plan': 'basic',
      'status': 'pending',
      'amount': 100.00,
      'start_date': '2024-03-10',
      'end_date': '2025-03-10',
      'users': 5,
      'contact_email': 'manager@global.com',
    },
    {
      'id': '4',
      'company_name': 'Digital Agency',
      'plan': 'enterprise',
      'status': 'cancelled',
      'amount': 3000.00,
      'start_date': '2023-12-01',
      'end_date': '2024-12-01',
      'users': 75,
      'contact_email': 'director@digitalagency.com',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Standardized Header
            HeaderFilters(
              title: 'Subscription Management',
              subtitle: 'Manage platform subscriptions and monitor revenue',
              searchHint: 'Search subscriptions...',
              searchQuery: _searchQuery,
              onSearchChanged: (value) => setState(() => _searchQuery = value),
              filters: [
                FilterOption(
                  selectedValue: _filterStatus,
                  options: [
                    FilterItem(value: 'all', label: 'All Status', icon: Icons.filter_list),
                    FilterItem(value: 'active', label: 'Active', icon: Icons.check_circle),
                    FilterItem(value: 'cancelled', label: 'Cancelled', icon: Icons.cancel),
                    FilterItem(value: 'expired', label: 'Expired', icon: Icons.schedule),
                    FilterItem(value: 'pending', label: 'Pending', icon: Icons.pending),
                  ],
                  onChanged: (value) => setState(() => _filterStatus = value!),
                ),
                FilterOption(
                  selectedValue: _filterPlan,
                  options: [
                    FilterItem(value: 'all', label: 'All Plans', icon: Icons.list),
                    FilterItem(value: 'basic', label: 'Basic', icon: Icons.star_border),
                    FilterItem(value: 'pro', label: 'Professional', icon: Icons.star_half),
                    FilterItem(value: 'enterprise', label: 'Enterprise', icon: Icons.star),
                  ],
                  onChanged: (value) => setState(() => _filterPlan = value!),
                ),
              ],
              showBackButton: true,
              onBackPressed: () => context.go('/admin/dashboard'),
              actionButtonText: 'Add Subscription',
              actionButtonIcon: Icons.add,
              onActionPressed: () => _showAddSubscriptionDialog(),
            ),

            // Minimal Stats Section
            // Stats Table
            StatsTable(
              stats: [
                StatItem(
                  title: 'Total Revenue',
                  value: '\$${_totalRevenue.toStringAsFixed(0)}',
                  color: AppTheme.accentGreen,
                ),
                StatItem(
                  title: 'Active Subscriptions',
                  value: _activeSubscriptions.toString(),
                  color: AppTheme.primaryPurple,
                ),
                StatItem(
                  title: 'Monthly Recurring',
                  value: '\$${_monthlyRecurringRevenue.toStringAsFixed(0)}',
                  color: AppTheme.accentBlue,
                ),
              ],
            ),

            // Subscriptions List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.darkCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.borderColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        children: [
                          Icon(
                            Icons.list_alt,
                            color: AppTheme.primaryPurple,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Subscriptions',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${_subscriptions.length} total',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildSubscriptionsList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }



  Widget _buildSubscriptionsList() {
    final filteredSubscriptions = _subscriptions.where((subscription) {
      final matchesSearch = subscription['company_name']
          .toString()
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      final matchesStatus = _filterStatus == 'all' || subscription['status'] == _filterStatus;
      final matchesPlan = _filterPlan == 'all' || subscription['plan'] == _filterPlan;
      
      return matchesSearch && matchesStatus && matchesPlan;
    }).toList();

    if (filteredSubscriptions.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filteredSubscriptions.length,
      separatorBuilder: (context, index) => Divider(
        color: AppTheme.borderColor,
        height: 1,
      ),
      itemBuilder: (context, index) {
        final subscription = filteredSubscriptions[index];
        return _buildSubscriptionItem(subscription);
      },
    );
  }

  Widget _buildSubscriptionItem(Map<String, dynamic> subscription) {
    final statusColor = _getStatusColor(subscription['status']);
    final planColor = _getPlanColor(subscription['plan']);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 800;
        
        if (isSmallScreen) {
          // Stack vertically on small screens
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Company Info
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subscription['company_name'],
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subscription['contact_email'],
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuButton<String>(
                      icon: Icon(Icons.more_vert, color: Colors.grey[400]),
                      onSelected: (value) => _handleSubscriptionAction(value, subscription),
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'view',
                          child: Row(
                            children: [
                              Icon(Icons.visibility, color: Colors.white70, size: 20),
                              SizedBox(width: 8),
                              Text('View Details', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              Icon(Icons.edit, color: Colors.white70, size: 20),
                              SizedBox(width: 8),
                              Text('Edit', style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'cancel',
                          child: Row(
                            children: [
                              Icon(Icons.cancel, color: Colors.red, size: 20),
                              SizedBox(width: 8),
                              Text('Cancel', style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Plan, Status, and Amount in a row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: planColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        subscription['plan'].toString().toUpperCase(),
                        style: TextStyle(
                          color: planColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        subscription['status'].toString().toUpperCase(),
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '\$${subscription['amount'].toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.accentGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        } else {
          // Original horizontal layout for larger screens
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Company Info
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subscription['company_name'],
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subscription['contact_email'],
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[400],
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                // Plan
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: planColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      subscription['plan'].toString().toUpperCase(),
                      style: TextStyle(
                        color: planColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Status
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      subscription['status'].toString().toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Amount
                Expanded(
                  flex: 1,
                  child: Text(
                    '\$${subscription['amount'].toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.accentGreen,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Actions
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: Colors.grey[400]),
                  onSelected: (value) => _handleSubscriptionAction(value, subscription),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'view',
                      child: Row(
                        children: [
                          Icon(Icons.visibility, color: Colors.white70, size: 20),
                          SizedBox(width: 8),
                          Text('View Details', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.white70, size: 20),
                          SizedBox(width: 8),
                          Text('Edit', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'cancel',
                      child: Row(
                        children: [
                          Icon(Icons.cancel, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Text('Cancel', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return AppTheme.accentGreen;
      case 'pending':
        return AppTheme.accentYellow;
      case 'cancelled':
        return AppTheme.accentRed;
      case 'expired':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Color _getPlanColor(String plan) {
    switch (plan) {
      case 'basic':
        return Colors.blue;
      case 'pro':
        return AppTheme.primaryPurple;
      case 'enterprise':
        return AppTheme.accentGreen;
      default:
        return Colors.grey;
    }
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.subscriptions_outlined,
              size: 60,
              color: Colors.grey[600],
            ),
            const SizedBox(height: 16),
            Text(
              'No subscriptions found',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.grey[400],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search or filters',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddSubscriptionDialog() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Add Subscription functionality coming soon!'),
        backgroundColor: AppTheme.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }

  void _handleSubscriptionAction(String action, Map<String, dynamic> subscription) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action functionality coming soon!'),
        backgroundColor: AppTheme.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }
}
