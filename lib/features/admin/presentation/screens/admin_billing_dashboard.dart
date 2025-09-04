import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';

class AdminBillingDashboard extends ConsumerStatefulWidget {
  const AdminBillingDashboard({super.key});

  @override
  ConsumerState<AdminBillingDashboard> createState() => _AdminBillingDashboardState();
}

class _AdminBillingDashboardState extends ConsumerState<AdminBillingDashboard> {
  bool _isLoading = true;
  String _selectedPeriod = 'month';
  String _selectedFilter = 'all';
  
  // Mock data for demonstration
  Map<String, dynamic> _billingData = {
    'totalRevenue': 125000.0,
    'monthlyRecurring': 45000.0,
    'activeSubscriptions': 156,
    'pendingPayments': 8900.0,
    'revenueGrowth': 12.5,
    'subscriptionGrowth': 8.2,
  };

  List<Map<String, dynamic>> _recentPayments = [
    {
      'id': '1',
      'provider': 'TechCorp Solutions',
      'amount': 2500.0,
      'status': 'completed',
      'date': '2024-03-15T10:30:00Z',
      'plan': 'enterprise',
    },
    {
      'id': '2',
      'provider': 'Global Innovations Ltd',
      'amount': 1800.0,
      'status': 'pending',
      'date': '2024-03-14T14:15:00Z',
      'plan': 'pro',
    },
    {
      'id': '3',
      'provider': 'StartupHub Kenya',
      'amount': 500.0,
      'status': 'completed',
      'date': '2024-03-13T09:45:00Z',
      'plan': 'basic',
    },
    {
      'id': '4',
      'provider': 'Digital Dynamics',
      'amount': 1200.0,
      'status': 'failed',
      'date': '2024-03-12T16:20:00Z',
      'plan': 'pro',
    },
  ];

  List<Map<String, dynamic>> _subscriptionPlans = [
    {
      'id': '1',
      'name': 'Basic',
      'price': 500.0,
      'billing_cycle': 'monthly',
      'features': ['Up to 10 tenants', 'Basic support', 'Standard features'],
      'active_subscribers': 45,
      'status': 'active',
    },
    {
      'id': '2',
      'name': 'Professional',
      'price': 1200.0,
      'billing_cycle': 'monthly',
      'features': ['Up to 50 tenants', 'Priority support', 'Advanced features'],
      'active_subscribers': 78,
      'status': 'active',
    },
    {
      'id': '3',
      'name': 'Enterprise',
      'price': 2500.0,
      'billing_cycle': 'monthly',
      'features': ['Unlimited tenants', '24/7 support', 'Custom features'],
      'active_subscribers': 33,
      'status': 'active',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadBillingData();
  }

  Future<void> _loadBillingData() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API calls
      // final apiService = ref.read(apiServiceProvider);
      // final billingData = await apiService.getAdminBillingData();
      // final payments = await apiService.getRecentPayments();
      // final plans = await apiService.getSubscriptionPlans();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load billing data: $e'),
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
                title: 'Billing & Revenue',
                subtitle: 'Manage platform revenue and subscriptions',
                searchHint: 'Search payments...',
                searchQuery: '',
                onSearchChanged: (value) {},
                filters: [
                  FilterOption(
                    selectedValue: _selectedPeriod,
                    options: [
                      FilterItem(value: 'week', label: 'This Week', icon: Icons.calendar_today),
                      FilterItem(value: 'month', label: 'This Month', icon: Icons.calendar_month),
                      FilterItem(value: 'quarter', label: 'This Quarter', icon: Icons.calendar_view_month),
                      FilterItem(value: 'year', label: 'This Year', icon: Icons.calendar_view_week),
                    ],
                    onChanged: (value) => setState(() => _selectedPeriod = value!),
                  ),
                ],
                showBackButton: true,
                onBackPressed: () => context.go('/admin/dashboard'),
                actionButtonText: 'Manage Plans',
                actionButtonIcon: Icons.settings,
                onActionPressed: () => context.go('/admin/billing/plans'),
              ),

              // Revenue Overview Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmallScreen = constraints.maxWidth < 800;
                    
