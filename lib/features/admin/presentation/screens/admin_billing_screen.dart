import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';

class AdminBillingScreen extends ConsumerStatefulWidget {
  const AdminBillingScreen({super.key});

  @override
  ConsumerState<AdminBillingScreen> createState() => _AdminBillingScreenState();
}

class _AdminBillingScreenState extends ConsumerState<AdminBillingScreen> {
  List<Map<String, dynamic>> _billingData = [];
  bool _isLoading = true;
  String _searchQuery = '';
  String _filterStatus = 'all';
  String _filterPeriod = 'month';

  @override
  void initState() {
    super.initState();
    _loadBillingData();
  }

  Future<void> _loadBillingData() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API call
      // final apiService = ref.read(apiServiceProvider);
      // final billingData = await apiService.getAdminBillingData();
      
      // Sample data for testing
      await Future.delayed(const Duration(milliseconds: 500));
      
      final billingData = [
        {
          'id': '1',
          'provider_name': 'TechStart Kenya',
          'tenant_count': 45,
          'total_revenue': 125000.00,
          'commission_rate': 15.0,
          'commission_amount': 18750.00,
          'status': 'active',
          'last_payout': '2024-02-15T00:00:00Z',
          'next_payout': '2024-03-15T00:00:00Z',
        },
        {
          'id': '2',
          'provider_name': 'Global Solutions Ltd',
          'tenant_count': 32,
          'total_revenue': 89000.00,
          'commission_rate': 12.0,
          'commission_amount': 10680.00,
          'status': 'active',
          'last_payout': '2024-02-15T00:00:00Z',
          'next_payout': '2024-03-15T00:00:00Z',
        },
        {
          'id': '3',
          'provider_name': 'Innovation Hub',
          'tenant_count': 28,
          'total_revenue': 67000.00,
          'commission_rate': 18.0,
          'commission_amount': 12060.00,
          'status': 'pending',
          'last_payout': '2024-01-15T00:00:00Z',
          'next_payout': '2024-03-15T00:00:00Z',
        },
      ];
      
      setState(() {
        _billingData = billingData;
        _isLoading = false;
      });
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

