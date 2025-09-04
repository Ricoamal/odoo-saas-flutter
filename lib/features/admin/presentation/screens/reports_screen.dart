import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  String _selectedPeriod = 'month';
  String _selectedView = 'overview';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => context.go('/provider/dashboard'),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Revenue Reports & Analytics',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Track revenue performance and tenant analytics',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),

          // Period and View Selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmallScreen = constraints.maxWidth < 800;
                
                if (isSmallScreen) {
                  // Stack vertically on small screens
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButton<String>(
                              value: _selectedPeriod,
                              dropdownColor: AppTheme.darkBackground,
                              style: const TextStyle(color: Colors.white),
                              underline: const SizedBox(),
                              items: [
                                DropdownMenuItem(value: 'week', child: Text('This Week')),
                                DropdownMenuItem(value: 'month', child: Text('This Month')),
                                DropdownMenuItem(value: 'quarter', child: Text('This Quarter')),
                                DropdownMenuItem(value: 'year', child: Text('This Year')),
                              ],
                              onChanged: (value) => setState(() => _selectedPeriod = value!),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: DropdownButton<String>(
                              value: _selectedView,
                              dropdownColor: AppTheme.darkBackground,
                              style: const TextStyle(color: Colors.white),
                              underline: const SizedBox(),
                              items: [
                                DropdownMenuItem(value: 'overview', child: Text('Overview')),
                                DropdownMenuItem(value: 'revenue', child: Text('Revenue Details')),
                                DropdownMenuItem(value: 'tenants', child: Text('Tenant Performance')),
                                DropdownMenuItem(value: 'plans', child: Text('Plan Analysis')),
                              ],
                              onChanged: (value) => setState(() => _selectedView = value!),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () => _exportReport(),
                        icon: const Icon(Icons.download),
                        label: const Text('Export Report'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  // Row layout on larger screens
                  return Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButton<String>(
                          value: _selectedPeriod,
                          dropdownColor: AppTheme.darkBackground,
                          style: const TextStyle(color: Colors.white),
                          underline: const SizedBox(),
                          items: [
                            DropdownMenuItem(value: 'week', child: Text('This Week')),
                            DropdownMenuItem(value: 'month', child: Text('This Month')),
                            DropdownMenuItem(value: 'quarter', child: Text('This Quarter')),
                            DropdownMenuItem(value: 'year', child: Text('This Year')),
                          ],
                          onChanged: (value) => setState(() => _selectedPeriod = value!),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButton<String>(
                          value: _selectedView,
                          dropdownColor: AppTheme.darkBackground,
                          style: const TextStyle(color: Colors.white),
                          underline: const SizedBox(),
                          items: [
                            DropdownMenuItem(value: 'overview', child: Text('Overview')),
                            DropdownMenuItem(value: 'revenue', child: Text('Revenue Details')),
                            DropdownMenuItem(value: 'tenants', child: Text('Tenant Performance')),
                            DropdownMenuItem(value: 'plans', child: Text('Plan Analysis')),
                          ],
                          onChanged: (value) => setState(() => _selectedView = value!),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton.icon(
                        onPressed: () => _exportReport(),
                        icon: const Icon(Icons.download),
                        label: const Text('Export Report'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentGreen,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          ),

          const SizedBox(height: 24),

          // Content based on selected view
          Expanded(
            child: _buildSelectedView(),
          ),
        ],
      ),
    ),
  );
  }

  Widget _buildSelectedView() {
    switch (_selectedView) {
      case 'overview':
        return _buildOverviewView();
      case 'revenue':
        return _buildRevenueView();
      case 'tenants':
        return _buildTenantPerformanceView();
      case 'plans':
        return _buildPlanAnalysisView();
      default:
        return _buildOverviewView();
    }
  }

  Widget _buildOverviewView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Key Metrics
          Text(
            'Key Metrics',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: MediaQuery.of(context).size.width < 600 ? 1 : 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: MediaQuery.of(context).size.width < 600 ? 1.5 : 1.2,
            children: [
              _buildMetricCard(
                'Total Revenue',
                '\$45,200',
                '+12.5%',
                Icons.attach_money,
                AppTheme.accentGreen,
                true,
              ),
              _buildMetricCard(
                'Active Subscriptions',
                '42',
                '+3',
                Icons.subscriptions,
                AppTheme.primaryPurple,
                true,
              ),
              _buildMetricCard(
                'Average Revenue per Tenant',
                '\$1,076',
                '+8.2%',
                Icons.trending_up,
                AppTheme.accentYellow,
                true,
              ),
              _buildMetricCard(
                'Churn Rate',
                '2.1%',
                '-0.5%',
                Icons.trending_down,
                AppTheme.accentGreen,
                false,
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Revenue Trend
          Text(
            'Revenue Trend',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          Container(
            height: 200,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bar_chart,
                    size: 48,
                    color: Colors.white.withOpacity(0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Revenue Chart Coming Soon',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Interactive charts will be implemented here',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Top Performing Tenants
          Text(
            'Top Performing Tenants',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildTopTenantsList(),
        ],
      ),
    );
  }

  Widget _buildRevenueView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Revenue Breakdown',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          // Revenue by Plan
          _buildRevenueByPlan(),
          
          const SizedBox(height: 24),
          
          // Monthly Revenue Table
          _buildMonthlyRevenueTable(),
        ],
      ),
    );
  }

  Widget _buildTenantPerformanceView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tenant Performance Metrics',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildTenantPerformanceTable(),
        ],
      ),
    );
  }

  Widget _buildPlanAnalysisView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Subscription Plan Analysis',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildPlanAnalysisCards(),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, String change, IconData icon, Color color, bool isPositive) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
              Icon(
                isPositive ? Icons.trending_up : Icons.trending_down,
                color: isPositive ? AppTheme.accentGreen : AppTheme.accentRed,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            change,
            style: TextStyle(
              color: isPositive ? AppTheme.accentGreen : AppTheme.accentRed,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopTenantsList() {
    final topTenants = <Map<String, dynamic>>[
      {'name': 'Acme Corporation', 'revenue': 2500.00, 'plan': 'Enterprise'},
      {'name': 'TechStart Kenya', 'revenue': 1200.00, 'plan': 'Professional'},
      {'name': 'Global Solutions', 'revenue': 800.00, 'plan': 'Basic'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxWidth < 600;
          
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: topTenants.length,
            itemBuilder: (context, index) {
              final tenant = topTenants[index];
              
              if (isSmallScreen) {
                // Mobile-friendly card layout
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white.withOpacity(0.1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppTheme.primaryPurple.withOpacity(0.2),
                            child: Text(
                              (tenant['name'] as String)[0],
                              style: TextStyle(
                                color: AppTheme.primaryPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tenant['name'] as String,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  tenant['plan'] as String,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '\$${(tenant['revenue'] as double).toStringAsFixed(0)}',
                            style: TextStyle(
                              color: AppTheme.accentGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              } else {
                // Desktop list tile layout
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primaryPurple.withOpacity(0.2),
                    child: Text(
                      (tenant['name'] as String)[0],
                      style: TextStyle(
                        color: AppTheme.primaryPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    tenant['name'] as String,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    tenant['plan'] as String,
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                  trailing: Text(
                    '\$${(tenant['revenue'] as double).toStringAsFixed(0)}',
                    style: TextStyle(
                      color: AppTheme.accentGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildRevenueByPlan() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Revenue by Subscription Plan',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          LayoutBuilder(
            builder: (context, constraints) {
              final isSmallScreen = constraints.maxWidth < 600;
              
              if (isSmallScreen) {
                // Stack vertically on small screens
                return Column(
                  children: [
                    _buildPlanRevenueCard('Basic', 500.00, 8, AppTheme.accentGreen),
                    const SizedBox(height: 16),
                    _buildPlanRevenueCard('Professional', 1200.00, 25, AppTheme.primaryPink),
                    const SizedBox(height: 16),
                    _buildPlanRevenueCard('Enterprise', 2500.00, 9, AppTheme.primaryPurple),
                  ],
                );
              } else {
                // Row layout on larger screens
                return Row(
                  children: [
                    Expanded(
                      child: _buildPlanRevenueCard('Basic', 500.00, 8, AppTheme.accentGreen),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildPlanRevenueCard('Professional', 1200.00, 25, AppTheme.primaryPink),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildPlanRevenueCard('Enterprise', 2500.00, 9, AppTheme.primaryPurple),
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPlanRevenueCard(String plan, double revenue, int count, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            plan,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${revenue.toStringAsFixed(0)}',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Text(
            '$count tenants',
            style: TextStyle(
              color: color.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyRevenueTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxWidth < 600;
          
          if (isSmallScreen) {
            // Stack vertically on small screens
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Monthly Revenue Breakdown',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                
                // Mobile-friendly list view
                _buildTableRow('January 2024', '\$38,500', '+5.2%', '35'),
                _buildTableRow('February 2024', '\$42,800', '+11.2%', '38'),
                _buildTableRow('March 2024', '\$45,200', '+5.6%', '42'),
              ],
            );
          } else {
            // Desktop table layout
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    'Monthly Revenue Breakdown',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                
                // Table headers
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    border: Border(
                      bottom: BorderSide(color: Colors.white.withOpacity(0.1)),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(child: Text('Month', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                      Expanded(child: Text('Revenue', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                      Expanded(child: Text('Growth', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                      Expanded(child: Text('Tenants', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                    ],
                  ),
                ),
                
                // Sample data rows
                _buildTableRow('January 2024', '\$38,500', '+5.2%', '35'),
                _buildTableRow('February 2024', '\$42,800', '+11.2%', '38'),
                _buildTableRow('March 2024', '\$45,200', '+5.6%', '42'),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildTableRow(String month, String revenue, String growth, String tenants) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 600;
        
        if (isSmallScreen) {
          // Mobile-friendly card layout
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  month,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Revenue: $revenue',
                      style: const TextStyle(color: Colors.white),
                    ),
                    Text(
                      'Tenants: $tenants',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Growth: $growth',
                  style: TextStyle(
                    color: growth.startsWith('+') ? AppTheme.accentGreen : AppTheme.accentRed,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        } else {
          // Desktop table row layout
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white.withOpacity(0.05)),
              ),
            ),
            child: Row(
              children: [
                Expanded(child: Text(month, style: const TextStyle(color: Colors.white))),
                Expanded(child: Text(revenue, style: const TextStyle(color: Colors.white))),
                Expanded(
                  child: Text(
                    growth,
                    style: TextStyle(
                      color: growth.startsWith('+') ? AppTheme.accentGreen : AppTheme.accentRed,
                    ),
                  ),
                ),
                Expanded(child: Text(tenants, style: const TextStyle(color: Colors.white))),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildTenantPerformanceTable() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Tenant Performance Metrics',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          
          // Table headers
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              border: Border(
                bottom: BorderSide(color: Colors.white.withOpacity(0.1)),
              ),
            ),
            child: Row(
              children: [
                Expanded(child: Text('Tenant', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                Expanded(child: Text('Plan', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                Expanded(child: Text('Revenue', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                Expanded(child: Text('Status', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
                Expanded(child: Text('Performance', style: TextStyle(color: Colors.white.withOpacity(0.7)))),
              ],
            ),
          ),
          
          // Sample data rows
          _buildTenantTableRow('Acme Corporation', 'Enterprise', '\$2,500', 'Active', 'Excellent'),
          _buildTenantTableRow('TechStart Kenya', 'Professional', '\$1,200', 'Active', 'Good'),
          _buildTenantTableRow('Global Solutions', 'Basic', '\$500', 'Active', 'Average'),
          _buildTenantTableRow('Innovation Hub', 'Professional', '\$1,200', 'Suspended', 'Poor'),
        ],
      ),
    );
  }

  Widget _buildTenantTableRow(String name, String plan, String revenue, String status, String performance) {
    final statusColor = status == 'Active' ? AppTheme.accentGreen : AppTheme.accentRed;
    final performanceColor = performance == 'Excellent' ? AppTheme.accentGreen :
                           performance == 'Good' ? AppTheme.accentYellow :
                           performance == 'Average' ? AppTheme.primaryPink : AppTheme.accentRed;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
      ),
      child: Row(
        children: [
          Expanded(child: Text(name, style: const TextStyle(color: Colors.white))),
          Expanded(child: Text(plan, style: const TextStyle(color: Colors.white))),
          Expanded(child: Text(revenue, style: const TextStyle(color: Colors.white))),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status,
                style: TextStyle(color: statusColor, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: performanceColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                performance,
                style: TextStyle(color: performanceColor, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanAnalysisCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 600;
        final crossAxisCount = isSmallScreen ? 1 : 2;
        
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: isSmallScreen ? 1.5 : 1.2,
          children: [
            _buildPlanAnalysisCard(
              'Basic Plan',
              '\$500/month',
              '8 tenants',
              '16% of total',
              AppTheme.accentGreen,
            ),
            _buildPlanAnalysisCard(
              'Professional Plan',
              '\$1,200/month',
              '25 tenants',
              '50% of total',
              AppTheme.primaryPink,
            ),
            _buildPlanAnalysisCard(
              'Enterprise Plan',
              '\$2,500/month',
              '9 tenants',
              '34% of total',
              AppTheme.primaryPurple,
            ),
            _buildPlanAnalysisCard(
              'Total',
              '\$45,200/month',
              '42 tenants',
              '100% of total',
              AppTheme.accentYellow,
            ),
          ],
        );
      },
    );
  }

  Widget _buildPlanAnalysisCard(String plan, String price, String tenants, String percentage, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            plan,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            price,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tenants,
            style: TextStyle(
              color: color.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            percentage,
            style: TextStyle(
              color: color.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  void _exportReport() {
    // TODO: Implement export functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Export functionality coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }
}
