import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class MonitoringScreen extends ConsumerStatefulWidget {
  const MonitoringScreen({super.key});

  @override
  ConsumerState<MonitoringScreen> createState() => _MonitoringScreenState();
}

class _MonitoringScreenState extends ConsumerState<MonitoringScreen> {
  List<Map<String, dynamic>> _supportTickets = [];
  List<Map<String, dynamic>> _systemAlerts = [];
  bool _isLoading = true;
  String _filterPriority = 'all';
  String _filterStatus = 'all';

  @override
  void initState() {
    super.initState();
    _loadSupportData();
  }

  Future<void> _loadSupportData() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API call
      // final apiService = ref.read(apiServiceProvider);
      // final tickets = await apiService.getSupportTickets();
      // final alerts = await apiService.getSystemAlerts();
      
      // Sample data for testing
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      final tickets = [
        {
          'id': '1',
          'tenant_name': 'Acme Corporation',
          'tenant_email': 'admin@acme.com',
          'subject': 'API Integration Issue',
          'description': 'Having trouble with the new API endpoints for user management',
          'priority': 'high',
          'status': 'open',
          'category': 'technical',
          'created_at': '2024-02-25T10:30:00Z',
          'last_updated': '2024-02-25T14:20:00Z',
          'assigned_to': 'Support Team',
        },
        {
          'id': '2',
          'tenant_name': 'TechStart Kenya',
          'tenant_email': 'hello@techstart.co.ke',
          'subject': 'Billing Question',
          'description': 'Need clarification on the new pricing structure for Pro plan',
          'priority': 'medium',
          'status': 'in_progress',
          'category': 'billing',
          'created_at': '2024-02-24T09:15:00Z',
          'last_updated': '2024-02-25T11:45:00Z',
          'assigned_to': 'Billing Team',
        },
        {
          'id': '3',
          'tenant_name': 'Global Solutions Ltd',
          'tenant_email': 'info@globalsolutions.com',
          'subject': 'Feature Request',
          'description': 'Would like to request bulk user import functionality',
          'priority': 'low',
          'status': 'open',
          'category': 'feature',
          'created_at': '2024-02-23T16:45:00Z',
          'last_updated': '2024-02-23T16:45:00Z',
          'assigned_to': 'Product Team',
        },
        {
          'id': '4',
          'tenant_name': 'Innovation Hub',
          'tenant_email': 'contact@innovationhub.com',
          'subject': 'System Performance',
          'description': 'Experiencing slow response times during peak hours',
          'priority': 'high',
          'status': 'resolved',
          'category': 'performance',
          'created_at': '2024-02-22T13:20:00Z',
          'last_updated': '2024-02-24T10:30:00Z',
          'assigned_to': 'DevOps Team',
        },
      ];

      final alerts = [
        {
          'id': '1',
          'type': 'performance',
          'title': 'High CPU Usage Detected',
          'message': 'Server CPU usage has exceeded 80% for the last 15 minutes',
          'severity': 'warning',
          'timestamp': '2024-02-25T15:30:00Z',
          'status': 'active',
        },
        {
          'id': '2',
          'type': 'security',
          'title': 'Multiple Failed Login Attempts',
          'message': 'Detected 15 failed login attempts from IP 192.168.1.100',
          'severity': 'critical',
          'timestamp': '2024-02-25T14:45:00Z',
          'status': 'resolved',
        },
        {
          'id': '3',
          'type': 'maintenance',
          'title': 'Scheduled Maintenance',
          'message': 'Database maintenance scheduled for 2:00 AM UTC',
          'severity': 'info',
          'timestamp': '2024-02-25T12:00:00Z',
          'status': 'scheduled',
        },
      ];
      
      setState(() {
        _supportTickets = tickets;
        _systemAlerts = alerts;
        _isLoading = false;
      });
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

  List<Map<String, dynamic>> get _filteredTickets {
    return _supportTickets.where((ticket) {
      final matchesPriority = _filterPriority == 'all' || ticket['priority'] == _filterPriority;
      final matchesStatus = _filterStatus == 'all' || ticket['status'] == _filterStatus;
      return matchesPriority && matchesStatus;
    }).toList();
  }

  int get _openTickets {
    return _supportTickets.where((t) => t['status'] == 'open').length;
  }

  int get _highPriorityTickets {
    return _supportTickets.where((t) => t['priority'] == 'high').length;
  }

  int get _activeAlerts {
    return _systemAlerts.where((a) => a['status'] == 'active').length;
  }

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
                      'Support Center & Monitoring',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Monitor system health and manage support requests',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),