  List<Map<String, dynamic>> get _filteredBillingData {
    return _billingData.where((item) {
      final matchesSearch = _searchQuery.isEmpty || 
          item['provider_name'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesStatus = _filterStatus == 'all' || item['status'] == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  double get _totalRevenue {
    return _billingData.fold(0.0, (sum, item) => sum + (item['total_revenue'] ?? 0));
  }

  double get _totalCommission {
    return _billingData.fold(0.0, (sum, item) => sum + (item['commission_amount'] ?? 0));
  }

  int get _totalProviders {
    return _billingData.length;
  }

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
              title: 'Admin Billing & Revenue',
              subtitle: 'Monitor platform revenue and provider commissions',
              searchHint: 'Search providers...',
              searchQuery: _searchQuery,
              onSearchChanged: (value) => setState(() => _searchQuery = value),
              filters: [
                FilterOption(
                  selectedValue: _filterStatus,
                  options: [
                    FilterItem(value: 'all', label: 'All Status', icon: Icons.filter_list),
                    FilterItem(value: 'active', label: 'Active', icon: Icons.check_circle),
                    FilterItem(value: 'pending', label: 'Pending', icon: Icons.pending),
                    FilterItem(value: 'suspended', label: 'Suspended', icon: Icons.pause_circle),
                  ],
                  onChanged: (value) => setState(() => _filterStatus = value!),
                ),
                FilterOption(
                  selectedValue: _filterPeriod,
                  options: [
                    FilterItem(value: 'month', label: 'This Month', icon: Icons.calendar_month),
                    FilterItem(value: 'quarter', label: 'This Quarter', icon: Icons.calendar_view_month),
                    FilterItem(value: 'year', label: 'This Year', icon: Icons.calendar_today),
                    FilterItem(value: 'all', label: 'All Time', icon: Icons.all_inclusive),
                  ],
                  onChanged: (value) => setState(() => _filterPeriod = value!),
                ),
              ],
              showBackButton: true,
              onBackPressed: () => context.go('/admin/dashboard'),
              actionButtonText: 'Generate Report',
              actionButtonIcon: Icons.download,
              onActionPressed: () => _generateReport(),
            ),

            // Minimal Stats Section
            Padding(
              padding: const EdgeInsets.all(24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmallScreen = constraints.maxWidth < 800;
                  
                  if (isSmallScreen) {
                    return Column(
                      children: [
                        _buildMinimalStatCard(
                          'Total Revenue',
                          '\$${(_totalRevenue / 1000).toStringAsFixed(0)}K',
                          Icons.attach_money,
                          AppTheme.accentGreen,
                        ),
                        const SizedBox(height: 16),
                        _buildMinimalStatCard(
                          'Total Commission',
                          '\$${(_totalCommission / 1000).toStringAsFixed(0)}K',
                          Icons.account_balance_wallet,
                          AppTheme.primaryPurple,
                        ),
                        const SizedBox(height: 16),
                        _buildMinimalStatCard(
                          'Active Providers',
                          _totalProviders.toString(),
                          Icons.business,
                          AppTheme.primaryPink,
                        ),
                      ],
                    );
                  } else {
                    return Row(
              children: [
                Expanded(
                          child: _buildMinimalStatCard(
                    'Total Revenue',
                    '\$${(_totalRevenue / 1000).toStringAsFixed(0)}K',
                    Icons.attach_money,
                    AppTheme.accentGreen,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                          child: _buildMinimalStatCard(
                    'Total Commission',
                    '\$${(_totalCommission / 1000).toStringAsFixed(0)}K',
                    Icons.account_balance_wallet,
                    AppTheme.primaryPurple,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                          child: _buildMinimalStatCard(
                    'Active Providers',
                    _totalProviders.toString(),
                    Icons.business,
                    AppTheme.primaryPink,
                  ),
                ),
              ],
                    );
                  }
                },
            ),
          ),

            // Billing Data List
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
                            Icons.account_balance_wallet,
                            color: AppTheme.primaryPurple,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Provider Billing',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                          Text(
                            '${_filteredBillingData.length} providers',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
                    _buildBillingDataList(),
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

  Widget _buildMinimalStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
                const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillingDataList() {
    if (_isLoading) {
      return const Padding(
        padding: EdgeInsets.all(40),
        child: Center(
          child: CircularProgressIndicator(
            color: AppTheme.primaryPurple,
          ),
        ),
      );
    }

    if (_filteredBillingData.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(40),
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                size: 64,
                color: Colors.grey[600],
              ),
              const SizedBox(height: 16),
              Text(
                'No billing data found',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[400],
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

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      itemCount: _filteredBillingData.length,
      separatorBuilder: (context, index) => const Divider(
        color: AppTheme.borderColor,
        height: 1,
      ),
      itemBuilder: (context, index) {
        final item = _filteredBillingData[index];
        return _buildBillingDataItem(item);
      },
    );
  }

  Widget _buildBillingDataItem(Map<String, dynamic> item) {
    final status = item['status'] ?? 'unknown';
    final statusColor = status == 'active' 
        ? AppTheme.accentGreen 
        : status == 'pending' 
            ? AppTheme.accentYellow 
            : AppTheme.accentRed;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          // Provider Info
          Expanded(
            flex: 3,
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
                Text(
                  item['provider_name'] ?? 'Unknown Provider',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                const SizedBox(height: 4),
                Text(
                  '${item['tenant_count']} tenants',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
          ),
          
          // Revenue
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '\$${(item['total_revenue'] ?? 0).toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.accentGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Total Revenue',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          
          // Commission
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '\$${(item['commission_amount'] ?? 0).toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.primaryPurple,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
                  '${item['commission_rate']}% commission',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[500],
              ),
            ),
          ],
        ),
          ),
          
          // Status
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Text(
                status.toUpperCase(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: statusColor,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          
          // Actions
          Expanded(
            flex: 1,
              child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
                children: [
                IconButton(
                  onPressed: () => _viewProviderDetails(item),
                  icon: const Icon(
                    Icons.visibility,
                    color: Colors.grey,
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () => _downloadInvoice(item),
                  icon: const Icon(
                    Icons.download,
                    color: Colors.grey,
                    size: 20,
              ),
            ),
          ],
            ),
          ),
        ],
      ),
    );
  }

  void _viewProviderDetails(Map<String, dynamic> item) {
    // TODO: Navigate to provider details page
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing details for ${item['provider_name']}'),
        backgroundColor: AppTheme.primaryPurple,
      ),
    );
  }

  void _downloadInvoice(Map<String, dynamic> item) {
    // TODO: Implement invoice download
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading invoice for ${item['provider_name']}'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }

  void _generateReport() {
    // TODO: Implement report generation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Generating billing report...'),
        backgroundColor: AppTheme.primaryPurple,
      ),
    );
  }
}