                    if (isSmallScreen) {
                      return Column(
                        children: [
                          _buildRevenueCard(
                            'Total Revenue',
                            '\$${_billingData['totalRevenue'].toStringAsFixed(0)}',
                            Icons.attach_money,
                            AppTheme.primaryPurple,
                            '${_billingData['revenueGrowth']}%',
                            true,
                          ),
                          const SizedBox(height: 16),
                          _buildRevenueCard(
                            'Monthly Recurring',
                            '\$${_billingData['monthlyRecurring'].toStringAsFixed(0)}',
                            Icons.repeat,
                            AppTheme.accentGreen,
                            '${_billingData['subscriptionGrowth']}%',
                            true,
                          ),
                          const SizedBox(height: 16),
                          _buildRevenueCard(
                            'Active Subscriptions',
                            '${_billingData['activeSubscriptions']}',
                            Icons.subscriptions,
                            AppTheme.accentYellow,
                            '+12',
                            false,
                          ),
                          const SizedBox(height: 16),
                          _buildRevenueCard(
                            'Pending Payments',
                            '\$${_billingData['pendingPayments'].toStringAsFixed(0)}',
                            Icons.pending_actions,
                            AppTheme.accentRed,
                            '5',
                            false,
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildRevenueCard(
                              'Total Revenue',
                              '\$${_billingData['totalRevenue'].toStringAsFixed(0)}',
                              Icons.attach_money,
                              AppTheme.primaryPurple,
                              '${_billingData['revenueGrowth']}%',
                              true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildRevenueCard(
                              'Monthly Recurring',
                              '\$${_billingData['monthlyRecurring'].toStringAsFixed(0)}',
                              Icons.repeat,
                              AppTheme.accentGreen,
                              '${_billingData['subscriptionGrowth']}%',
                              true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildRevenueCard(
                              'Active Subscriptions',
                              '${_billingData['activeSubscriptions']}',
                              Icons.subscriptions,
                              AppTheme.accentYellow,
                              '+12',
                              false,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildRevenueCard(
                              'Pending Payments',
                              '\$${_billingData['pendingPayments'].toStringAsFixed(0)}',
                              Icons.pending_actions,
                              AppTheme.accentRed,
                              '5',
                              false,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 32),

              // Recent Payments Section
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
                            Icons.payment,
                            color: AppTheme.accentGreen,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Recent Payments',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => context.go('/admin/billing/payments'),
                          icon: const Icon(Icons.arrow_forward, color: AppTheme.accentGreen),
                          label: const Text('View All', style: TextStyle(color: AppTheme.accentGreen)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildPaymentsList(),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Subscription Plans Section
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
                            color: AppTheme.primaryPurple.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.subscriptions,
                            color: AppTheme.primaryPurple,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Subscription Plans',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => context.go('/admin/billing/plans'),
                          icon: const Icon(Icons.arrow_forward, color: AppTheme.primaryPurple),
                          label: const Text('Manage Plans', style: TextStyle(color: AppTheme.primaryPurple)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildPlansGrid(),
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

  Widget _buildRevenueCard(String title, String value, IconData icon, Color color, String trend, bool isMonetary) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.1),
            color.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.accentGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.trending_up,
                      color: AppTheme.accentGreen,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      trend,
                      style: TextStyle(
                        color: AppTheme.accentGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentsList() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: _recentPayments.map((payment) => _buildPaymentItem(payment)).toList(),
      ),
    );
  }

  Widget _buildPaymentItem(Map<String, dynamic> payment) {
    final status = payment['status'] ?? 'pending';
    final statusColor = status == 'completed' 
        ? AppTheme.accentGreen 
        : status == 'pending' 
            ? AppTheme.accentYellow 
            : AppTheme.accentRed;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.primaryPurple.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                (payment['provider'] ?? 'P')[0].toUpperCase(),
                style: TextStyle(
                  color: AppTheme.primaryPurple,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  payment['provider'] ?? 'Unknown Provider',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(payment['date']),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${payment['amount'].toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlansGrid() {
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
          itemCount: _subscriptionPlans.length,
          itemBuilder: (context, index) {
            final plan = _subscriptionPlans[index];
            return _buildPlanCard(plan);
          },
        );
      },
    );
  }

  Widget _buildPlanCard(Map<String, dynamic> plan) {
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan['name'] ?? 'Unknown Plan',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$${plan['price'].toStringAsFixed(0)}/${plan['billing_cycle']}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.accentGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.accentGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${plan['active_subscribers']} subscribers',
                    style: TextStyle(
                      color: AppTheme.accentGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Features:',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[400],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...(plan['features'] as List<dynamic>).map((feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppTheme.accentGreen,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            feature.toString(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[300],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )).toList(),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _editPlan(plan),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primaryPurple,
                  side: const BorderSide(color: AppTheme.primaryPurple),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Edit Plan'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'N/A';
    }
  }

  void _editPlan(Map<String, dynamic> plan) {
    // TODO: Navigate to edit plan screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit ${plan['name']} plan functionality coming soon!'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }
}
