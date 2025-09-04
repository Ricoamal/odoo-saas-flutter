import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/header_filters.dart';
import '../../../../shared/presentation/widgets/stats_table.dart';
import '../../../../core/providers/auth_provider.dart';

class SystemMonitoringScreen extends ConsumerStatefulWidget {
  const SystemMonitoringScreen({super.key});

  @override
  ConsumerState<SystemMonitoringScreen> createState() => _SystemMonitoringScreenState();
}

class _SystemMonitoringScreenState extends ConsumerState<SystemMonitoringScreen> {
  bool _isLoading = true;
  String _selectedPeriod = '24h';
  
  // Mock data for demonstration
  Map<String, dynamic> _systemData = {
    'uptime': 99.8,
    'responseTime': 245,
    'activeUsers': 1247,
    'serverLoad': 67.3,
    'memoryUsage': 78.5,
    'diskUsage': 45.2,
    'errorRate': 0.12,
    'throughput': 1250,
  };

  List<Map<String, dynamic>> _systemMetrics = [
    {
      'name': 'CPU Usage',
      'value': 67.3,
      'unit': '%',
      'status': 'normal',
      'trend': 'up',
      'change': 2.1,
    },
    {
      'name': 'Memory Usage',
      'value': 78.5,
      'unit': '%',
      'status': 'warning',
      'trend': 'up',
      'change': 5.2,
    },
    {
      'name': 'Disk Usage',
      'value': 45.2,
      'unit': '%',
      'status': 'normal',
      'trend': 'stable',
      'change': 0.0,
    },
    {
      'name': 'Network I/O',
      'value': 1250,
      'unit': 'MB/s',
      'status': 'normal',
      'trend': 'up',
      'change': 8.5,
    },
  ];

  List<Map<String, dynamic>> _recentAlerts = [
    {
      'id': '1',
      'type': 'warning',
      'message': 'Memory usage approaching threshold',
      'timestamp': '2024-03-15T14:30:00Z',
      'severity': 'medium',
      'resolved': false,
    },
    {
      'id': '2',
      'type': 'error',
      'message': 'Database connection timeout',
      'timestamp': '2024-03-15T12:15:00Z',
      'severity': 'high',
      'resolved': true,
    },
    {
      'id': '3',
      'type': 'info',
      'message': 'Scheduled maintenance completed',
      'timestamp': '2024-03-15T10:00:00Z',
      'severity': 'low',
      'resolved': true,
    },
    {
      'id': '4',
      'type': 'warning',
      'message': 'High CPU usage detected',
      'timestamp': '2024-03-15T08:45:00Z',
      'severity': 'medium',
      'resolved': false,
    },
  ];

