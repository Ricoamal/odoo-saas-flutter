import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../core/providers/auth_provider.dart';

class AdminSupportDashboard extends ConsumerStatefulWidget {
  const AdminSupportDashboard({super.key});

  @override
  ConsumerState<AdminSupportDashboard> createState() => _AdminSupportDashboardState();
}

class _AdminSupportDashboardState extends ConsumerState<AdminSupportDashboard> {
  bool _isLoading = true;
  String _selectedPeriod = 'week';
  String _selectedFilter = 'all';
  
  // Mock data for demonstration
  Map<String, dynamic> _supportData = {
    'totalTickets': 89,
    'openTickets': 23,
    'resolvedTickets': 66,
    'averageResponseTime': 2.5,
    'satisfactionRate': 4.2,
    'ticketGrowth': 15.3,
  };

  List<Map<String, dynamic>> _recentTickets = [
    {
      'id': '1',
      'title': 'Payment processing issue',
      'user': 'TechCorp Solutions',
      'status': 'open',
      'priority': 'high',
      'category': 'billing',
      'created_at': '2024-03-15T10:30:00Z',
      'assigned_to': 'Support Team',
    },
    {
      'id': '2',
      'title': 'Feature request: Advanced reporting',
      'user': 'Global Innovations Ltd',
      'status': 'in_progress',
      'priority': 'medium',
      'category': 'feature_request',
      'created_at': '2024-03-14T14:15:00Z',
      'assigned_to': 'Product Team',
    },
    {
      'id': '3',
      'title': 'Login authentication problem',
      'user': 'StartupHub Kenya',
      'status': 'resolved',
      'priority': 'high',
      'category': 'technical',
      'created_at': '2024-03-13T09:45:00Z',
      'assigned_to': 'Support Team',
    },
    {
      'id': '4',
      'title': 'Subscription upgrade inquiry',
      'user': 'Digital Dynamics',
      'status': 'open',
      'priority': 'low',
      'category': 'billing',
      'created_at': '2024-03-12T16:20:00Z',
      'assigned_to': 'Sales Team',
    },
  ];

  List<Map<String, dynamic>> _supportAgents = [
    {
      'id': '1',
      'name': 'Sarah Johnson',
      'email': 'sarah.johnson@company.com',
      'role': 'Senior Support',
      'active_tickets': 8,
      'avg_response_time': 1.2,
      'satisfaction_score': 4.8,
      'status': 'online',
    },
    {
      'id': '2',
      'name': 'Mike Chen',
      'email': 'mike.chen@company.com',
      'role': 'Technical Support',
      'active_tickets': 5,
      'avg_response_time': 2.1,
      'satisfaction_score': 4.5,
      'status': 'online',
    },
    {
      'id': '3',
      'name': 'Emma Rodriguez',
      'email': 'emma.rodriguez@company.com',
      'role': 'Customer Success',
      'active_tickets': 3,
      'avg_response_time': 1.8,
      'satisfaction_score': 4.7,
      'status': 'away',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadSupportData();
  }

  Future<void> _loadSupportData() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API calls
      // final apiService = ref.read(apiServiceProvider);
      // final supportData = await apiService.getAdminSupportData();
      // final tickets = await apiService.getRecentTickets();
      // final agents = await apiService.getSupportAgents();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load support data: $e'),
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
                title: 'Support Management',
                subtitle: 'Manage customer support and ticket resolution',
                searchHint: 'Search tickets...',
                searchQuery: '',
                onSearchChanged: (value) {},
                filters: [
                  FilterOption(
                    selectedValue: _selectedPeriod,
                    options: [
                      FilterItem(value: 'day', label: 'Today', icon: Icons.today),
                      FilterItem(value: 'week', label: 'This Week', icon: Icons.calendar_today),
                      FilterItem(value: 'month', label: 'This Month', icon: Icons.calendar_month),
                      FilterItem(value: 'quarter', label: 'This Quarter', icon: Icons.calendar_view_month),
                    ],
                    onChanged: (value) => setState(() => _selectedPeriod = value!),
                  ),
                ],
                showBackButton: true,
                onBackPressed: () => context.go('/admin/dashboard'),
                actionButtonText: 'View All Tickets',
                actionButtonIcon: Icons.list,
                onActionPressed: () => context.go('/admin/support-tickets'),
              ),

              // Support Overview Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmallScreen = constraints.maxWidth < 800;
                    
