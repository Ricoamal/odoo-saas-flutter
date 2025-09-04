import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/customer_layout.dart';

class OpportunitiesScreen extends ConsumerStatefulWidget {
  const OpportunitiesScreen({super.key});

  @override
  ConsumerState<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends ConsumerState<OpportunitiesScreen> {
  bool _isLoading = true;
  String _selectedStage = 'All';
  String _selectedSource = 'All';
  String _searchQuery = '';

  final List<String> _stages = ['All', 'Qualification', 'Proposal', 'Negotiation', 'Closed Won', 'Closed Lost'];
  final List<String> _sources = ['All', 'Website', 'Referral', 'Cold Call', 'Trade Show', 'Social Media'];

  final List<Map<String, dynamic>> _opportunities = [
    {
      'id': 'OPP-001',
      'name': 'Enterprise Software License',
      'company': 'TechCorp Solutions',
      'amount': 25000.00,
      'stage': 'Negotiation',
      'source': 'Website',
      'probability': 75,
      'expectedClose': '2024-02-15',
      'owner': 'John Sales',
      'lastActivity': '2024-01-15',
    },
    {
      'id': 'OPP-002',
      'name': 'Cloud Migration Project',
      'company': 'Global Industries',
      'amount': 45000.00,
      'stage': 'Proposal',
      'source': 'Referral',
      'probability': 60,
      'expectedClose': '2024-03-01',
      'owner': 'Sarah Manager',
      'lastActivity': '2024-01-14',
    },
    {
      'id': 'OPP-003',
      'name': 'Training Services',
      'company': 'Startup Inc',
      'amount': 8000.00,
      'stage': 'Qualification',
      'source': 'Cold Call',
      'probability': 40,
      'expectedClose': '2024-02-28',
      'owner': 'Mike Rep',
      'lastActivity': '2024-01-13',
    },
  ];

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

  List<Map<String, dynamic>> get _filteredOpportunities {
    return _opportunities.where((opp) {
      final matchesStage = _selectedStage == 'All' || opp['stage'] == _selectedStage;
      final matchesSource = _selectedSource == 'All' || opp['source'] == _selectedSource;
      final matchesSearch = _searchQuery.isEmpty || 
          opp['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          opp['company'].toLowerCase().contains(_searchQuery.toLowerCase());
      
      return matchesStage && matchesSource && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomerLayout(
      title: 'Opportunities',
      child: _isLoading ? _buildLoadingState() : _buildContent(),
    );
  }

  Widget _buildLoadingState() {
    return const Center(child: CircularProgressIndicator(color: AppTheme.accentBlue));
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFilters(),
          const SizedBox(height: 24),
          _buildStatsCards(),
          const SizedBox(height: 24),
          _buildOpportunitiesTable(),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search opportunities...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: _showCreateOpportunityDialog,
                icon: const Icon(Icons.add),
                label: const Text('New Opportunity'),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accentGreen),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedStage,
                  decoration: const InputDecoration(labelText: 'Stage'),
                  items: _stages.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (value) => setState(() => _selectedStage = value!),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedSource,
                  decoration: const InputDecoration(labelText: 'Source'),
                  items: _sources.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (value) => setState(() => _selectedSource = value!),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    final totalAmount = _opportunities.fold<double>(0, (sum, opp) => sum + (opp['amount'] as double));
    final totalOpportunities = _opportunities.length;
    final weightedPipeline = _opportunities.fold<double>(0, (sum, opp) => 
        sum + ((opp['amount'] as double) * (opp['probability'] as int) / 100));

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard('Total Pipeline', '\$${totalAmount.toStringAsFixed(0)}', AppTheme.accentBlue),
        _buildStatCard('Opportunities', totalOpportunities.toString(), AppTheme.accentPurple),
        _buildStatCard('Weighted Pipeline', '\$${weightedPipeline.toStringAsFixed(0)}', AppTheme.accentGreen),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.trending_up, color: color, size: 24),
          Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white)),
          Text(title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[400])),
        ],
      ),
    );
  }

  Widget _buildOpportunitiesTable() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Opportunities (${_filteredOpportunities.length})', 
               style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Name', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Company', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Amount', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Stage', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Probability', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Expected Close', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Owner', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Actions', style: TextStyle(color: Colors.white))),
              ],
              rows: _filteredOpportunities.map((opp) {
                return DataRow(
                  cells: [
                    DataCell(Text(opp['name'], style: const TextStyle(color: Colors.white))),
                    DataCell(Text(opp['company'], style: const TextStyle(color: Colors.white))),
                    DataCell(Text('\$${(opp['amount'] as double).toStringAsFixed(0)}', 
                              style: const TextStyle(color: Colors.white))),
                    DataCell(_buildStageChip(opp['stage'])),
                    DataCell(_buildProbabilityChip(opp['probability'])),
                    DataCell(Text(opp['expectedClose'], style: const TextStyle(color: Colors.white))),
                    DataCell(Text(opp['owner'], style: const TextStyle(color: Colors.white))),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.visibility, color: AppTheme.accentBlue),
                            onPressed: () => _viewOpportunity(opp),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: AppTheme.accentOrange),
                            onPressed: () => _editOpportunity(opp),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: AppTheme.accentRed),
                            onPressed: () => _deleteOpportunity(opp),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStageChip(String stage) {
    Color color = stage == 'Qualification' ? AppTheme.accentBlue :
                  stage == 'Proposal' ? AppTheme.accentPurple :
                  stage == 'Negotiation' ? AppTheme.accentOrange :
                  stage == 'Closed Won' ? AppTheme.accentGreen : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(stage, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildProbabilityChip(int probability) {
    Color color = probability >= 80 ? AppTheme.accentGreen :
                  probability >= 60 ? AppTheme.accentBlue :
                  probability >= 40 ? AppTheme.accentOrange : AppTheme.accentRed;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text('$probability%', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }

  void _showCreateOpportunityDialog() {
    showDialog(
      context: context,
      builder: (context) => const CreateOpportunityDialog(),
    );
  }

  void _viewOpportunity(Map<String, dynamic> opp) {
    showDialog(
      context: context,
      builder: (context) => ViewOpportunityDialog(opportunity: opp),
    );
  }

  void _editOpportunity(Map<String, dynamic> opp) {
    showDialog(
      context: context,
      builder: (context) => EditOpportunityDialog(opportunity: opp),
    );
  }

  void _deleteOpportunity(Map<String, dynamic> opp) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Opportunity'),
        content: Text('Are you sure you want to delete ${opp['name']}?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Opportunity ${opp['name']} deleted')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: AppTheme.accentRed)),
          ),
        ],
      ),
    );
  }
}