  List<Map<String, dynamic>> _serverInstances = [
    {
      'id': '1',
      'name': 'Web Server 1',
      'status': 'healthy',
      'location': 'US East',
      'uptime': 99.9,
      'load': 45.2,
      'memory': 67.8,
      'last_check': '2024-03-15T15:00:00Z',
    },
    {
      'id': '2',
      'name': 'Database Server',
      'status': 'warning',
      'location': 'US East',
      'uptime': 99.7,
      'load': 78.5,
      'memory': 82.3,
      'last_check': '2024-03-15T15:00:00Z',
    },
    {
      'id': '3',
      'name': 'Cache Server',
      'status': 'healthy',
      'location': 'US West',
      'uptime': 99.8,
      'load': 32.1,
      'memory': 45.7,
      'last_check': '2024-03-15T15:00:00Z',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadSystemData();
  }

  Future<void> _loadSystemData() async {
    try {
      setState(() => _isLoading = true);
      
      // TODO: Replace with actual API calls
      // final apiService = ref.read(apiServiceProvider);
      // final systemData = await apiService.getSystemMetrics();
      // final alerts = await apiService.getSystemAlerts();
      // final instances = await apiService.getServerInstances();
      
      await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
      
      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to load system data: $e'),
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
                title: 'System Monitoring',
                subtitle: 'Monitor platform health and performance metrics',
                searchHint: 'Search metrics...',
                searchQuery: '',
                onSearchChanged: (value) {},
                filters: [
                  FilterOption(
                    selectedValue: _selectedPeriod,
                    options: [
                      FilterItem(value: '1h', label: 'Last Hour', icon: Icons.timer),
                      FilterItem(value: '24h', label: 'Last 24 Hours', icon: Icons.today),
                      FilterItem(value: '7d', label: 'Last 7 Days', icon: Icons.calendar_today),
                      FilterItem(value: '30d', label: 'Last 30 Days', icon: Icons.calendar_month),
                    ],
                    onChanged: (value) => setState(() => _selectedPeriod = value!),
                  ),
                ],
                showBackButton: true,
                onBackPressed: () => context.go('/admin/dashboard'),
                actionButtonText: 'System Settings',
                actionButtonIcon: Icons.settings,
                onActionPressed: () => context.go('/admin/controls'),
              ),

              // Stats Table
              StatsTable(
                stats: [
                  StatItem(
                    title: 'System Uptime',
                    value: '${_systemData['uptime']}%',
                    color: AppTheme.accentGreen,
                  ),
                  StatItem(
                    title: 'Response Time',
                    value: '${_systemData['responseTime']}ms',
                    color: AppTheme.accentYellow,
                  ),
                  StatItem(
                    title: 'Active Users',
                    value: '${_systemData['activeUsers']}',
                    color: AppTheme.primaryPurple,
                  ),
                  StatItem(
                    title: 'Error Rate',
                    value: '${_systemData['errorRate']}%',
                    color: AppTheme.accentRed,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // System Metrics Grid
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
                            Icons.analytics,
                            color: AppTheme.primaryPurple,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'System Metrics',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildMetricsGrid(),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Server Instances Section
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
                            color: AppTheme.accentGreen.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.dns,
                            color: AppTheme.accentGreen,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Server Instances',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildServerInstancesList(),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Recent Alerts Section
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
                            color: AppTheme.accentRed.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.warning,
                            color: AppTheme.accentRed,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Recent Alerts',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildAlertsList(),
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

  

  Widget _buildMetricsGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 800;
        
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isSmallScreen ? 1 : 2,
            childAspectRatio: isSmallScreen ? 3.0 : 2.5,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: _systemMetrics.length,
          itemBuilder: (context, index) {
            final metric = _systemMetrics[index];
            return _buildMetricCard(metric);
          },
        );
      },
    );
  }

  Widget _buildMetricCard(Map<String, dynamic> metric) {
    final status = metric['status'] ?? 'normal';
    final statusColor = status == 'normal' 
        ? AppTheme.accentGreen 
        : status == 'warning' 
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
                Expanded(
                  child: Text(
                    metric['name'] ?? 'Unknown Metric',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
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
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  '${metric['value']}${metric['unit']}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      metric['trend'] == 'up' ? Icons.trending_up : 
                      metric['trend'] == 'down' ? Icons.trending_down : Icons.trending_flat,
                      color: metric['trend'] == 'up' ? AppTheme.accentGreen : 
                             metric['trend'] == 'down' ? AppTheme.accentRed : Colors.grey,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${metric['change']}',
                      style: TextStyle(
                        color: metric['trend'] == 'up' ? AppTheme.accentGreen : 
                               metric['trend'] == 'down' ? AppTheme.accentRed : Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServerInstancesList() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: _serverInstances.map((instance) => _buildServerInstanceItem(instance)).toList(),
      ),
    );
  }

  Widget _buildServerInstanceItem(Map<String, dynamic> instance) {
    final status = instance['status'] ?? 'unknown';
    final statusColor = status == 'healthy' 
        ? AppTheme.accentGreen 
        : status == 'warning' 
            ? AppTheme.accentYellow 
            : AppTheme.accentRed;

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
              child: Icon(
                Icons.dns,
                color: AppTheme.primaryPurple,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  instance['name'] ?? 'Unknown Server',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  instance['location'] ?? 'Unknown Location',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[400],
                  ),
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
                  status.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Uptime: ${instance['uptime']}%',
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

  Widget _buildAlertsList() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: _recentAlerts.map((alert) => _buildAlertItem(alert)).toList(),
      ),
    );
  }

  Widget _buildAlertItem(Map<String, dynamic> alert) {
    final type = alert['type'] ?? 'info';
    final severity = alert['severity'] ?? 'low';
    
    final typeColor = type == 'error' 
        ? AppTheme.accentRed 
        : type == 'warning' 
            ? AppTheme.accentYellow 
            : AppTheme.accentGreen;
            
    final severityColor = severity == 'high' 
        ? AppTheme.accentRed 
        : severity == 'medium' 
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
              color: typeColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                type == 'error' ? Icons.error : 
                type == 'warning' ? Icons.warning : Icons.info,
                color: typeColor,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert['message'] ?? 'Unknown Alert',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: severityColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        severity.toUpperCase(),
                        style: TextStyle(
                          color: severityColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatDate(alert['timestamp']),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (!alert['resolved'])
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.accentRed.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'ACTIVE',
                style: TextStyle(
                  color: AppTheme.accentRed,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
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
      return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
    } catch (e) {
      return 'N/A';
    }
  }
}
