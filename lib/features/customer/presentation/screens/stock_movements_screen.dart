import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/presentation/widgets/customer_layout.dart';

class StockMovementsScreen extends ConsumerStatefulWidget {
  const StockMovementsScreen({super.key});

  @override
  ConsumerState<StockMovementsScreen> createState() => _StockMovementsScreenState();
}

class _StockMovementsScreenState extends ConsumerState<StockMovementsScreen> {
  bool _isLoading = true;
  String _selectedType = 'All';
  String _selectedWarehouse = 'All';
  String _searchQuery = '';

  final List<String> _types = ['All', 'In', 'Out', 'Transfer', 'Adjustment', 'Return'];
  final List<String> _warehouses = ['All', 'Main Warehouse', 'Branch A', 'Branch B', 'Online Store'];

  final List<Map<String, dynamic>> _movements = [
    {
      'id': 'MOV-001',
      'product': 'Laptop Pro X1',
      'type': 'In',
      'quantity': 50,
      'warehouse': 'Main Warehouse',
      'reference': 'PO-2024-001',
      'date': '2024-01-15 09:30',
      'user': 'John Admin',
      'notes': 'New stock received from supplier',
      'unitCost': 1200.00,
    },
    {
      'id': 'MOV-002',
      'product': 'Wireless Mouse',
      'type': 'Out',
      'quantity': -25,
      'warehouse': 'Main Warehouse',
      'reference': 'SO-2024-015',
      'date': '2024-01-15 14:20',
      'user': 'Sarah Sales',
      'notes': 'Sales order fulfillment',
      'unitCost': 45.00,
    },
    {
      'id': 'MOV-003',
      'product': 'USB Cable',
      'type': 'Transfer',
      'quantity': 100,
      'warehouse': 'Branch A',
      'reference': 'TR-2024-003',
      'date': '2024-01-15 11:15',
      'user': 'Mike Logistics',
      'notes': 'Transfer to branch for local sales',
      'unitCost': 8.50,
    },
    {
      'id': 'MOV-004',
      'product': 'Laptop Pro X1',
      'type': 'Adjustment',
      'quantity': -2,
      'warehouse': 'Main Warehouse',
      'reference': 'ADJ-2024-001',
      'date': '2024-01-15 16:45',
      'user': 'Lisa QA',
      'notes': 'Quality control - damaged units',
      'unitCost': 1200.00,
    },
    {
      'id': 'MOV-005',
      'product': 'Wireless Mouse',
      'type': 'Return',
      'quantity': 3,
      'warehouse': 'Main Warehouse',
      'reference': 'RET-2024-002',
      'date': '2024-01-15 13:30',
      'user': 'Customer Service',
      'notes': 'Customer return - defective product',
      'unitCost': 45.00,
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

  List<Map<String, dynamic>> get _filteredMovements {
    return _movements.where((movement) {
      final matchesType = _selectedType == 'All' || movement['type'] == _selectedType;
      final matchesWarehouse = _selectedWarehouse == 'All' || movement['warehouse'] == _selectedWarehouse;
      final matchesSearch = _searchQuery.isEmpty || 
          movement['product'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          movement['reference'].toLowerCase().contains(_searchQuery.toLowerCase());
      
      return matchesType && matchesWarehouse && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CustomerLayout(
      title: 'Stock Movements',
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
          _buildMovementsTable(),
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
                    hintText: 'Search movements...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: _showCreateMovementDialog,
                icon: const Icon(Icons.add),
                label: const Text('New Movement'),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accentGreen),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedType,
                  decoration: const InputDecoration(labelText: 'Movement Type'),
                  items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (value) => setState(() => _selectedType = value!),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _selectedWarehouse,
                  decoration: const InputDecoration(labelText: 'Warehouse'),
                  items: _warehouses.map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
                  onChanged: (value) => setState(() => _selectedWarehouse = value!),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    final totalMovements = _movements.length;
    final totalIn = _movements.where((m) => m['type'] == 'In').fold<int>(0, (sum, m) => sum + (m['quantity'] as int));
    final totalOut = _movements.where((m) => m['type'] == 'Out').fold<int>(0, (sum, m) => sum + (m['quantity'] as int).abs());
    final totalValue = _movements.fold<double>(0, (sum, m) => sum + ((m['quantity'] as int).abs() * (m['unitCost'] as double)));

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      crossAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard('Total Movements', totalMovements.toString(), AppTheme.accentBlue, Icons.swap_horiz),
        _buildStatCard('Stock In', totalIn.toString(), AppTheme.accentGreen, Icons.arrow_downward),
        _buildStatCard('Stock Out', totalOut.toString(), AppTheme.accentRed, Icons.arrow_upward),
        _buildStatCard('Total Value', '\$${totalValue.toStringAsFixed(0)}', AppTheme.accentPurple, Icons.attach_money),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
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
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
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
    );
  }

  Widget _buildMovementsTable() {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Stock Movements (${_filteredMovements.length})',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download),
                label: const Text('Export'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Product', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Type', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Quantity', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Warehouse', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Reference', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Date', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('User', style: TextStyle(color: Colors.white))),
                DataColumn(label: Text('Actions', style: TextStyle(color: Colors.white))),
              ],
              rows: _filteredMovements.map((movement) {
                return DataRow(
                  cells: [
                    DataCell(Text(movement['product'], style: const TextStyle(color: Colors.white))),
                    DataCell(_buildTypeChip(movement['type'])),
                    DataCell(_buildQuantityCell(movement['quantity'])),
                    DataCell(Text(movement['warehouse'], style: const TextStyle(color: Colors.white))),
                    DataCell(Text(movement['reference'], style: const TextStyle(color: Colors.white))),
                    DataCell(Text(movement['date'], style: const TextStyle(color: Colors.white))),
                    DataCell(Text(movement['user'], style: const TextStyle(color: Colors.white))),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.visibility, color: AppTheme.accentBlue),
                            onPressed: () => _viewMovement(movement),
                            tooltip: 'View Details',
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: AppTheme.accentOrange),
                            onPressed: () => _editMovement(movement),
                            tooltip: 'Edit',
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: AppTheme.accentRed),
                            onPressed: () => _deleteMovement(movement),
                            tooltip: 'Delete',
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

  Widget _buildTypeChip(String type) {
    Color color = type == 'In' ? AppTheme.accentGreen :
                  type == 'Out' ? AppTheme.accentRed :
                  type == 'Transfer' ? AppTheme.accentBlue :
                  type == 'Adjustment' ? AppTheme.accentOrange :
                  type == 'Return' ? AppTheme.accentPurple : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        type,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildQuantityCell(int quantity) {
    final isPositive = quantity >= 0;
    final color = isPositive ? AppTheme.accentGreen : AppTheme.accentRed;
    final icon = isPositive ? Icons.arrow_downward : Icons.arrow_upward;
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(
          quantity.abs().toString(),
          style: TextStyle(color: color, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _showCreateMovementDialog() {
    showDialog(
      context: context,
      builder: (context) => const CreateMovementDialog(),
    );
  }

  void _viewMovement(Map<String, dynamic> movement) {
    showDialog(
      context: context,
      builder: (context) => ViewMovementDialog(movement: movement),
    );
  }

  void _editMovement(Map<String, dynamic> movement) {
    showDialog(
      context: context,
      builder: (context) => EditMovementDialog(movement: movement),
    );
  }

  void _deleteMovement(Map<String, dynamic> movement) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Movement'),
        content: Text('Are you sure you want to delete movement ${movement['id']}?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Movement ${movement['id']} deleted')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: AppTheme.accentRed)),
          ),
        ],
      ),
    );
  }
}

class CreateMovementDialog extends StatefulWidget {
  const CreateMovementDialog({super.key});

  @override
  State<CreateMovementDialog> createState() => _CreateMovementDialogState();
}

class _CreateMovementDialogState extends State<CreateMovementDialog> {
  final _formKey = GlobalKey<FormState>();
  final _productController = TextEditingController();
  final _quantityController = TextEditingController();
  final _referenceController = TextEditingController();
  final _notesController = TextEditingController();
  String _selectedType = 'In';
  String _selectedWarehouse = 'Main Warehouse';
  double _unitCost = 0.0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create New Stock Movement'),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _productController,
                decoration: const InputDecoration(labelText: 'Product'),
                validator: (value) => value?.isEmpty == true ? 'Product is required' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedType,
                      decoration: const InputDecoration(labelText: 'Movement Type'),
                      items: ['In', 'Out', 'Transfer', 'Adjustment', 'Return']
                          .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                      onChanged: (value) => setState(() => _selectedType = value!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _quantityController,
                      decoration: const InputDecoration(labelText: 'Quantity'),
                      keyboardType: TextInputType.number,
                      validator: (value) => value?.isEmpty == true ? 'Quantity is required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedWarehouse,
                      decoration: const InputDecoration(labelText: 'Warehouse'),
                      items: ['Main Warehouse', 'Branch A', 'Branch B', 'Online Store']
                          .map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
                      onChanged: (value) => setState(() => _selectedWarehouse = value!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _referenceController,
                      decoration: const InputDecoration(labelText: 'Reference'),
                      validator: (value) => value?.isEmpty == true ? 'Reference is required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 2,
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
                const SnackBar(content: Text('Stock movement created successfully')),
              );
            }
          },
          child: const Text('Create'),
        ),
      ],
    );
  }
}

