import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';

class SubscriptionPlansScreen extends ConsumerStatefulWidget {
  const SubscriptionPlansScreen({super.key});

  @override
  ConsumerState<SubscriptionPlansScreen> createState() => _SubscriptionPlansScreenState();
}

class _SubscriptionPlansScreenState extends ConsumerState<SubscriptionPlansScreen> {
  bool _isLoading = true;
  String _searchQuery = '';
  String _filterStatus = 'all';
  
  List<Map<String, dynamic>> _plans = [
    {
      'id': '1',
      'name': 'Basic',
      'price': 500.0,
      'billing_cycle': 'monthly',
      'features': ['Up to 10 tenants', 'Basic support', 'Standard features'],
      'active_subscribers': 45,
      'status': 'active',
      'created_at': '2024-01-15T10:30:00Z',
    },
    {
      'id': '2',
      'name': 'Professional',
      'price': 1200.0,
      'billing_cycle': 'monthly',
      'features': ['Up to 50 tenants', 'Priority support', 'Advanced features'],
      'active_subscribers': 78,
      'status': 'active',
      'created_at': '2024-01-20T14:15:00Z',
    },
    {
      'id': '3',
      'name': 'Enterprise',
      'price': 2500.0,
      'billing_cycle': 'monthly',
      'features': ['Unlimited tenants', '24/7 support', 'Custom features'],
      'active_subscribers': 33,
      'status': 'active',
      'created_at': '2024-02-01T09:45:00Z',
    },
    {
      'id': '4',
      'name': 'Starter',
      'price': 250.0,
      'billing_cycle': 'monthly',
      'features': ['Up to 5 tenants', 'Email support', 'Basic features'],
      'active_subscribers': 12,
      'status': 'draft',
      'created_at': '2024-03-01T16:20:00Z',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API call
      // final apiService = ref.read(apiServiceProvider);
      // final plans = await apiService.getSubscriptionPlans();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load plans: $e'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }

  List<Map<String, dynamic>> get _filteredPlans {
    return _plans.where((plan) {
      final matchesSearch = plan['name']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) == true;
      final matchesStatus = _filterStatus == 'all' || plan['status'] == _filterStatus;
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
                title: 'Subscription Plans',
                subtitle: 'Manage pricing tiers and subscription options',
                searchHint: 'Search plans...',
                searchQuery: _searchQuery,
                onSearchChanged: (value) => setState(() => _searchQuery = value),
                filters: [
                  FilterOption(
                    selectedValue: _filterStatus,
                    options: [
                      FilterItem(value: 'all', label: 'All Plans', icon: Icons.filter_list),
                      FilterItem(value: 'active', label: 'Active', icon: Icons.check_circle),
                      FilterItem(value: 'draft', label: 'Draft', icon: Icons.edit),
                      FilterItem(value: 'archived', label: 'Archived', icon: Icons.archive),
                    ],
                    onChanged: (value) => setState(() => _filterStatus = value!),
                  ),
                ],
                showBackButton: true,
                onBackPressed: () => context.go('/admin/billing'),
                actionButtonText: 'Create Plan',
                actionButtonIcon: Icons.add,
                onActionPressed: () => _showCreatePlanDialog(),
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
                            'Total Plans',
                            _plans.length.toString(),
                            Icons.subscriptions,
                            AppTheme.primaryPurple,
                          ),
                          const SizedBox(height: 16),
                          _buildStatCard(
                            'Active Plans',
                            _plans.where((p) => p['status'] == 'active').length.toString(),
                            Icons.check_circle,
                            AppTheme.accentGreen,
                          ),
                          const SizedBox(height: 16),
                          _buildStatCard(
                            'Total Subscribers',
                            _plans.fold<int>(0, (sum, plan) => sum + ((plan['active_subscribers'] as int?) ?? 0)).toString(),
                            Icons.people,
                            AppTheme.accentYellow,
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              'Total Plans',
                              _plans.length.toString(),
                              Icons.subscriptions,
                              AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Active Plans',
                              _plans.where((p) => p['status'] == 'active').length.toString(),
                              Icons.check_circle,
                              AppTheme.accentGreen,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Total Subscribers',
                              _plans.fold<int>(0, (sum, plan) => sum + ((plan['active_subscribers'] as int?) ?? 0)).toString(),
                              Icons.people,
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

              // Plans List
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
                                'Loading plans...',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _filteredPlans.isEmpty
                        ? _buildEmptyState()
                        : LayoutBuilder(
                            builder: (context, constraints) {
                              final isSmallScreen = constraints.maxWidth < 800;
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: isSmallScreen ? 1 : 2,
                                  childAspectRatio: isSmallScreen ? 2.5 : 2.2,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                ),
                                itemCount: _filteredPlans.length,
                                itemBuilder: (context, index) {
                                  final plan = _filteredPlans[index];
                                  return _buildPlanCard(plan);
                                },
                              );
                            },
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

  Widget _buildPlanCard(Map<String, dynamic> plan) {
    final status = plan['status'] ?? 'draft';
    final statusColor = status == 'active' 
        ? AppTheme.accentGreen 
        : status == 'draft' 
            ? AppTheme.accentYellow 
            : AppTheme.accentRed;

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
        border: Border.all(
          color: statusColor.withOpacity(0.2),
          width: 1,
        ),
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
            // Header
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
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: Colors.white.withOpacity(0.7)),
                  color: AppTheme.darkBackground,
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.white.withOpacity(0.7), size: 20),
                          const SizedBox(width: 8),
                          const Text('Edit', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'duplicate',
                      child: Row(
                        children: [
                          Icon(Icons.copy, color: Colors.white.withOpacity(0.7), size: 20),
                          const SizedBox(width: 8),
                          const Text('Duplicate', style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: status == 'active' ? 'deactivate' : 'activate',
                      child: Row(
                        children: [
                          Icon(
                            status == 'active' ? Icons.pause : Icons.play_arrow,
                            color: Colors.white.withOpacity(0.7),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            status == 'active' ? 'Deactivate' : 'Activate',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: AppTheme.accentRed, size: 20),
                          const SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: AppTheme.accentRed)),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (value) => _handlePlanAction(value, plan),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Status and Subscribers
            Row(
              children: [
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
                const SizedBox(width: 12),
                Text(
                  '${plan['active_subscribers']} subscribers',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Features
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
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: (plan['features'] as List<dynamic>).length,
                      itemBuilder: (context, index) {
                        final feature = plan['features'][index];
                        return Padding(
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
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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
                Icons.subscriptions,
                size: 60,
                color: AppTheme.primaryPurple.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No plans found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Get started by creating your first subscription plan',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _showCreatePlanDialog(),
              icon: const Icon(Icons.add),
              label: const Text('Create Plan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handlePlanAction(String action, Map<String, dynamic> plan) {
    switch (action) {
      case 'edit':
        _showEditPlanDialog(plan);
        break;
      case 'duplicate':
        _duplicatePlan(plan);
        break;
      case 'activate':
      case 'deactivate':
        _togglePlanStatus(plan);
        break;
      case 'delete':
        _showDeleteConfirmationDialog(plan);
        break;
    }
  }

  void _showCreatePlanDialog() {
    final _formKey = GlobalKey<FormState>();
    final _nameController = TextEditingController();
    final _priceController = TextEditingController();
    final _featuresController = TextEditingController();
    
    String _selectedBillingCycle = 'monthly';
    String _selectedStatus = 'draft';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.add_business, color: AppTheme.accentGreen, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Create New Plan',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Plan Name
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Plan Name *',
                      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppTheme.accentGreen),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                    ),
                    style: const TextStyle(color: Colors.white),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Plan name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Price and Billing Cycle Row
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Price *',
                            labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: AppTheme.accentGreen),
                            ),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                          ),
                          style: const TextStyle(color: Colors.white),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Price is required';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedBillingCycle,
                          decoration: InputDecoration(
                            labelText: 'Billing Cycle *',
                            labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: AppTheme.accentGreen),
                            ),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                          ),
                          dropdownColor: AppTheme.darkBackground,
                          style: const TextStyle(color: Colors.white),
                          items: [
                            DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                            DropdownMenuItem(value: 'yearly', child: Text('Yearly')),
                            DropdownMenuItem(value: 'quarterly', child: Text('Quarterly')),
                          ],
                          onChanged: (value) => _selectedBillingCycle = value!,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Billing cycle is required';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Features
                  TextFormField(
                    controller: _featuresController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Features (one per line)',
                      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppTheme.accentGreen),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 16),

                  // Status
                  DropdownButtonFormField<String>(
                    value: _selectedStatus,
                    decoration: InputDecoration(
                      labelText: 'Status *',
                      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppTheme.accentGreen),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                    ),
                    dropdownColor: AppTheme.darkBackground,
                    style: const TextStyle(color: Colors.white),
                    items: [
                      DropdownMenuItem(value: 'draft', child: Text('Draft')),
                      DropdownMenuItem(value: 'active', child: Text('Active')),
                    ],
                    onChanged: (value) => _selectedStatus = value!,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Status is required';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                Navigator.of(context).pop();
                
                try {
                  final features = _featuresController.text.trim().isEmpty 
                      ? [] 
                      : _featuresController.text.split('\n').where((f) => f.trim().isNotEmpty).toList();
                   
                  await _createPlan({
                    'name': _nameController.text.trim(),
                    'price': double.parse(_priceController.text),
                    'billing_cycle': _selectedBillingCycle,
                    'features': features,
                    'status': _selectedStatus,
                  });
                   
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Plan created successfully!'),
                      backgroundColor: AppTheme.accentGreen,
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to create plan: $e'),
                      backgroundColor: AppTheme.accentRed,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Create Plan'),
          ),
        ],
      ),
    );
  }

