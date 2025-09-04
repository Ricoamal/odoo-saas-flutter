import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';

class BillingScreen extends ConsumerStatefulWidget {
  const BillingScreen({super.key});

  @override
  ConsumerState<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends ConsumerState<BillingScreen> {
  String _filterStatus = 'all';
  String _searchQuery = '';

  // Minimal stats data
  final double _totalMonthlyRevenue = 45000.00;
  final int _activeSubscriptions = 45;
  final int _pendingSubscriptions = 8;

  final List<Map<String, dynamic>> _subscriptions = [
    {
      'id': '1',
      'company_name': 'TechCorp Solutions',
      'plan': 'enterprise',
      'status': 'active',
      'amount': 2500.00,
      'next_billing': '2024-02-15',
      'users': 50,
      'contact_email': 'admin@techcorp.com',
    },
    {
      'id': '2',
      'company_name': 'StartupXYZ',
      'plan': 'pro',
      'status': 'active',
      'amount': 500.00,
      'next_billing': '2024-02-20',
      'users': 15,
      'contact_email': 'ceo@startupxyz.com',
    },
    {
      'id': '3',
      'company_name': 'Global Industries',
      'plan': 'basic',
      'status': 'pending',
      'amount': 100.00,
      'next_billing': '2024-02-25',
      'users': 5,
      'contact_email': 'manager@global.com',
    },
    {
      'id': '4',
      'company_name': 'Digital Agency',
      'plan': 'enterprise',
      'status': 'suspended',
      'amount': 3000.00,
      'next_billing': '2024-03-01',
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
              title: 'Subscriptions & Billing',
              subtitle: 'Manage tenant subscriptions and track revenue',
              searchHint: 'Search subscriptions...',
              searchQuery: _searchQuery,
              onSearchChanged: (value) => setState(() => _searchQuery = value),
              filters: [
                FilterOption(
                  selectedValue: _filterStatus,
                  options: [
                    FilterItem(value: 'all', label: 'All Status', icon: Icons.filter_list),
                    FilterItem(value: 'active', label: 'Active', icon: Icons.check_circle),
                    FilterItem(value: 'pending', label: 'Pending', icon: Icons.pending),
                    FilterItem(value: 'suspended', label: 'Suspended', icon: Icons.block),
                  ],
                  onChanged: (value) => setState(() => _filterStatus = value!),
                ),
              ],
              showBackButton: true,
              onBackPressed: () => context.go('/provider/dashboard'),
              actionButtonText: 'New Subscription',
              actionButtonIcon: Icons.add,
              onActionPressed: () => _showAddSubscriptionDialog(),
            ),

            // Stats Table
            StatsTable(
              stats: [
                StatItem(
                  title: 'Monthly Revenue',
                  value: '\$${_totalMonthlyRevenue.toStringAsFixed(0)}',
                  color: AppTheme.accentGreen,
                ),
                StatItem(
                  title: 'Active Subscriptions',
                  value: _activeSubscriptions.toString(),
                  color: AppTheme.primaryPurple,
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
      
      return matchesSearch && matchesStatus;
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
                    Icon(Icons.visibility, size: 16),
                    SizedBox(width: 8),
                    Text('View Details'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, size: 16),
                    SizedBox(width: 8),
                    Text('Edit'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'suspend',
                child: Row(
                  children: [
                    Icon(Icons.block, size: 16),
                    SizedBox(width: 8),
                    Text('Suspend'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return AppTheme.accentGreen;
      case 'pending':
        return AppTheme.accentYellow;
      case 'suspended':
        return AppTheme.accentRed;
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
