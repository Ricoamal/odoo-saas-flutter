import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';

class ProviderRevenueAnalyticsScreen extends ConsumerStatefulWidget {
  const ProviderRevenueAnalyticsScreen({super.key});

  @override
  ConsumerState<ProviderRevenueAnalyticsScreen> createState() => _ProviderRevenueAnalyticsScreenState();
}

class _ProviderRevenueAnalyticsScreenState extends ConsumerState<ProviderRevenueAnalyticsScreen> {
  bool _isLoading = true;
  String _selectedPeriod = 'This Month';
  String _selectedView = 'Overview';
  String _searchQuery = '';

  final List<String> _periods = ['This Week', 'This Month', 'Last 3 Months', 'This Year'];
  final List<String> _views = ['Overview', 'Detailed', 'Comparison', 'Forecast'];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SafeArea(
      child: _isLoading ? _buildLoadingState() : _buildContent(),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(color: AppTheme.accentBlue),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with filters
          HeaderFilters(
            title: 'Revenue Reports & Analytics',
            subtitle: 'Track revenue performance and tenant analytics',
            searchHint: 'Search reports...',
            searchQuery: _searchQuery,
            onSearchChanged: (value) => setState(() => _searchQuery = value),
            filters: [
              FilterOption(
                selectedValue: _selectedPeriod,
                options: _periods.map((p) => FilterItem(value: p, label: p)).toList(),
                  onChanged: (value) {
                    setState(() => _selectedPeriod = value!);
                    _loadData();
                  },
                ),
              FilterOption(
                selectedValue: _selectedView,
                options: _views.map((v) => FilterItem(value: v, label: v)).toList(),
                  onChanged: (value) {
                  setState(() => _selectedView = value!);
                    _loadData();
                  },
                ),
              ],
            actionButtonText: 'Export Report',
            actionButtonIcon: Icons.download,
            onActionPressed: () {},
          ),
          
          const SizedBox(height: 24),
          
          // Key Metrics Section
          Text(
            'Key Metrics',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          
          // Minimal Stats Cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Expanded(
                  child: _buildMinimalStatCard(
                    'Total Revenue',
                    '\$45,200',
                    Icons.attach_money,
                    AppTheme.accentGreen,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMinimalStatCard(
                    'Active Tenants',
                    '156',
                    Icons.people,
                    AppTheme.accentBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMinimalStatCard(
                    'Avg. Revenue/Tenant',
                    '\$289',
                    Icons.analytics,
                    AppTheme.accentPurple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMinimalStatCard(
                    'Growth Rate',
                    '15.2%',
                    Icons.trending_up,
                    AppTheme.accentOrange,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Revenue Chart Section
          _buildRevenueChartSection(),
          
          const SizedBox(height: 32),
          
          // Provider Performance Section
          _buildProviderPerformanceSection(),
          
          const SizedBox(height: 32),
          
          // Revenue Breakdown Section
          _buildRevenueBreakdownSection(),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildRevenueChartSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.show_chart, color: AppTheme.accentBlue, size: 24),
              const SizedBox(width: 12),
          Text(
            'Revenue Trend',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppTheme.accentBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.accentBlue.withOpacity(0.3)),
                ),
                child: Text(
                  _selectedPeriod,
                  style: TextStyle(
                    color: AppTheme.accentBlue,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
          ),
        ],
      ),
          const SizedBox(height: 24),
          Container(
            height: 300,
      decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
                  Icon(
                    Icons.bar_chart,
                    color: AppTheme.accentBlue.withOpacity(0.5),
                    size: 48,
                  ),
            const SizedBox(height: 16),
            Text(
              'Revenue Chart',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
            ),
            const SizedBox(height: 8),
            Text(
                    'Interactive chart will be displayed here',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
            ),
          ],
        ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderPerformanceSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.business, color: AppTheme.accentGreen, size: 24),
              const SizedBox(width: 12),
              Text(
                'Provider Performance',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 32,
              columns: const [
                DataColumn(
                  label: Text('Provider', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                DataColumn(
                  label: Text('Revenue', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                DataColumn(
                  label: Text('Tenants', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                DataColumn(
                  label: Text('Growth', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                DataColumn(
                  label: Text('Status', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
              ],
              rows: [
                _buildProviderRow('TechCorp', '\$12,450', '45', '+15.2%', 'Active'),
                _buildProviderRow('CloudServe', '\$8,920', '32', '+8.7%', 'Active'),
                _buildProviderRow('DataFlow', '\$6,780', '28', '+12.3%', 'Active'),
                _buildProviderRow('NetSys', '\$5,230', '22', '+5.1%', 'Active'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildProviderRow(String name, String revenue, String tenants, String growth, String status) {
          return DataRow(
            cells: [
        DataCell(
          Text(name, style: const TextStyle(color: Colors.white)),
        ),
        DataCell(
          Text(revenue, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        ),
        DataCell(
          Text(tenants, style: const TextStyle(color: Colors.white)),
        ),
              DataCell(
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
              color: AppTheme.accentGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
              growth,
              style: TextStyle(
                color: AppTheme.accentGreen,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
                ),
              ),
              DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.accentGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: AppTheme.accentGreen,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
                ),
              ),
            ],
    );
  }

  Widget _buildRevenueBreakdownSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.pie_chart, color: AppTheme.accentPurple, size: 24),
              const SizedBox(width: 12),
                    Text(
                'Revenue Breakdown',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
                    ),
                  ],
                ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: constraints.maxWidth > 800 ? 3 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.8,
                children: [
                  _buildBreakdownCard('Subscription Revenue', '\$32,150', '71.1%', AppTheme.accentBlue),
                  _buildBreakdownCard('Service Fees', '\$8,920', '19.7%', AppTheme.accentGreen),
                  _buildBreakdownCard('Add-ons', '\$4,130', '9.2%', AppTheme.accentPurple),
                ],
              );
            },
              ),
            ],
          ),
    );
  }

  Widget _buildMinimalStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.trending_up,
            color: AppTheme.accentGreen,
            size: 14,
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownCard(String title, String amount, String percentage, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[300],
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              percentage,
              style: TextStyle(
              color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
            ),
          ),
          ),
        ],
      ),
    );
  }
}



