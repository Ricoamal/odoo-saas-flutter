import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';
import '../../../../core/providers/api_provider.dart';

class ProviderSupportScreen extends ConsumerStatefulWidget {
  const ProviderSupportScreen({super.key});

  @override
  ConsumerState<ProviderSupportScreen> createState() => _ProviderSupportScreenState();
}

class _ProviderSupportScreenState extends ConsumerState<ProviderSupportScreen> {
  String _searchQuery = '';
  String _filterStatus = 'all';
  bool _isLoading = false;
  
  @override
  void initState() {
    super.initState();
    _loadSupportTickets();
  }
  
  final List<Map<String, dynamic>> _supportTickets = [
    {
      'id': '1',
      'title': 'Tenant Login Issues',
      'description': 'Multiple tenants reporting login problems',
      'status': 'open',
      'priority': 'high',
      'created_at': '2024-01-15T10:30:00Z',
      'tenant_name': 'TechCorp Solutions',
      'assigned_to': 'Support Team',
    },
    {
      'id': '2',
      'title': 'Billing System Error',
      'description': 'Incorrect invoice generation for enterprise clients',
      'status': 'in_progress',
      'priority': 'medium',
      'created_at': '2024-01-14T14:15:00Z',
      'tenant_name': 'Global Innovations Ltd',
      'assigned_to': 'Technical Team',
    },
    {
      'id': '3',
      'title': 'Performance Optimization',
      'description': 'Request for system performance improvements',
      'status': 'resolved',
      'priority': 'low',
      'created_at': '2024-01-13T09:45:00Z',
      'tenant_name': 'StartupHub Kenya',
      'assigned_to': 'Development Team',
    },
    {
      'id': '4',
      'title': 'API Integration Support',
      'description': 'Need assistance with custom API integration',
      'status': 'open',
      'priority': 'high',
      'created_at': '2024-01-12T16:20:00Z',
      'tenant_name': 'Digital Dynamics',
      'assigned_to': 'Support Team',
    },
  ];

  List<Map<String, dynamic>> get _filteredTickets {
    return _supportTickets.where((ticket) {
      final matchesSearch = ticket['title']
          .toString()
          .toLowerCase()
          .contains(_searchQuery.toLowerCase()) ||
          ticket['tenant_name']
              .toString()
              .toLowerCase()
              .contains(_searchQuery.toLowerCase());
      final matchesStatus = _filterStatus == 'all' || ticket['status'] == _filterStatus;
      
      return matchesSearch && matchesStatus;
    }).toList();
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
              title: 'Provider Support Center',
              subtitle: 'Manage support tickets and monitor system health',
              searchHint: 'Search tickets...',
              searchQuery: _searchQuery,
              onSearchChanged: (value) => setState(() => _searchQuery = value),
              filters: [
                FilterOption(
                  selectedValue: _filterStatus,
                  options: [
                    FilterItem(value: 'all', label: 'All'),
                    FilterItem(value: 'open', label: 'Open'),
                    FilterItem(value: 'in_progress', label: 'In Progress'),
                    FilterItem(value: 'resolved', label: 'Resolved'),
                    FilterItem(value: 'closed', label: 'Closed'),
                  ],
                  onChanged: (value) => setState(() => _filterStatus = value ?? 'all'),
                ),
              ],
              showBackButton: true,
              onBackPressed: () => context.go('/provider/dashboard'),
              actionButtonText: 'New Ticket',
              actionButtonIcon: Icons.add,
              onActionPressed: _showNewTicketDialog,
            ),