  void _showEditPlanDialog(Map<String, dynamic> plan) {
    final _formKey = GlobalKey<FormState>();
    final _nameController = TextEditingController(text: plan['name']);
    final _priceController = TextEditingController(text: plan['price'].toString());
    final _featuresController = TextEditingController(text: (plan['features'] as List<dynamic>).join('\n'));
    
    String _selectedBillingCycle = plan['billing_cycle'] ?? 'monthly';
    String _selectedStatus = plan['status'] ?? 'active';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.edit, color: AppTheme.accentGreen, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Edit Plan',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Plan Name
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Plan Name *',
                      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppTheme.accentGreen),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                    ),
                    style: const TextStyle(color: Colors.white),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Plan name is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Price and Billing Cycle Row
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Price *',
                            labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: AppTheme.accentGreen),
                            ),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                          ),
                          style: const TextStyle(color: Colors.white),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Price is required';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedBillingCycle,
                          decoration: InputDecoration(
                            labelText: 'Billing Cycle *',
                            labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(color: AppTheme.accentGreen),
                            ),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                          ),
                          dropdownColor: AppTheme.darkBackground,
                          style: const TextStyle(color: Colors.white),
                          items: [
                            DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                            DropdownMenuItem(value: 'yearly', child: Text('Yearly')),
                            DropdownMenuItem(value: 'quarterly', child: Text('Quarterly')),
                          ],
                          onChanged: (value) => _selectedBillingCycle = value!,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Billing cycle is required';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Features
                  TextFormField(
                    controller: _featuresController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Features (one per line)',
                      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppTheme.accentGreen),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 16),

                  // Status
                  DropdownButtonFormField<String>(
                    value: _selectedStatus,
                    decoration: InputDecoration(
                      labelText: 'Status *',
                      labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: AppTheme.accentGreen),
                      ),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                    ),
                    dropdownColor: AppTheme.darkBackground,
                    style: const TextStyle(color: Colors.white),
                    items: [
                      DropdownMenuItem(value: 'draft', child: Text('Draft')),
                      DropdownMenuItem(value: 'active', child: Text('Active')),
                      DropdownMenuItem(value: 'archived', child: Text('Archived')),
                    ],
                    onChanged: (value) => _selectedStatus = value!,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Status is required';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                Navigator.of(context).pop();
                
                try {
                  final features = _featuresController.text.trim().isEmpty 
                      ? [] 
                      : _featuresController.text.split('\n').where((f) => f.trim().isNotEmpty).toList();
                   
                  await _updatePlan(plan['id'], {
                    'name': _nameController.text.trim(),
                    'price': double.parse(_priceController.text),
                    'billing_cycle': _selectedBillingCycle,
                    'features': features,
                    'status': _selectedStatus,
                  });
                   
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Plan updated successfully!'),
                      backgroundColor: AppTheme.accentGreen,
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to update plan: $e'),
                      backgroundColor: AppTheme.accentRed,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Update Plan'),
          ),
        ],
      ),
    );
  }

  Future<void> _updatePlan(String id, Map<String, dynamic> planData) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call
    
    setState(() {
      final index = _plans.indexWhere((p) => p['id'] == id);
      if (index != -1) {
        _plans[index] = {
          ..._plans[index],
          ...planData,
          'updated_at': DateTime.now().toIso8601String(),
        };
      }
    });
  }

  void _duplicatePlan(Map<String, dynamic> plan) {
    final newPlan = {
      ...plan,
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'name': '${plan['name']} (Copy)',
      'active_subscribers': 0,
      'status': 'draft',
      'created_at': DateTime.now().toIso8601String(),
    };
    
    setState(() {
      _plans.add(newPlan);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${plan['name']} plan duplicated successfully!'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }

  void _togglePlanStatus(Map<String, dynamic> plan) {
    final newStatus = plan['status'] == 'active' ? 'draft' : 'active';
    
    setState(() {
      plan['status'] = newStatus;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${plan['name']} plan ${newStatus == 'active' ? 'activated' : 'deactivated'} successfully!'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }

  void _showDeleteConfirmationDialog(Map<String, dynamic> plan) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: Row(
          children: [
            Icon(Icons.delete_forever, color: AppTheme.accentRed, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Delete Plan',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to delete "${plan['name']}"? This action cannot be undone.',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(context).pop();
              
              try {
                await _deletePlan(plan['id']);
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Plan deleted successfully!'),
                    backgroundColor: AppTheme.accentGreen,
                  ),
                );
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Failed to delete plan: $e'),
                    backgroundColor: AppTheme.accentRed,
                  ),
                );
              }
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

  Future<void> _createPlan(Map<String, dynamic> planData) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call
    
    setState(() {
      _plans.add({
        ...planData,
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'active_subscribers': 0,
        'created_at': DateTime.now().toIso8601String(),
      });
    });
  }

  Future<void> _deletePlan(String id) async {
    // TODO: Replace with actual API call
    await Future.delayed(const Duration(seconds: 1)); // Simulate API call
    
    setState(() {
      _plans.removeWhere((p) => p['id'] == id);
    });
  }
}