          // Stats Cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Open Tickets',
                    _openTickets.toString(),
                    Icons.support_agent,
                    AppTheme.accentYellow,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'High Priority',
                    _highPriorityTickets.toString(),
                    Icons.priority_high,
                    AppTheme.accentRed,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Active Alerts',
                    _activeAlerts.toString(),
                    Icons.warning,
                    AppTheme.accentOrange,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Filter Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButton<String>(
                    value: _filterPriority,
                    dropdownColor: AppTheme.darkBackground,
                    style: const TextStyle(color: Colors.white),
                    underline: const SizedBox(),
                    items: [
                      DropdownMenuItem(value: 'all', child: Text('All Priorities')),
                      DropdownMenuItem(value: 'high', child: Text('High')),
                      DropdownMenuItem(value: 'medium', child: Text('Medium')),
                      DropdownMenuItem(value: 'low', child: Text('Low')),
                    ],
                    onChanged: (value) => setState(() => _filterPriority = value!),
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
                    value: _filterStatus,
                    dropdownColor: AppTheme.darkBackground,
                    style: const TextStyle(color: Colors.white),
                    underline: const SizedBox(),
                    items: [
                      DropdownMenuItem(value: 'all', child: Text('All Status')),
                      DropdownMenuItem(value: 'open', child: Text('Open')),
                      DropdownMenuItem(value: 'in_progress', child: Text('In Progress')),
                      DropdownMenuItem(value: 'resolved', child: Text('Resolved')),
                    ],
                    onChanged: (value) => setState(() => _filterStatus = value!),
                  ),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () => _createNewTicket(),
                  icon: const Icon(Icons.add),
                  label: const Text('New Ticket'),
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
            ),
          ),

          const SizedBox(height: 24),

          // Content Tabs
          Expanded(
            child: DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  // Tab Bar
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TabBar(
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white.withOpacity(0.7),
                      indicator: BoxDecoration(
                        color: AppTheme.primaryPurple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      tabs: const [
                        Tab(text: 'Support Tickets'),
                        Tab(text: 'System Alerts'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Tab Content
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildSupportTicketsTab(),
                        _buildSystemAlertsTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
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
                Icons.trending_up,
                color: AppTheme.accentGreen,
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
        ],
      ),
    );
  }

  Widget _buildSupportTicketsTab() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_filteredTickets.isEmpty) {
      return _buildEmptyTicketsState();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: _filteredTickets.length,
      itemBuilder: (context, index) {
        final ticket = _filteredTickets[index];
        return _buildTicketCard(ticket);
      },
    );
  }

  Widget _buildSystemAlertsTab() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_systemAlerts.isEmpty) {
      return _buildEmptyAlertsState();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: _systemAlerts.length,
      itemBuilder: (context, index) {
        final alert = _systemAlerts[index];
        return _buildAlertCard(alert);
      },
    );
  }

  Widget _buildTicketCard(Map<String, dynamic> ticket) {
    final priority = ticket['priority'] ?? 'medium';
    final priorityColor = priority == 'high' 
        ? AppTheme.accentRed 
        : priority == 'medium' 
            ? AppTheme.accentYellow 
            : AppTheme.accentGreen;

    final status = ticket['status'] ?? 'open';
    final statusColor = status == 'open' 
        ? AppTheme.accentYellow 
        : status == 'in_progress' 
            ? AppTheme.primaryPurple 
            : AppTheme.accentGreen;

    final category = ticket['category'] ?? 'general';
    final categoryColor = category == 'technical' 
        ? AppTheme.primaryPurple 
        : category == 'billing' 
            ? AppTheme.accentGreen 
            : category == 'feature' 
                ? AppTheme.primaryPink 
                : AppTheme.accentYellow;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.white.withOpacity(0.05),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: priorityColor.withOpacity(0.2),
          child: Icon(
            _getCategoryIcon(category),
            color: priorityColor,
            size: 20,
          ),
        ),
        title: Text(
          ticket['subject'] ?? 'No Subject',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              'From: ${ticket['tenant_name'] ?? 'Unknown'}',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              ticket['description'] ?? 'No description',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: priorityColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    priority.toUpperCase(),
                    style: TextStyle(
                      color: priorityColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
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
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    category.toUpperCase(),
                    style: TextStyle(
                      color: categoryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  color: Colors.white.withOpacity(0.5),
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  'Created: ${_formatDate(ticket['created_at'])}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                Text(
                  'Assigned: ${ticket['assigned_to'] ?? 'Unassigned'}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: Colors.white.withOpacity(0.7)),
          color: AppTheme.darkBackground,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'view',
              child: Row(
                children: [
                  Icon(Icons.visibility, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('View Details', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'assign',
              child: Row(
                children: [
                  Icon(Icons.person_add, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('Assign', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'update',
              child: Row(
                children: [
                  Icon(Icons.edit, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('Update Status', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'close',
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('Close Ticket', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
          onSelected: (value) => _handleTicketAction(value, ticket),
        ),
      ),
    );
  }

  Widget _buildAlertCard(Map<String, dynamic> alert) {
    final severity = alert['severity'] ?? 'info';
    final severityColor = severity == 'critical' 
        ? AppTheme.accentRed 
        : severity == 'warning' 
            ? AppTheme.accentYellow 
            : severity == 'info' 
                ? AppTheme.primaryPurple 
                : AppTheme.accentGreen;

    final status = alert['status'] ?? 'active';
    final statusColor = status == 'active' 
        ? AppTheme.accentYellow 
        : status == 'resolved' 
            ? AppTheme.accentGreen 
            : AppTheme.primaryPurple;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.white.withOpacity(0.05),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: severityColor.withOpacity(0.2),
          child: Icon(
            _getSeverityIcon(severity),
            color: severityColor,
            size: 20,
          ),
        ),
        title: Text(
          alert['title'] ?? 'No Title',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              alert['message'] ?? 'No message',
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: severityColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    severity.toUpperCase(),
                    style: TextStyle(
                      color: severityColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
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
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  color: Colors.white.withOpacity(0.5),
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  'Detected: ${_formatDate(alert['timestamp'])}',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: Colors.white.withOpacity(0.7)),
          color: AppTheme.darkBackground,
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'view',
              child: Row(
                children: [
                  Icon(Icons.visibility, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('View Details', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'acknowledge',
              child: Row(
                children: [
                  Icon(Icons.check, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('Acknowledge', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'resolve',
              child: Row(
                children: [
                  Icon(Icons.done_all, color: Colors.white.withOpacity(0.7), size: 20),
                  const SizedBox(width: 8),
                  const Text('Mark Resolved', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
          onSelected: (value) => _handleAlertAction(value, alert),
        ),
      ),
    );
  }

  Widget _buildEmptyTicketsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.support_agent_outlined,
            size: 80,
            color: Colors.white.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No support tickets found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'All tickets are resolved or filtered out',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyAlertsState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 80,
            color: Colors.white.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'No system alerts',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'All systems are running normally',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'technical':
        return Icons.code;
      case 'billing':
        return Icons.receipt;
      case 'feature':
        return Icons.lightbulb;
      case 'performance':
        return Icons.speed;
      default:
        return Icons.help;
    }
  }

  IconData _getSeverityIcon(String severity) {
    switch (severity) {
      case 'critical':
        return Icons.error;
      case 'warning':
        return Icons.warning;
      case 'info':
        return Icons.info;
      default:
        return Icons.check_circle;
    }
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return 'Invalid Date';
    }
  }

  void _createNewTicket() {
    // TODO: Implement new ticket creation
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('New ticket creation coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _handleTicketAction(String action, Map<String, dynamic> ticket) {
    switch (action) {
      case 'view':
        _showTicketDetails(ticket);
        break;
      case 'assign':
        _assignTicket(ticket);
        break;
      case 'update':
        _updateTicketStatus(ticket);
        break;
      case 'close':
        _closeTicket(ticket);
        break;
    }
  }

  void _handleAlertAction(String action, Map<String, dynamic> alert) {
    switch (action) {
      case 'view':
        _showAlertDetails(alert);
        break;
      case 'acknowledge':
        _acknowledgeAlert(alert);
        break;
      case 'resolve':
        _resolveAlert(alert);
        break;
    }
  }

  void _showTicketDetails(Map<String, dynamic> ticket) {
    // TODO: Implement ticket details view
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ticket details view coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _assignTicket(Map<String, dynamic> ticket) {
    // TODO: Implement ticket assignment
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ticket assignment coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _updateTicketStatus(Map<String, dynamic> ticket) {
    // TODO: Implement status update
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Status update coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _closeTicket(Map<String, dynamic> ticket) {
    // TODO: Implement ticket closure
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ticket closure coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _showAlertDetails(Map<String, dynamic> alert) {
    // TODO: Implement alert details view
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alert details view coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _acknowledgeAlert(Map<String, dynamic> alert) {
    // TODO: Implement alert acknowledgment
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alert acknowledgment coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }

  void _resolveAlert(Map<String, dynamic> alert) {
    // TODO: Implement alert resolution
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Alert resolution coming soon!'),
        backgroundColor: AppTheme.accentYellow,
      ),
    );
  }
}
