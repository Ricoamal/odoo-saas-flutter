import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';

class PaymentHistoryScreen extends ConsumerStatefulWidget {
  const PaymentHistoryScreen({super.key});

  @override
  ConsumerState<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends ConsumerState<PaymentHistoryScreen> {
  bool _isLoading = true;
  String _searchQuery = '';
  String _filterStatus = 'all';
  String _selectedPeriod = 'month';
  
  List<Map<String, dynamic>> _payments = [
    {
      'id': '1',
      'provider': 'TechCorp Solutions',
      'amount': 2500.0,
      'status': 'completed',
      'date': '2024-03-15T10:30:00Z',
      'plan': 'enterprise',
      'payment_method': 'credit_card',
      'transaction_id': 'txn_123456789',
      'invoice_number': 'INV-2024-001',
    },
    {
      'id': '2',
      'provider': 'Global Innovations Ltd',
      'amount': 1800.0,
      'status': 'pending',
      'date': '2024-03-14T14:15:00Z',
      'plan': 'pro',
      'payment_method': 'bank_transfer',
      'transaction_id': 'txn_123456790',
      'invoice_number': 'INV-2024-002',
    },
    {
      'id': '3',
      'provider': 'StartupHub Kenya',
      'amount': 500.0,
      'status': 'completed',
      'date': '2024-03-13T09:45:00Z',
      'plan': 'basic',
      'payment_method': 'credit_card',
      'transaction_id': 'txn_123456791',
      'invoice_number': 'INV-2024-003',
    },
    {
      'id': '4',
      'provider': 'Digital Dynamics',
      'amount': 1200.0,
      'status': 'failed',
      'date': '2024-03-12T16:20:00Z',
      'plan': 'pro',
      'payment_method': 'credit_card',
      'transaction_id': 'txn_123456792',
      'invoice_number': 'INV-2024-004',
    },
    {
      'id': '5',
      'provider': 'Cloud Solutions Inc',
      'amount': 3000.0,
      'status': 'completed',
      'date': '2024-03-11T11:30:00Z',
      'plan': 'enterprise',
      'payment_method': 'bank_transfer',
      'transaction_id': 'txn_123456793',
      'invoice_number': 'INV-2024-005',
    },
    {
      'id': '6',
      'provider': 'Data Analytics Pro',
      'amount': 900.0,
      'status': 'pending',
      'date': '2024-03-10T13:45:00Z',
      'plan': 'pro',
      'payment_method': 'credit_card',
      'transaction_id': 'txn_123456794',
      'invoice_number': 'INV-2024-006',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  Future<void> _loadPayments() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API call
      // final apiService = ref.read(apiServiceProvider);
      // final payments = await apiService.getPaymentHistory();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load payments: $e'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }

  List<Map<String, dynamic>> get _filteredPayments {
    return _payments.where((payment) {
      final matchesSearch = payment['provider']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) == true ||
                           payment['invoice_number']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) == true;
      final matchesStatus = _filterStatus == 'all' || payment['status'] == _filterStatus;
      return matchesSearch && matchesStatus;
    }).toList();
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
                title: 'Payment History',
                subtitle: 'Track all platform transactions and payments',
                searchHint: 'Search payments...',
                searchQuery: _searchQuery,
                onSearchChanged: (value) => setState(() => _searchQuery = value),
                filters: [
                  FilterOption(
                    selectedValue: _filterStatus,
                    options: [
                      FilterItem(value: 'all', label: 'All Status', icon: Icons.filter_list),
                      FilterItem(value: 'completed', label: 'Completed', icon: Icons.check_circle),
                      FilterItem(value: 'pending', label: 'Pending', icon: Icons.pending),
                      FilterItem(value: 'failed', label: 'Failed', icon: Icons.error),
                    ],
                    onChanged: (value) => setState(() => _filterStatus = value!),
                  ),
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
                onBackPressed: () => context.go('/admin/billing'),
                actionButtonText: 'Export',
                actionButtonIcon: Icons.download,
                onActionPressed: () => _exportPayments(),
              ),

              // Stats Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmallScreen = constraints.maxWidth < 800;
                    
                    if (isSmallScreen) {
                      return Column(
                        children: [
                          _buildStatCard(
                            'Total Payments',
                            _payments.length.toString(),
                            Icons.payment,
                            AppTheme.primaryPurple,
                          ),
                          const SizedBox(height: 16),
                          _buildStatCard(
                            'Completed',
                            _payments.where((p) => p['status'] == 'completed').length.toString(),
                            Icons.check_circle,
                            AppTheme.accentGreen,
                          ),
                          const SizedBox(height: 16),
                          _buildStatCard(
                            'Total Amount',
                            '\$${_payments.fold<double>(0, (sum, payment) => sum + (payment['amount'] ?? 0)).toStringAsFixed(0)}',
                            Icons.attach_money,
                            AppTheme.accentYellow,
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              'Total Payments',
                              _payments.length.toString(),
                              Icons.payment,
                              AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Completed',
                              _payments.where((p) => p['status'] == 'completed').length.toString(),
                              Icons.check_circle,
                              AppTheme.accentGreen,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Total Amount',
                              '\$${_payments.fold<double>(0, (sum, payment) => sum + (payment['amount'] ?? 0)).toStringAsFixed(0)}',
                              Icons.attach_money,
                              AppTheme.accentYellow,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 32),

              // Payments List
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _isLoading
                    ? Container(
                        height: 200,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(
                                color: AppTheme.primaryPurple,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Loading payments...',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _filteredPayments.isEmpty
                        ? _buildEmptyState()
                        : Column(
                            children: [
                              // Table Header
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppTheme.darkCard,
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    topRight: Radius.circular(16),
                                  ),
                                  border: Border.all(color: AppTheme.borderColor),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        'Provider',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Amount',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Status',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Date',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Actions',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Payments List
                              ..._filteredPayments.map((payment) => _buildPaymentRow(payment)).toList(),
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

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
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

  Widget _buildPaymentRow(Map<String, dynamic> payment) {
    final status = payment['status'] ?? 'pending';
    final statusColor = status == 'completed' 
        ? AppTheme.accentGreen 
        : status == 'pending' 
            ? AppTheme.accentYellow 
            : AppTheme.accentRed;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          // Provider
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPurple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      (payment['provider'] ?? 'P')[0].toUpperCase(),
                      style: TextStyle(
                        color: AppTheme.primaryPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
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
                        payment['invoice_number'] ?? 'N/A',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Amount
          Expanded(
            child: Text(
              '\$${payment['amount'].toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Status
          Expanded(
            child: Container(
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
                textAlign: TextAlign.center,
              ),
            ),
          ),
          // Date
          Expanded(
            child: Text(
              _formatDate(payment['date']),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[300],
              ),
            ),
          ),
          // Actions
          Expanded(
            child: Row(
              children: [
                IconButton(
                  onPressed: () => _viewPaymentDetails(payment),
                  icon: Icon(
                    Icons.visibility,
                    color: Colors.white.withOpacity(0.7),
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () => _downloadInvoice(payment),
                  icon: Icon(
                    Icons.download,
                    color: AppTheme.accentGreen,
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

  Widget _buildEmptyState() {
    return Container(
      height: 300,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.payment,
                size: 60,
                color: AppTheme.primaryPurple.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No payments found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Payment history will appear here once transactions are processed',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.5),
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

  void _viewPaymentDetails(Map<String, dynamic> payment) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: Row(
          children: [
            Icon(Icons.payment, color: AppTheme.primaryPurple, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Payment Details',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow('Provider', payment['provider'] ?? 'N/A'),
              _buildDetailRow('Amount', '\$${payment['amount'].toStringAsFixed(0)}'),
              _buildDetailRow('Status', payment['status']?.toString().toUpperCase() ?? 'N/A'),
              _buildDetailRow('Date', _formatDate(payment['date'])),
              _buildDetailRow('Plan', payment['plan']?.toString().toUpperCase() ?? 'N/A'),
              _buildDetailRow('Payment Method', _getPaymentMethodDisplay(payment['payment_method'])),
              _buildDetailRow('Transaction ID', payment['transaction_id'] ?? 'N/A'),
              _buildDetailRow('Invoice Number', payment['invoice_number'] ?? 'N/A'),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryPurple,
              foregroundColor: Colors.white,
            ),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  String _getPaymentMethodDisplay(String? method) {
    switch (method) {
      case 'credit_card':
        return 'Credit Card';
      case 'bank_transfer':
        return 'Bank Transfer';
      case 'paypal':
        return 'PayPal';
      default:
        return method?.toUpperCase() ?? 'N/A';
    }
  }

  void _downloadInvoice(Map<String, dynamic> payment) {
    // TODO: Implement invoice download
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading invoice for ${payment['invoice_number']}...'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }

  void _exportPayments() {
    // TODO: Implement payment export
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Exporting payment data...'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }
}