                    if (isSmallScreen) {
                      return Column(
                        children: [
                          _buildSupportCard(
                            'Total Tickets',
                            '${_supportData['totalTickets']}',
                            Icons.support_agent,
                            AppTheme.primaryPurple,
                            '${_supportData['ticketGrowth']}%',
                            false,
                          ),
                          const SizedBox(height: 16),
                          _buildSupportCard(
                            'Open Tickets',
                            '${_supportData['openTickets']}',
                            Icons.pending_actions,
                            AppTheme.accentYellow,
                            '${_supportData['openTickets']}',
                            false,
                          ),
                          const SizedBox(height: 16),
                          _buildSupportCard(
                            'Avg Response Time',
                            '${_supportData['averageResponseTime']}h',
                            Icons.timer,
                            AppTheme.accentGreen,
                            '-0.5h',
                            false,
                          ),
                          const SizedBox(height: 16),
                          _buildSupportCard(
                            'Satisfaction Rate',
                            '${_supportData['satisfactionRate']}/5',
                            Icons.star,
                            AppTheme.accentRed,
                            '+0.3',
                            false,
                          ),
                        ],
                      );
                    } else {
                      return Row(
                        children: [
                          Expanded(
                            child: _buildSupportCard(
                              'Total Tickets',
                              '${_supportData['totalTickets']}',
                              Icons.support_agent,
                              AppTheme.primaryPurple,
                              '${_supportData['ticketGrowth']}%',
                              false,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSupportCard(
                              'Open Tickets',
                              '${_supportData['openTickets']}',
                              Icons.pending_actions,
                              AppTheme.accentYellow,
                              '${_supportData['openTickets']}',
                              false,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSupportCard(
                              'Avg Response Time',
                              '${_supportData['averageResponseTime']}h',
                              Icons.timer,
                              AppTheme.accentGreen,
                              '-0.5h',
                              false,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSupportCard(
                              'Satisfaction Rate',
                              '${_supportData['satisfactionRate']}/5',
                              Icons.star,
                              AppTheme.accentRed,
                              '+0.3',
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

              // Recent Tickets Section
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
                            color: AppTheme.accentYellow.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.support_agent,
                            color: AppTheme.accentYellow,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Recent Tickets',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => context.go('/admin/support-tickets'),
                          icon: const Icon(Icons.arrow_forward, color: AppTheme.accentYellow),
                          label: const Text('View All', style: TextStyle(color: AppTheme.accentYellow)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildTicketsList(),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Support Agents Section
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
                            Icons.people,
                            color: AppTheme.primaryPurple,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Support Team',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => _showAddAgentDialog(),
                          icon: const Icon(Icons.add, color: AppTheme.primaryPurple),
                          label: const Text('Add Agent', style: TextStyle(color: AppTheme.primaryPurple)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildAgentsGrid(),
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

  Widget _buildSupportCard(String title, String value, IconData icon, Color color, String trend, bool isMonetary) {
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

  Widget _buildTicketsList() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: _recentTickets.map((ticket) => _buildTicketItem(ticket)).toList(),
      ),
    );
  }

  Widget _buildTicketItem(Map<String, dynamic> ticket) {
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
                (ticket['user'] ?? 'U')[0].toUpperCase(),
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
                  ticket['title'] ?? 'Unknown Ticket',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      ticket['user'] ?? 'Unknown User',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[400],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: priorityColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        priority.toUpperCase(),
                        style: TextStyle(
                          color: priorityColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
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
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(ticket['created_at']),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAgentsGrid() {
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
          itemCount: _supportAgents.length,
          itemBuilder: (context, index) {
            final agent = _supportAgents[index];
            return _buildAgentCard(agent);
          },
        );
      },
    );
  }

  Widget _buildAgentCard(Map<String, dynamic> agent) {
    final status = agent['status'] ?? 'offline';
    final statusColor = status == 'online' 
        ? AppTheme.accentGreen 
        : status == 'away' 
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
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryPurple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      (agent['name'] ?? 'A')[0].toUpperCase(),
                      style: TextStyle(
                        color: AppTheme.primaryPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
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
                        agent['name'] ?? 'Unknown Agent',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        agent['role'] ?? 'Support Agent',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Active Tickets',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${agent['active_tickets']}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Response Time',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${agent['avg_response_time']}h',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Satisfaction',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[400],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '${agent['satisfaction_score']}',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.star,
                            color: AppTheme.accentYellow,
                            size: 16,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _viewAgentDetails(agent),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.primaryPurple,
                  side: const BorderSide(color: AppTheme.primaryPurple),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('View Details'),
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

  void _viewAgentDetails(Map<String, dynamic> agent) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: Row(
          children: [
            Icon(Icons.person, color: AppTheme.primaryPurple, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Agent Details',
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
              _buildDetailRow('Name', agent['name'] ?? 'N/A'),
              _buildDetailRow('Email', agent['email'] ?? 'N/A'),
              _buildDetailRow('Role', agent['role'] ?? 'N/A'),
              _buildDetailRow('Status', agent['status']?.toString().toUpperCase() ?? 'N/A'),
              _buildDetailRow('Active Tickets', '${agent['active_tickets']}'),
              _buildDetailRow('Avg Response Time', '${agent['avg_response_time']} hours'),
              _buildDetailRow('Satisfaction Score', '${agent['satisfaction_score']}/5'),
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
              _editAgent(agent);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryPurple,
              foregroundColor: Colors.white,
            ),
            child: const Text('Edit Agent'),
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

  void _editAgent(Map<String, dynamic> agent) {
    // TODO: Implement edit agent functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit ${agent['name']} functionality coming soon!'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }

  void _showAddAgentDialog() {
    // TODO: Implement add agent dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add agent functionality coming soon!'),
        backgroundColor: AppTheme.accentGreen,
      ),
    );
  }
}