class ViewMovementDialog extends StatelessWidget {
  final Map<String, dynamic> movement;

  const ViewMovementDialog({super.key, required this.movement});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Movement ${movement['id']}'),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Product', movement['product']),
            _buildInfoRow('Type', movement['type']),
            _buildInfoRow('Quantity', movement['quantity'].toString()),
            _buildInfoRow('Warehouse', movement['warehouse']),
            _buildInfoRow('Reference', movement['reference']),
            _buildInfoRow('Date', movement['date']),
            _buildInfoRow('User', movement['user']),
            _buildInfoRow('Notes', movement['notes']),
            _buildInfoRow('Unit Cost', '\$${(movement['unitCost'] as double).toStringAsFixed(2)}'),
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
            width: 100,
            child: Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class EditMovementDialog extends StatefulWidget {
  final Map<String, dynamic> movement;

  const EditMovementDialog({super.key, required this.movement});

  @override
  State<EditMovementDialog> createState() => _EditMovementDialogState();
}

class _EditMovementDialogState extends State<EditMovementDialog> {
  late String _selectedType;
  late String _selectedWarehouse;
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedType = widget.movement['type'];
    _selectedWarehouse = widget.movement['warehouse'];
    _notesController.text = widget.movement['notes'];
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Movement ${widget.movement['id']}'),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: const InputDecoration(labelText: 'Movement Type'),
              items: ['In', 'Out', 'Transfer', 'Adjustment', 'Return']
                  .map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: (value) => setState(() => _selectedType = value!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedWarehouse,
              decoration: const InputDecoration(labelText: 'Warehouse'),
              items: ['Main Warehouse', 'Branch A', 'Branch B', 'Online Store']
                  .map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
              onChanged: (value) => setState(() => _selectedWarehouse = value!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(labelText: 'Notes'),
              maxLines: 2,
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
              const SnackBar(content: Text('Movement updated successfully')),
            );
          },
          child: const Text('Update'),
        ),
      ],
    );
  }
}




