import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';
import '../../../../core/providers/api_provider.dart';

class ProviderDetailsScreen extends ConsumerStatefulWidget {
  final String providerId;
  
  const ProviderDetailsScreen({super.key, required this.providerId});

  @override
  ConsumerState<ProviderDetailsScreen> createState() => _ProviderDetailsScreenState();
}

class _ProviderDetailsScreenState extends ConsumerState<ProviderDetailsScreen> {
  bool _isLoading = true;
  Map<String, dynamic>? _provider;
  List<Map<String, dynamic>> _tenants = [];
  List<Map<String, dynamic>> _subscriptions = [];

  @override
  void initState() {
    super.initState();
    _loadProviderDetails();
  }

  Future<void> _loadProviderDetails() async {
    try {
      setState(() => _isLoading = true);
      
      final apiService = ref.read(apiServiceProvider);
      final provider = await apiService.getProviderDetails(widget.providerId);
      
      setState(() {
        _provider = provider;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load provider details: $e'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppTheme.darkBackground,
        body: Center(
          child: CircularProgressIndicator(color: AppTheme.primaryPurple),
        ),
      );
    }

    if (_provider == null) {
      return Scaffold(
        backgroundColor: AppTheme.darkBackground,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.grey[600]),
              const SizedBox(height: 16),
              Text(
                'Provider not found',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            HeaderFilters(
              title: 'Provider Details',
              subtitle: 'View and manage provider information',
              searchHint: 'Search...',
              searchQuery: '',
              onSearchChanged: (value) {},
              filters: [],
              showBackButton: true,
              onBackPressed: () => context.go('/admin/providers'),
              actionButtonText: 'Edit Provider',
              actionButtonIcon: Icons.edit,
              onActionPressed: () => _editProvider(),
            ),

            // Provider Information
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Basic Information Card
                  _buildInfoCard(
                    title: 'Basic Information',
                    children: [
                      _buildInfoRow('Company Name', _provider!['name'] ?? 'N/A'),
                      _buildInfoRow('Email', _provider!['email'] ?? 'N/A'),
                      _buildInfoRow('Phone', _provider!['phone'] ?? 'N/A'),
                      _buildInfoRow('Address', _provider!['address'] ?? 'N/A'),
                      _buildInfoRow('Status', _provider!['status'] ?? 'N/A'),
                      _buildInfoRow('Plan', _provider!['plan'] ?? 'N/A'),
                      _buildInfoRow('Created', _formatDate(_provider!['created_at'])),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Statistics Cards
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isSmallScreen = constraints.maxWidth < 800;
                      
                      if (isSmallScreen) {
                        return Column(
                          children: [
                            _buildStatCard('Total Tenants', '${_provider!['tenant_count'] ?? 0}', Icons.business),
                            const SizedBox(height: 16),
                            _buildStatCard('Active Subscriptions', '${_provider!['subscription_count'] ?? 0}', Icons.subscriptions),
                            const SizedBox(height: 16),
                            _buildStatCard('Monthly Revenue', '\$${_provider!['monthly_revenue']?.toStringAsFixed(0) ?? '0'}', Icons.attach_money),
                          ],
                        );
                      } else {
                        return Row(
                          children: [
                            Expanded(child: _buildStatCard('Total Tenants', '${_provider!['tenant_count'] ?? 0}', Icons.business)),
                            const SizedBox(width: 16),
                            Expanded(child: _buildStatCard('Active Subscriptions', '${_provider!['subscription_count'] ?? 0}', Icons.subscriptions)),
                            const SizedBox(width: 16),
                            Expanded(child: _buildStatCard('Monthly Revenue', '\$${_provider!['monthly_revenue']?.toStringAsFixed(0) ?? '0'}', Icons.attach_money)),
                          ],
                        );
                      }
                    },
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _toggleProviderStatus(),
                          icon: Icon(_provider!['status'] == 'active' ? Icons.pause : Icons.play_arrow),
                          label: Text(_provider!['status'] == 'active' ? 'Suspend Provider' : 'Activate Provider'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _provider!['status'] == 'active' ? AppTheme.accentRed : AppTheme.accentGreen,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _deleteProvider(),
                          icon: const Icon(Icons.delete),
                          label: const Text('Delete Provider'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.accentRed,
                            side: const BorderSide(color: AppTheme.accentRed),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primaryPurple.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: AppTheme.primaryPurple,
              size: 24,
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

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'N/A';
    }
  }

  void _editProvider() {
    context.go('/admin/providers/${widget.providerId}/edit');
  }

  void _toggleProviderStatus() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      final newStatus = _provider!['status'] == 'active' ? 'suspended' : 'active';
      
      await apiService.updateProviderStatus(widget.providerId, newStatus);
      
      // Refresh provider details
      await _loadProviderDetails();
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Provider ${newStatus == 'active' ? 'activated' : 'suspended'} successfully!'),
          backgroundColor: AppTheme.accentGreen,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update provider status: $e'),
          backgroundColor: AppTheme.accentRed,
        ),
      );
    }
  }

  void _deleteProvider() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: const Text(
          'Delete Provider',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure you want to delete this provider? This action cannot be undone.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await _confirmDeleteProvider();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentRed,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteProvider() async {
    try {
      final apiService = ref.read(apiServiceProvider);
      await apiService.deleteProvider(widget.providerId);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Provider deleted successfully!'),
          backgroundColor: AppTheme.accentGreen,
        ),
      );
      
      context.go('/admin/providers');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete provider: $e'),
          backgroundColor: AppTheme.accentRed,
        ),
      );
    }
  }
}
