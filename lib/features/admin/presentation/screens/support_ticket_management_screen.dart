import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';

class SupportTicketManagementScreen extends ConsumerStatefulWidget {
  const SupportTicketManagementScreen({super.key});

  @override
  ConsumerState<SupportTicketManagementScreen> createState() => _SupportTicketManagementScreenState();
}

class _SupportTicketManagementScreenState extends ConsumerState<SupportTicketManagementScreen> {
  bool _isLoading = true;
  String _searchQuery = '';
  String _filterStatus = 'all';
  String _filterPriority = 'all';
  String _filterCategory = 'all';
  
  List<Map<String, dynamic>> _tickets = [
    {
      'id': '1',
      'title': 'Payment processing issue',
      'description': 'Unable to process monthly subscription payment',
      'user': 'TechCorp Solutions',
      'user_email': 'admin@techcorp.com',
      'status': 'open',
      'priority': 'high',
      'category': 'billing',
      'created_at': '2024-03-15T10:30:00Z',
      'updated_at': '2024-03-15T14:20:00Z',
      'assigned_to': 'Sarah Johnson',
      'assigned_to_id': '1',
      'response_time': 3.8,
      'messages': [
        {
          'id': '1',
          'sender': 'TechCorp Solutions',
          'message': 'We are experiencing issues with our payment processing. Can you help?',
          'timestamp': '2024-03-15T10:30:00Z',
          'type': 'user',
        },
        {
          'id': '2',
          'sender': 'Sarah Johnson',
          'message': 'I understand the issue. Let me investigate this for you.',
          'timestamp': '2024-03-15T14:20:00Z',
          'type': 'agent',
        },
      ],
    },
    {
      'id': '2',
      'title': 'Feature request: Advanced reporting',
      'description': 'Need advanced analytics and reporting capabilities',
      'user': 'Global Innovations Ltd',
      'user_email': 'manager@globalinnovations.com',
      'status': 'in_progress',
      'priority': 'medium',
      'category': 'feature_request',
      'created_at': '2024-03-14T14:15:00Z',
      'updated_at': '2024-03-15T09:30:00Z',
      'assigned_to': 'Mike Chen',
      'assigned_to_id': '2',
      'response_time': 1.2,
      'messages': [
        {
          'id': '1',
          'sender': 'Global Innovations Ltd',
          'message': 'We would like to request advanced reporting features for our analytics dashboard.',
          'timestamp': '2024-03-14T14:15:00Z',
          'type': 'user',
        },
        {
          'id': '2',
          'sender': 'Mike Chen',
          'message': 'Thank you for the request. I\'ll forward this to our product team for review.',
          'timestamp': '2024-03-15T09:30:00Z',
          'type': 'agent',
        },
      ],
    },
    {
      'id': '3',
      'title': 'Login authentication problem',
      'description': 'Users cannot log in to their accounts',
      'user': 'StartupHub Kenya',
      'user_email': 'support@startuphub.co.ke',
      'status': 'resolved',
      'priority': 'high',
      'category': 'technical',
      'created_at': '2024-03-13T09:45:00Z',
      'updated_at': '2024-03-14T16:00:00Z',
      'assigned_to': 'Sarah Johnson',
      'assigned_to_id': '1',
      'response_time': 0.8,
      'messages': [
        {
          'id': '1',
          'sender': 'StartupHub Kenya',
          'message': 'Our team members are unable to log in to their accounts.',
          'timestamp': '2024-03-13T09:45:00Z',
          'type': 'user',
        },
        {
          'id': '2',
          'sender': 'Sarah Johnson',
          'message': 'I\'ve identified the issue. It was related to our recent security update.',
          'timestamp': '2024-03-13T10:30:00Z',
          'type': 'agent',
        },
        {
          'id': '3',
          'sender': 'Sarah Johnson',
          'message': 'The issue has been resolved. Please try logging in again.',
          'timestamp': '2024-03-14T16:00:00Z',
          'type': 'agent',
        },
      ],
    },
    {
      'id': '4',
      'title': 'Subscription upgrade inquiry',
      'description': 'Interested in upgrading to Enterprise plan',
      'user': 'Digital Dynamics',
      'user_email': 'sales@digitaldynamics.com',
      'status': 'open',
      'priority': 'low',
      'category': 'billing',
      'created_at': '2024-03-12T16:20:00Z',
      'updated_at': '2024-03-12T16:20:00Z',
      'assigned_to': 'Emma Rodriguez',
      'assigned_to_id': '3',
      'response_time': 24.0,
      'messages': [
        {
          'id': '1',
          'sender': 'Digital Dynamics',
          'message': 'We are interested in upgrading to the Enterprise plan. Can you provide more details?',
          'timestamp': '2024-03-12T16:20:00Z',
          'type': 'user',
        },
      ],
    },
    {
      'id': '5',
      'title': 'API integration support',
      'description': 'Need help with API documentation and integration',
      'user': 'Cloud Solutions Inc',
      'user_email': 'dev@cloudsolutions.com',
      'status': 'in_progress',
      'priority': 'medium',
      'category': 'technical',
      'created_at': '2024-03-11T11:30:00Z',
      'updated_at': '2024-03-12T10:15:00Z',
      'assigned_to': 'Mike Chen',
      'assigned_to_id': '2',
      'response_time': 2.5,
      'messages': [
        {
          'id': '1',
          'sender': 'Cloud Solutions Inc',
          'message': 'We need help with API integration. The documentation seems incomplete.',
          'timestamp': '2024-03-11T11:30:00Z',
          'type': 'user',
        },
        {
          'id': '2',
          'sender': 'Mike Chen',
          'message': 'I\'ll provide you with updated API documentation and integration examples.',
          'timestamp': '2024-03-12T10:15:00Z',
          'type': 'agent',
        },
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadTickets();
  }

  Future<void> _loadTickets() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API call
      // final apiService = ref.read(apiServiceProvider);
      // final tickets = await apiService.getSupportTickets();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load tickets: $e'),
            backgroundColor: AppTheme.accentRed,
          ),
        );
      }
    }
  }

  List<Map<String, dynamic>> get _filteredTickets {
    return _tickets.where((ticket) {
      final matchesSearch = ticket['title']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) == true ||
                           ticket['user']?.toString().toLowerCase().contains(_searchQuery.toLowerCase()) == true;
      final matchesStatus = _filterStatus == 'all' || ticket['status'] == _filterStatus;
      final matchesPriority = _filterPriority == 'all' || ticket['priority'] == _filterPriority;
      final matchesCategory = _filterCategory == 'all' || ticket['category'] == _filterCategory;
      return matchesSearch && matchesStatus && matchesPriority && matchesCategory;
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
                title: 'Support Tickets',
                subtitle: 'Manage and resolve customer support tickets',
                searchHint: 'Search tickets...',
                searchQuery: _searchQuery,
                onSearchChanged: (value) => setState(() => _searchQuery = value),
                filters: [
                  FilterOption(
                    selectedValue: _filterStatus,
                    options: [
                      FilterItem(value: 'all', label: 'All Status', icon: Icons.filter_list),
                      FilterItem(value: 'open', label: 'Open', icon: Icons.pending_actions),
                      FilterItem(value: 'in_progress', label: 'In Progress', icon: Icons.work),
                      FilterItem(value: 'resolved', label: 'Resolved', icon: Icons.check_circle),
                      FilterItem(value: 'closed', label: 'Closed', icon: Icons.close),
                    ],
                    onChanged: (value) => setState(() => _filterStatus = value!),
                  ),
                  FilterOption(
                    selectedValue: _filterPriority,
                    options: [
                      FilterItem(value: 'all', label: 'All Priority', icon: Icons.priority_high),
                      FilterItem(value: 'high', label: 'High', icon: Icons.error),
                      FilterItem(value: 'medium', label: 'Medium', icon: Icons.warning),
                      FilterItem(value: 'low', label: 'Low', icon: Icons.info),
                    ],
                    onChanged: (value) => setState(() => _filterPriority = value!),
                  ),
                  FilterOption(
                    selectedValue: _filterCategory,
                    options: [
                      FilterItem(value: 'all', label: 'All Categories', icon: Icons.category),
                      FilterItem(value: 'technical', label: 'Technical', icon: Icons.computer),
                      FilterItem(value: 'billing', label: 'Billing', icon: Icons.payment),
                      FilterItem(value: 'feature_request', label: 'Feature Request', icon: Icons.lightbulb),
                      FilterItem(value: 'general', label: 'General', icon: Icons.help),
                    ],
                    onChanged: (value) => setState(() => _filterCategory = value!),
                  ),
                ],
                showBackButton: true,
                onBackPressed: () => context.go('/admin/support'),
                actionButtonText: 'Create Ticket',
                actionButtonIcon: Icons.add,
                onActionPressed: () => _showCreateTicketDialog(),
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
                            'Total Tickets',
                            _tickets.length.toString(),
                            Icons.support_agent,
                            AppTheme.primaryPurple,
                          ),
                          const SizedBox(height: 16),
                          _buildStatCard(
                            'Open Tickets',
                            _tickets.where((t) => t['status'] == 'open').length.toString(),
                            Icons.pending_actions,
                            AppTheme.accentYellow,
                          ),
                          const SizedBox(height: 16),
                          _buildStatCard(
                            'Avg Response Time',
                            '${_tickets.fold<double>(0, (sum, ticket) => sum + (ticket['response_time'] ?? 0)) / _tickets.length}',
                            Icons.timer,
                            AppTheme.accentGreen,
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              'Total Tickets',
                              _tickets.length.toString(),
                              Icons.support_agent,
                              AppTheme.primaryPurple,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Open Tickets',
                              _tickets.where((t) => t['status'] == 'open').length.toString(),
                              Icons.pending_actions,
                              AppTheme.accentYellow,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard(
                              'Avg Response Time',
                              '${(_tickets.fold<double>(0, (sum, ticket) => sum + (ticket['response_time'] ?? 0)) / _tickets.length).toStringAsFixed(1)}h',
                              Icons.timer,
                              AppTheme.accentGreen,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 32),

              // Tickets List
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
                                'Loading tickets...',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _filteredTickets.isEmpty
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
                                      flex: 3,
                                      child: Text(
                                        'Ticket',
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
                                        'Priority',
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          color: Colors.grey[400],
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Assigned',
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
                              // Tickets List
                              ..._filteredTickets.map((ticket) => _buildTicketRow(ticket)).toList(),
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

  Widget _buildTicketRow(Map<String, dynamic> ticket) {
    final status = ticket['status'] ?? 'open';
    final priority = ticket['priority'] ?? 'medium';
    
    final statusColor = status == 'resolved' 
        ? AppTheme.accentGreen 
        : status == 'in_progress' 
            ? AppTheme.accentYellow 
            : AppTheme.accentRed;
            
    final priorityColor = priority == 'high' 
        ? AppTheme.accentRed 
        : priority == 'medium' 
            ? AppTheme.accentYellow 
            : AppTheme.accentGreen;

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
          // Ticket Info
          Expanded(
            flex: 3,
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
                      (ticket['user'] ?? 'U')[0].toUpperCase(),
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
                        ticket['title'] ?? 'Unknown Ticket',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        ticket['user'] ?? 'Unknown User',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(ticket['created_at']),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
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
                status.replaceAll('_', ' ').toUpperCase(),
                style: TextStyle(
                  color: statusColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          // Priority
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: priorityColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                priority.toUpperCase(),
                style: TextStyle(
                  color: priorityColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          // Assigned
          Expanded(
            child: Text(
              ticket['assigned_to'] ?? 'Unassigned',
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
                  onPressed: () => _viewTicketDetails(ticket),
                  icon: Icon(
                    Icons.visibility,
                    color: Colors.white.withOpacity(0.7),
                    size: 20,
                  ),
                ),
                IconButton(
                  onPressed: () => _assignTicket(ticket),
                  icon: Icon(
                    Icons.person_add,
                    color: AppTheme.accentGreen,
                    size: 20,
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
                      value: 'close',
                      child: Row(
                        children: [
                          Icon(Icons.close, color: AppTheme.accentRed, size: 20),
                          const SizedBox(width: 8),
                          Text('Close', style: TextStyle(color: AppTheme.accentRed)),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (value) => _handleTicketAction(value, ticket),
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
                Icons.support_agent,
                size: 60,
                color: AppTheme.primaryPurple.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No tickets found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Support tickets will appear here when customers submit requests',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => _showCreateTicketDialog(),
              icon: const Icon(Icons.add),
              label: const Text('Create Ticket'),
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

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'N/A';
    }
  }

  void _viewTicketDetails(Map<String, dynamic> ticket) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: Row(
          children: [
            Icon(Icons.support_agent, color: AppTheme.primaryPurple, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Ticket Details',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SizedBox(
          width: 600,
          height: 400,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ticket Info
              Text(
                ticket['title'] ?? 'Unknown Ticket',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ticket['description'] ?? 'No description provided',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[300],
                ),
              ),
              const SizedBox(height: 16),
              
              // Ticket Metadata
              Row(
                children: [
                  Expanded(
                    child: _buildDetailRow('User', ticket['user'] ?? 'N/A'),
                  ),
                  Expanded(
                    child: _buildDetailRow('Status', ticket['status']?.toString().toUpperCase() ?? 'N/A'),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildDetailRow('Priority', ticket['priority']?.toString().toUpperCase() ?? 'N/A'),
                  ),
                  Expanded(
                    child: _buildDetailRow('Category', ticket['category']?.toString().toUpperCase() ?? 'N/A'),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildDetailRow('Assigned To', ticket['assigned_to'] ?? 'Unassigned'),
                  ),
                  Expanded(
                    child: _buildDetailRow('Response Time', '${ticket['response_time']} hours'),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Messages
              Text(
                'Messages',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListView.builder(
                    itemCount: (ticket['messages'] as List<dynamic>).length,
                    itemBuilder: (context, index) {
                      final message = ticket['messages'][index];
                      return _buildMessageItem(message);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: Colors.white70)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _replyToTicket(ticket);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryPurple,
              foregroundColor: Colors.white,
            ),
            child: const Text('Reply'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageItem(Map<String, dynamic> message) {
    final isUser = message['type'] == 'user';
    
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isUser ? AppTheme.primaryPurple.withOpacity(0.2) : Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                message['sender'] ?? 'Unknown',
                style: TextStyle(
                  color: isUser ? AppTheme.primaryPurple : Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
              const Spacer(),
              Text(
                _formatDate(message['timestamp']),
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            message['message'] ?? 'No message content',
            style: TextStyle(
              color: Colors.grey[300],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  void _assignTicket(Map<String, dynamic> ticket) {
    String _selectedAgent = 'agent1';
    bool _isLoading = false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppTheme.darkBackground,
              title: Row(
                children: [
                  Icon(
                    Icons.person_add,
                    color: AppTheme.accentGreen,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Assign Ticket',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Assign ticket #${ticket['id']} to an agent',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedAgent,
                    decoration: InputDecoration(
                      labelText: 'Select Agent *',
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
                      prefixIcon: Icon(Icons.person, color: Colors.white.withOpacity(0.7)),
                    ),
                    dropdownColor: AppTheme.darkBackground,
                    style: const TextStyle(color: Colors.white),
                    items: [
                      DropdownMenuItem(value: 'agent1', child: Text('John Smith')),
                      DropdownMenuItem(value: 'agent2', child: Text('Sarah Johnson')),
                      DropdownMenuItem(value: 'agent3', child: Text('Mike Davis')),
                    ],
                    onChanged: (value) => setState(() => _selectedAgent = value!),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : () async {
                    setState(() => _isLoading = true);
                    
                    // Simulate API call
                    await Future.delayed(const Duration(seconds: 1));
                    
                    setState(() => _isLoading = false);
                    Navigator.of(context).pop();
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Ticket #${ticket['id']} assigned successfully!'),
                        backgroundColor: AppTheme.accentGreen,
                        behavior: SnackBarBehavior.floating,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Assign'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _replyToTicket(Map<String, dynamic> ticket) {
    final _formKey = GlobalKey<FormState>();
    final _messageController = TextEditingController();
    bool _isLoading = false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppTheme.darkBackground,
              title: Row(
                children: [
                  Icon(
                    Icons.reply,
                    color: AppTheme.accentGreen,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Reply to Ticket',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 500,
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Reply to ticket #${ticket['id']}',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _messageController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          labelText: 'Your Reply *',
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
                            return 'Reply message is required';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                      
                      // Simulate API call
                      await Future.delayed(const Duration(seconds: 1));
                      
                      setState(() => _isLoading = false);
                      Navigator.of(context).pop();
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Reply sent to ticket #${ticket['id']}!'),
                          backgroundColor: AppTheme.accentGreen,
                          behavior: SnackBarBehavior.floating,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Send Reply'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _editTicket(Map<String, dynamic> ticket) {
    final _formKey = GlobalKey<FormState>();
    final _titleController = TextEditingController(text: ticket['title']);
    final _descriptionController = TextEditingController(text: ticket['description']);
    String _selectedPriority = ticket['priority'] ?? 'Medium';
    String _selectedStatus = ticket['status'] ?? 'Open';
    bool _isLoading = false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppTheme.darkBackground,
              title: Row(
                children: [
                  Icon(
                    Icons.edit,
                    color: AppTheme.accentGreen,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Edit Ticket',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 500,
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Title
                        TextFormField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            labelText: 'Title *',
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
                              return 'Title is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Description
                        TextFormField(
                          controller: _descriptionController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            labelText: 'Description *',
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
                              return 'Description is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Priority
                        DropdownButtonFormField<String>(
                          value: _selectedPriority,
                          decoration: InputDecoration(
                            labelText: 'Priority *',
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
                            DropdownMenuItem(value: 'Low', child: Text('Low')),
                            DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                            DropdownMenuItem(value: 'High', child: Text('High')),
                            DropdownMenuItem(value: 'Critical', child: Text('Critical')),
                          ],
                          onChanged: (value) => setState(() => _selectedPriority = value!),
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
                            DropdownMenuItem(value: 'Open', child: Text('Open')),
                            DropdownMenuItem(value: 'In Progress', child: Text('In Progress')),
                            DropdownMenuItem(value: 'Resolved', child: Text('Resolved')),
                            DropdownMenuItem(value: 'Closed', child: Text('Closed')),
                          ],
                          onChanged: (value) => setState(() => _selectedStatus = value!),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                      
                      // Simulate API call
                      await Future.delayed(const Duration(seconds: 1));
                      
                      setState(() => _isLoading = false);
                      Navigator.of(context).pop();
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Ticket #${ticket['id']} updated successfully!'),
                          backgroundColor: AppTheme.accentGreen,
                          behavior: SnackBarBehavior.floating,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Update Ticket'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _closeTicket(Map<String, dynamic> ticket) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.darkBackground,
          title: Row(
            children: [
              Icon(
                Icons.check_circle,
                color: AppTheme.accentGreen,
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                'Close Ticket',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          content: Text(
            'Are you sure you want to close ticket #${ticket['id']}?',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 16,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                
                // Simulate API call
                await Future.delayed(const Duration(seconds: 1));
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Ticket #${ticket['id']} closed successfully!'),
                    backgroundColor: AppTheme.accentGreen,
                    behavior: SnackBarBehavior.floating,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentGreen,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Close Ticket'),
            ),
          ],
        );
      },
    );
  }

  void _showCreateTicketDialog() {
    final _formKey = GlobalKey<FormState>();
    final _titleController = TextEditingController();
    final _descriptionController = TextEditingController();
    final _customerEmailController = TextEditingController();
    String _selectedPriority = 'Medium';
    String _selectedCategory = 'Technical';
    bool _isLoading = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppTheme.darkBackground,
              title: Row(
                children: [
                  Icon(
                    Icons.add,
                    color: AppTheme.accentGreen,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Create New Ticket',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 500,
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Title
                        TextFormField(
                          controller: _titleController,
                          decoration: InputDecoration(
                            labelText: 'Title *',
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
                              return 'Title is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Customer Email
                        TextFormField(
                          controller: _customerEmailController,
                          decoration: InputDecoration(
                            labelText: 'Customer Email *',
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
                            prefixIcon: Icon(Icons.email, color: Colors.white.withOpacity(0.7)),
                          ),
                          style: const TextStyle(color: Colors.white),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Customer email is required';
                            }
                            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        // Category
                        DropdownButtonFormField<String>(
                          value: _selectedCategory,
                          decoration: InputDecoration(
                            labelText: 'Category *',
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
                            DropdownMenuItem(value: 'Technical', child: Text('Technical')),
                            DropdownMenuItem(value: 'Billing', child: Text('Billing')),
                            DropdownMenuItem(value: 'General', child: Text('General')),
                            DropdownMenuItem(value: 'Feature Request', child: Text('Feature Request')),
                          ],
                          onChanged: (value) => setState(() => _selectedCategory = value!),
                        ),
                        const SizedBox(height: 16),

                        // Priority
                        DropdownButtonFormField<String>(
                          value: _selectedPriority,
                          decoration: InputDecoration(
                            labelText: 'Priority *',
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
                            DropdownMenuItem(value: 'Low', child: Text('Low')),
                            DropdownMenuItem(value: 'Medium', child: Text('Medium')),
                            DropdownMenuItem(value: 'High', child: Text('High')),
                            DropdownMenuItem(value: 'Critical', child: Text('Critical')),
                          ],
                          onChanged: (value) => setState(() => _selectedPriority = value!),
                        ),
                        const SizedBox(height: 16),

                        // Description
                        TextFormField(
                          controller: _descriptionController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            labelText: 'Description *',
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
                              return 'Description is required';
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
                  onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => _isLoading = true);
                      
                      // Simulate API call
                      await Future.delayed(const Duration(seconds: 1));
                      
                      setState(() => _isLoading = false);
                      Navigator.of(context).pop();
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Ticket "${_titleController.text}" created successfully!'),
                          backgroundColor: AppTheme.accentGreen,
                          behavior: SnackBarBehavior.floating,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accentGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Create Ticket'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _handleTicketAction(String action, Map<String, dynamic> ticket) {
    switch (action) {
      case 'view':
        _viewTicketDetails(ticket);
        break;
      case 'edit':
        // TODO: Implement edit ticket functionality
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Edit ticket functionality coming soon'),
            backgroundColor: AppTheme.accentYellow,
          ),
        );
        break;
      case 'close':
        // TODO: Implement close ticket functionality
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Close ticket functionality coming soon'),
            backgroundColor: AppTheme.accentYellow,
          ),
        );
        break;
      default:
        break;
    }
  }
}