            // Support Overview Cards
            Padding(
              padding: const EdgeInsets.all(24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isSmallScreen = constraints.maxWidth < 800;
                  
                  if (isSmallScreen) {
                    return Column(
                      children: [
                        _buildSupportCard(
                          'Open Tickets',
                          _supportTickets.where((t) => t['status'] == 'open').length.toString(),
                          Icons.support_agent,
                          AppTheme.accentRed,
                        ),
                        const SizedBox(height: 16),
                        _buildSupportCard(
                          'In Progress',
                          _supportTickets.where((t) => t['status'] == 'in_progress').length.toString(),
                          Icons.work,
                          AppTheme.accentYellow,
                        ),
                        const SizedBox(height: 16),
                        _buildSupportCard(
                          'Resolved',
                          _supportTickets.where((t) => t['status'] == 'resolved').length.toString(),
                          Icons.check_circle,
                          AppTheme.accentGreen,
                        ),
                      ],
                    );
                  } else {
                    return Row(
                      children: [
                        Expanded(
                          child: _buildSupportCard(
                            'Open Tickets',
                            _supportTickets.where((t) => t['status'] == 'open').length.toString(),
                            Icons.support_agent,
                            AppTheme.accentRed,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildSupportCard(
                            'In Progress',
                            _supportTickets.where((t) => t['status'] == 'in_progress').length.toString(),
                            Icons.work,
                            AppTheme.accentYellow,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildSupportCard(
                            'Resolved',
                            _supportTickets.where((t) => t['status'] == 'resolved').length.toString(),
                            Icons.check_circle,
                            AppTheme.accentGreen,
                          ),
                        ),
                      ],
                    );
                  }
                },
              ),
            ),

            // Support Tickets List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.darkCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.borderColor),
                ),
                child: Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Text(
                            'Support Tickets',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${_filteredTickets.length} tickets',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildTicketsList(),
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

  Widget _buildSupportCard(String title, String value, IconData icon, Color color) {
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
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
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

  Widget _buildTicketsList() {
    if (_filteredTickets.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredTickets.length,
      separatorBuilder: (context, index) => Divider(
        color: AppTheme.borderColor,
        height: 1,
      ),
      itemBuilder: (context, index) {
        final ticket = _filteredTickets[index];
        return _buildTicketItem(ticket);
      },
    );
  }

  Widget _buildTicketItem(Map<String, dynamic> ticket) {
    final statusColor = _getStatusColor(ticket['status']);
    final priorityColor = _getPriorityColor(ticket['priority']);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          // Ticket Info
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket['title'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ticket['description'],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[400],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  'Tenant: ${ticket['tenant_name']}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          
          // Priority
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: priorityColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                ticket['priority'].toString().toUpperCase(),
                style: TextStyle(
                  color: priorityColor,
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
                ticket['status'].toString().replaceAll('_', ' ').toUpperCase(),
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
          
          // Actions
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: Colors.grey[400]),
            onSelected: (value) => _handleTicketAction(value, ticket),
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
                    Text('Update Status', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'assign',
                child: Row(
                  children: [
                    Icon(Icons.person_add, color: Colors.white70, size: 20),
                    SizedBox(width: 8),
                    Text('Reassign', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(40),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
              Icons.support_agent_outlined,
              size: 60,
              color: Colors.grey[600],
                  ),
                  const SizedBox(height: 16),
                  Text(
              'No support tickets found',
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'open':
        return AppTheme.accentRed;
      case 'in_progress':
        return AppTheme.accentYellow;
      case 'resolved':
        return AppTheme.accentGreen;
      case 'closed':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return AppTheme.accentRed;
      case 'medium':
        return AppTheme.accentYellow;
      case 'low':
        return AppTheme.accentGreen;
      default:
        return Colors.grey;
    }
  }

  void _showNewTicketDialog() {
    // TODO: Implement new ticket creation dialog
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
        content: Text('New ticket creation coming soon!'),
        backgroundColor: AppTheme.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }

  void _handleTicketAction(String action, Map<String, dynamic> ticket) {
    switch (action) {
      case 'view':
        _viewTicketDetails(ticket);
        break;
      case 'edit':
        _updateTicketStatus(ticket);
        break;
      case 'assign':
        _reassignTicket(ticket);
        break;
      default:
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

  void _viewTicketDetails(Map<String, dynamic> ticket) {
    // TODO: Implement ticket details view
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Viewing ticket: ${ticket['title']}'),
        backgroundColor: AppTheme.accentBlue,
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }

  void _updateTicketStatus(Map<String, dynamic> ticket) async {
    String? selectedStatus;
    
    // Show status selection dialog
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.update, color: AppTheme.accentYellow, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Update Ticket Status',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Current Status: ${ticket['status']?.toString().toUpperCase() ?? 'UNKNOWN'}',
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'New Status *',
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
                  DropdownMenuItem(value: 'open', child: Text('Open')),
                  DropdownMenuItem(value: 'in_progress', child: Text('In Progress')),
                  DropdownMenuItem(value: 'pending', child: Text('Pending')),
                  DropdownMenuItem(value: 'resolved', child: Text('Resolved')),
                  DropdownMenuItem(value: 'closed', child: Text('Closed')),
                ],
                onChanged: (value) => selectedStatus = value,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () {
              if (selectedStatus != null) {
                Navigator.of(context).pop(selectedStatus);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Update'),
          ),
        ],
      ),
    );

    if (selectedStatus != null) {
      try {
        final apiService = ref.read(apiServiceProvider);
        await apiService.updateProviderSupportTicketStatus(ticket['id'], selectedStatus!);
        
        // Refresh the tickets list
        _loadSupportTickets();
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ticket status updated successfully!'),
            backgroundColor: AppTheme.accentGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update ticket status: $e'),
            backgroundColor: AppTheme.accentRed,
            behavior: SnackBarBehavior.floating,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        );
      }
    }
  }

  void _reassignTicket(Map<String, dynamic> ticket) {
    final _formKey = GlobalKey<FormState>();
    final _assigneeController = TextEditingController();
    final _notesController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.person_add, color: AppTheme.accentYellow, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Reassign Ticket',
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
                  Text(
                    'Reassigning: ${ticket['title']}',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 16),
                  
                  // Assignee
                  TextFormField(
                    controller: _assigneeController,
                    decoration: InputDecoration(
                      labelText: 'Assign To *',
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
                        return 'Assignee is required';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  // Notes
                  TextFormField(
                    controller: _notesController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Reassignment Notes',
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
                  final apiService = ref.read(apiServiceProvider);
                  await apiService.reassignProviderSupportTicket(ticket['id'], {
                    'assignee': _assigneeController.text.trim(),
                    'notes': _notesController.text.trim(),
                  });
                  
                  // Refresh the tickets list
                  _loadSupportTickets();
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Ticket reassigned to ${_assigneeController.text.trim()}'),
                      backgroundColor: AppTheme.accentGreen,
                      behavior: SnackBarBehavior.floating,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to reassign ticket: $e'),
                      backgroundColor: AppTheme.accentRed,
                      behavior: SnackBarBehavior.floating,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentGreen,
              foregroundColor: Colors.white,
            ),
            child: const Text('Reassign'),
          ),
        ],
      ),
    );
  }

  Future<void> _loadSupportTickets() async {
    try {
      setState(() => _isLoading = true);
      
      final apiService = ref.read(apiServiceProvider);
      final tickets = await apiService.getProviderSupportTickets();
      
      setState(() {
        _supportTickets.clear();
        _supportTickets.addAll(tickets);
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load support tickets: $e'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }
}