class CreateOpportunityDialog extends StatefulWidget {
  const CreateOpportunityDialog({super.key});

  @override
  State<CreateOpportunityDialog> createState() => _CreateOpportunityDialogState();
}

class _CreateOpportunityDialogState extends State<CreateOpportunityDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _companyController = TextEditingController();
  final _amountController = TextEditingController();
  String _selectedStage = 'Qualification';
  String _selectedSource = 'Website';
  int _probability = 50;
  String _expectedClose = '2024-02-15';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create New Opportunity'),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Opportunity Name'),
                validator: (value) => value?.isEmpty == true ? 'Name is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _companyController,
                decoration: const InputDecoration(labelText: 'Company'),
                validator: (value) => value?.isEmpty == true ? 'Company is required' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _amountController,
                      decoration: const InputDecoration(labelText: 'Amount'),
                      keyboardType: TextInputType.number,
                      validator: (value) => value?.isEmpty == true ? 'Amount is required' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedStage,
                      decoration: const InputDecoration(labelText: 'Stage'),
                      items: ['Qualification', 'Proposal', 'Negotiation', 'Closed Won', 'Closed Lost']
                          .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (value) => setState(() => _selectedStage = value!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedSource,
                      decoration: const InputDecoration(labelText: 'Source'),
                      items: ['Website', 'Referral', 'Cold Call', 'Trade Show', 'Social Media']
                          .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (value) => setState(() => _selectedSource = value!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Probability: $_probability%'),
                        Slider(
                          value: _probability.toDouble(),
                          min: 0,
                          max: 100,
                          divisions: 20,
                          onChanged: (value) => setState(() => _probability = value.round()),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState?.validate() == true) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opportunity created successfully')),
              );
            }
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}

class ViewOpportunityDialog extends StatelessWidget {
  final Map<String, dynamic> opportunity;

  const ViewOpportunityDialog({super.key, required this.opportunity});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(opportunity['name']),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Company', opportunity['company']),
            _buildInfoRow('Amount', '\$${(opportunity['amount'] as double).toStringAsFixed(0)}'),
            _buildInfoRow('Stage', opportunity['stage']),
            _buildInfoRow('Source', opportunity['source']),
            _buildInfoRow('Probability', '${opportunity['probability']}%'),
            _buildInfoRow('Expected Close', opportunity['expectedClose']),
            _buildInfoRow('Owner', opportunity['owner']),
            _buildInfoRow('Last Activity', opportunity['lastActivity']),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class EditOpportunityDialog extends StatefulWidget {
  final Map<String, dynamic> opportunity;

  const EditOpportunityDialog({super.key, required this.opportunity});

  @override
  State<EditOpportunityDialog> createState() => _EditOpportunityDialogState();
}

class _EditOpportunityDialogState extends State<EditOpportunityDialog> {
  late String _selectedStage;
  late String _selectedSource;
  late int _probability;

  @override
  void initState() {
    super.initState();
    _selectedStage = widget.opportunity['stage'];
    _selectedSource = widget.opportunity['source'];
    _probability = widget.opportunity['probability'];
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit ${widget.opportunity['name']}'),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: _selectedStage,
              decoration: const InputDecoration(labelText: 'Stage'),
              items: ['Qualification', 'Proposal', 'Negotiation', 'Closed Won', 'Closed Lost']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (value) => setState(() => _selectedStage = value!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedSource,
              decoration: const InputDecoration(labelText: 'Source'),
              items: ['Website', 'Referral', 'Cold Call', 'Trade Show', 'Social Media']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (value) => setState(() => _selectedSource = value!),
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Probability: $_probability%'),
                Slider(
                  value: _probability.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 20,
                  onChanged: (value) => setState(() => _probability = value.round()),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Opportunity updated successfully')),
            );
          },
          child: const Text('Update'),
        ),
      ],
    );
  }
}




