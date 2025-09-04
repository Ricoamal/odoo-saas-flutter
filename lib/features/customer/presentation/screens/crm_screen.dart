import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/services/api_service.dart';
import '../../../../core/providers/api_provider.dart';

class CrmScreen extends ConsumerStatefulWidget {
  const CrmScreen({super.key});

  @override
  ConsumerState<CrmScreen> createState() => _CrmScreenState();
}

class _CrmScreenState extends ConsumerState<CrmScreen> {
  // This would typically come from a company settings provider or API
  String get _companyEmail => 'amalgamate.co.ke'; // Can be made dynamic
  
  // Track which leads are expanded
  final Set<int> _expandedLeads = {};

  @override
  Widget build(BuildContext context) {
    // Simulate empty state - in real app this would check if CRM data exists
    const bool hasCrmData = false;

    if (hasCrmData) {
      return _buildCrmContent();
    } else {
      return _buildEmptyState();
    }
  }

  void _showNewLeadWizard() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const NewLeadWizard(),
    );
  }

  void _toggleLeadExpansion(int index) {
    setState(() {
      if (_expandedLeads.contains(index)) {
        _expandedLeads.remove(index);
      } else {
        _expandedLeads.add(index);
      }
    });
  }

  Widget _buildCrmContent() {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(24.0),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.people_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('CRM Module', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Manage leads, opportunities, and customer relationships'),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Scaffold(
      body: Column(
        children: [
          // Breadcrumb Navigation
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width > 600 ? 24 : 16,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.2),
                  width: 1,
                ),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 400) {
                  // Very small screens - show simplified breadcrumb
                  return Row(
                    children: [
                      InkWell(
                        onTap: () {
                          // Navigate to dashboard
                          print('Navigate to Dashboard');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.home,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'CRM > Leads',
                                style: TextStyle(
                                  color: AppTheme.primaryPurple,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                } else if (constraints.maxWidth < 600) {
                  // Small screens - show compact breadcrumb
                  return Row(
                    children: [
                      InkWell(
                        onTap: () {
                          // Navigate to dashboard
                          print('Navigate to Dashboard');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.home,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Dashboard',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right,
                        size: 16,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          // Navigate to CRM module
                          print('Navigate to CRM Module');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            'CRM > Leads',
                            style: TextStyle(
                              color: AppTheme.primaryPurple,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  // Larger screens - show full breadcrumb
                  return Row(
                    children: [
                      InkWell(
                        onTap: () {
                          // Navigate to dashboard
                          print('Navigate to Dashboard');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Row(
                            children: [
                              Icon(
                                Icons.home,
                                size: 18,
                                color: Colors.grey[600],
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Dashboard',
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 12),
                      InkWell(
                        onTap: () {
                          // Navigate to CRM module
                          print('Navigate to CRM Module');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            'CRM',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 12),
                      InkWell(
                        onTap: () {
                          // Navigate to Leads section
                          print('Navigate to Leads Section');
                        },
                        borderRadius: BorderRadius.circular(4),
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            'Leads',
                            style: TextStyle(
                              color: AppTheme.primaryPurple,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          ),
          
          // Action Bar - New Button Only
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width > 600 ? 24 : 16,
              vertical: 20,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey.withOpacity(0.2),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                // New Lead Button
                ElevatedButton.icon(
                  onPressed: _showNewLeadWizard,
                  icon: const Icon(Icons.add, size: 20),
                  label: const Text(
                    'New Lead',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const Spacer(),
                // Search Icon
                IconButton(
                  onPressed: () {
                    // Handle search
                    print('Search leads');
                  },
                  icon: Icon(
                    Icons.search,
                    color: Colors.grey[600],
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          
          // Leads List - Table-like Design
          Expanded(
            child: Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Column(
                children: [
                  // Table Header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            'Lead Name',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Status',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Value',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Leads List
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(0),
                      itemCount: 8, // Simulate 8 leads
                      itemBuilder: (context, index) {
                        // Simulate different lead data
                        final leadData = _getLeadData(index);
                        final isExpanded = _expandedLeads.contains(index);
                        
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey.withOpacity(0.1),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Main Row - Clickable
                              InkWell(
                                onTap: () => _toggleLeadExpansion(index),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Row(
                                    children: [
                                      // Expand/Collapse Icon
                                      AnimatedRotation(
                                        turns: isExpanded ? 0.25 : 0,
                                        duration: const Duration(milliseconds: 200),
                                        child: Icon(
                                          Icons.keyboard_arrow_right,
                                          color: Colors.grey[600],
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      
                                      // Lead Name
                                      Expanded(
                                        flex: 3,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              leadData.name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                color: Theme.of(context).textTheme.bodyLarge?.color,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              leadData.company,
                                              style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      
                                      // Status
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: leadData.statusColor.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(
                                              color: leadData.statusColor.withOpacity(0.3),
                                              width: 1,
                                            ),
                                          ),
                                          child: Text(
                                            leadData.status,
                                            style: TextStyle(
                                              color: leadData.statusColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                      
                                      // Value
                                      Expanded(
                                        flex: 2,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              leadData.value,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 16,
                                                color: Theme.of(context).textTheme.bodyLarge?.color,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Est. Value',
                                              style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              
                              // Expanded Details
                              if (isExpanded)
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  child: Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).scaffoldBackgroundColor,
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(12),
                                        bottomRight: Radius.circular(12),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Divider
                                        Container(
                                          height: 1,
                                          color: Colors.grey.withOpacity(0.2),
                                        ),
                                        const SizedBox(height: 20),
                                        
                                        // Detailed Information Grid
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            // Left Column
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  _buildDetailItem('Email', leadData.email, Icons.email),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Phone', leadData.phone, Icons.phone),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Job Title', leadData.jobTitle, Icons.work),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Lead Source', leadData.leadSource, Icons.source),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Description', leadData.description, Icons.description),
                                                ],
                                              ),
                                            ),
                                            
                                            const SizedBox(width: 32),
                                            
                                            // Right Column
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  _buildDetailItem('Company Size', leadData.companySize, Icons.business),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Industry', leadData.industry, Icons.work),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Website', leadData.website, Icons.language),
                                                  const SizedBox(height: 16),
                                                  _buildDetailItem('Created', leadData.created, Icons.schedule),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        
                                        const SizedBox(height: 24),
                                        
                                        // Action Buttons
                                        Row(
                                          children: [
                                            Expanded(
                                              child: OutlinedButton.icon(
                                                onPressed: () => _showEditLeadDialog(leadData),
                                                icon: const Icon(Icons.edit, size: 18),
                                                label: const Text('Edit Lead'),
                                                style: OutlinedButton.styleFrom(
                                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                                  side: BorderSide(color: AppTheme.primaryPurple),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: ElevatedButton.icon(
                                                onPressed: () => _showConvertToOpportunityDialog(leadData),
                                                icon: const Icon(Icons.trending_up, size: 18),
                                                label: const Text('Convert'),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: AppTheme.accentGreen,
                                                  foregroundColor: Colors.white,
                                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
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
          ),
        ],
      ),
    );
  }

  // Helper method to generate sample lead data
  LeadData _getLeadData(int index) {
    final names = [
      'John Smith',
      'Sarah Johnson',
      'Michael Brown',
      'Emily Davis',
      'David Wilson',
      'Lisa Anderson',
      'Robert Taylor',
      'Jennifer Garcia',
    ];
    
    final companies = [
      'TechCorp Inc.',
      'Global Solutions',
      'Innovation Labs',
      'Digital Dynamics',
      'Future Systems',
      'Smart Solutions',
      'NextGen Corp.',
      'Elite Technologies',
    ];
    
    final statuses = [
      'New',
      'Qualified',
      'Proposal',
      'Negotiation',
      'New',
      'Qualified',
      'Proposal',
      'New',
    ];
    
    final statusColors = [
      AppTheme.accentGreen,
      AppTheme.primaryPurple,
      AppTheme.accentYellow,
      AppTheme.primaryPink,
      AppTheme.accentGreen,
      AppTheme.primaryPurple,
      AppTheme.accentYellow,
      AppTheme.accentGreen,
    ];
    
    final values = [
      '\$25,000',
      '\$45,000',
      '\$18,500',
      '\$32,000',
      '\$28,500',
      '\$15,000',
      '\$22,000',
      '\$35,000',
    ];
    
    final created = [
      '2 hours ago',
      '1 day ago',
      '2 days ago',
      '3 days ago',
      '1 week ago',
      '1 week ago',
      '2 weeks ago',
      '2 weeks ago',
    ];

    // Additional fields for expanded view
    final emails = [
      'john.smith@techcorp.com',
      'sarah.j@globalsolutions.com',
      'michael.b@innovationlabs.com',
      'emily.d@digitaldynamics.com',
      'david.w@futuresystems.com',
      'lisa.a@smartsolutions.com',
      'robert.t@nextgencorp.com',
      'jennifer.g@elitetech.com',
    ];

    final jobTitles = [
      'CTO',
      'VP of Sales',
      'Product Manager',
      'Marketing Director',
      'Operations Manager',
      'Business Analyst',
      'Engineering Lead',
      'Sales Manager',
    ];

    final phones = [
      '+1 (555) 123-4567',
      '+1 (555) 234-5678',
      '+1 (555) 345-6789',
      '+1 (555) 456-7890',
      '+1 (555) 567-8901',
      '+1 (555) 678-9012',
      '+1 (555) 789-0123',
      '+1 (555) 890-1234',
    ];

    final leadSources = [
      'Website',
      'Referral',
      'Cold Call',
      'LinkedIn',
      'Trade Show',
      'Email Campaign',
      'Social Media',
      'Partner',
    ];

    final descriptions = [
      'Interested in our enterprise solution for team collaboration.',
      'Looking for scalable CRM solution for growing sales team.',
      'Needs project management tools for remote development teams.',
      'Wants to improve customer engagement and retention.',
      'Seeks operational efficiency tools for manufacturing.',
      'Requires data analytics and reporting capabilities.',
      'Looking for integrated development and deployment platform.',
      'Needs sales automation and lead management system.',
    ];

    final companySizes = [
      '50-100 employees',
      '200-500 employees',
      '100-200 employees',
      '500-1000 employees',
      '1000+ employees',
      '50-100 employees',
      '200-500 employees',
      '100-200 employees',
    ];

    final industries = [
      'Technology',
      'Consulting',
      'Software Development',
      'Digital Marketing',
      'Manufacturing',
      'Financial Services',
      'Healthcare',
      'Retail',
    ];

    final websites = [
      'techcorp.com',
      'globalsolutions.com',
      'innovationlabs.com',
      'digitaldynamics.com',
      'futuresystems.com',
      'smartsolutions.com',
      'nextgencorp.com',
      'elitetech.com',
    ];
    
    return LeadData(
      name: names[index],
      company: companies[index],
      status: statuses[index],
      statusColor: statusColors[index],
      value: values[index],
      created: created[index],
      email: emails[index],
      jobTitle: jobTitles[index],
      phone: phones[index],
      leadSource: leadSources[index],
      description: descriptions[index],
      companySize: companySizes[index],
      industry: industries[index],
      website: websites[index],
    );
  }

  // Helper method to build detail items in expanded view
  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: Colors.grey[600],
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Theme.of(context).textTheme.bodyLarge?.color,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  void _showEditLeadDialog(LeadData leadData) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.edit, color: AppTheme.primaryPurple, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Edit Lead',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const SizedBox(
          width: 400,
          child: Text(
            'Edit lead functionality coming soon!',
            style: TextStyle(color: Colors.white70),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  void _showConvertToOpportunityDialog(LeadData leadData) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkBackground,
        title: Row(
          children: [
            Icon(Icons.transform, color: AppTheme.primaryPurple, size: 24),
            const SizedBox(width: 12),
            const Text(
              'Convert to Opportunity',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: const SizedBox(
          width: 400,
          child: Text(
            'Convert to opportunity functionality coming soon!',
            style: TextStyle(color: Colors.white70),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}

// Data class for lead information
class LeadData {
  final String name;
  final String company;
  final String status;
  final Color statusColor;
  final String value;
  final String created;
  final String email;
  final String jobTitle;
  final String phone;
  final String leadSource;
  final String description;
  final String companySize;
  final String industry;
  final String website;

  LeadData({
    required this.name,
    required this.company,
    required this.status,
    required this.statusColor,
    required this.value,
    required this.created,
    required this.email,
    required this.jobTitle,
    required this.phone,
    required this.leadSource,
    required this.description,
    required this.companySize,
    required this.industry,
    required this.website,
  });
}

// New Lead Wizard Modal
class NewLeadWizard extends ConsumerStatefulWidget {
  const NewLeadWizard({super.key});

  @override
  ConsumerState<NewLeadWizard> createState() => _NewLeadWizardState();
}

class _NewLeadWizardState extends ConsumerState<NewLeadWizard> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;
  
  // Form controllers
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _companyController = TextEditingController();
  final _positionController = TextEditingController();
  final _notesController = TextEditingController();
  final _estimatedValueController = TextEditingController();
  
  String _selectedSource = 'Website';

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _companyController.dispose();
    _positionController.dispose();
    _notesController.dispose();
    _estimatedValueController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _submitLead() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      try {
        final leadData = {
          'firstName': _firstNameController.text,
          'lastName': _lastNameController.text,
          'email': _emailController.text,
          'phone': _phoneController.text,
          'company': _companyController.text,
          'position': _positionController.text,
          'source': _selectedSource,
          'estimatedValue': double.tryParse(_estimatedValueController.text) ?? 0.0,
          'notes': _notesController.text,
        };

        // TODO: Replace with actual API call
        // final apiService = ref.read(apiServiceProvider);
        // await apiService.createCustomerLead(leadData);
        
        // Simulate API call
        await Future.delayed(const Duration(seconds: 1));

        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Lead created successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
        
        // Close modal
        Navigator.of(context).pop();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error creating lead: ${e.toString()}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isSubmitting = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width > 600 ? 600 : double.infinity,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).dialogBackgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.primaryPurple,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.person_add,
                    color: Colors.white,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Create New Lead',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            
            // Progress Steps
            Container(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: List.generate(3, (index) {
                  final isActive = index == _currentStep;
                  final isCompleted = index < _currentStep;
                  
                  return Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isCompleted 
                                ? AppTheme.accentGreen
                                : isActive 
                                    ? AppTheme.primaryPurple
                                    : Colors.grey[400],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isCompleted 
                                ? Icons.check
                                : Icons.person,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        if (index < 2)
                          Expanded(
                            child: Container(
                              height: 2,
                              color: isCompleted 
                                  ? AppTheme.accentGreen
                                  : Colors.grey[300],
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            
            // Step Labels
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Basic Info',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _currentStep == 0 
                            ? AppTheme.primaryPurple
                            : Colors.grey[600],
                        fontWeight: _currentStep == 0 
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Company Details',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _currentStep == 1 
                            ? AppTheme.primaryPurple
                            : Colors.grey[600],
                        fontWeight: _currentStep == 1 
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Lead Details',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _currentStep == 2 
                            ? AppTheme.primaryPurple
                            : Colors.grey[600],
                        fontWeight: _currentStep == 2 
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Form Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _formKey,
                  child: _buildStepContent(),
                ),
              ),
            ),
            
            // Action Buttons
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: Colors.grey.withOpacity(0.2),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previousStep,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: AppTheme.primaryPurple),
                        ),
                        child: const Text('Previous'),
                      ),
                    ),
                  if (_currentStep > 0) const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : (_currentStep == 2 ? _submitLead : _nextStep),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isSubmitting 
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : Text(_currentStep == 2 ? 'Create Lead' : 'Next'),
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

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildBasicInfoStep();
      case 1:
        return _buildCompanyDetailsStep();
      case 2:
        return _buildLeadDetailsStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildBasicInfoStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personal Information',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Enter the lead\'s basic contact information',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 24),
        
        // First Name & Last Name
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _firstNameController,
                decoration: const InputDecoration(
                  labelText: 'First Name *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'First name is required';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _lastNameController,
                decoration: const InputDecoration(
                  labelText: 'Last Name *',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Last name is required';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Email
        TextFormField(
          controller: _emailController,
          decoration: const InputDecoration(
            labelText: 'Email Address *',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.email),
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Email is required';
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        
        // Phone
        TextFormField(
          controller: _phoneController,
          decoration: const InputDecoration(
            labelText: 'Phone Number',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.phone),
          ),
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }

  Widget _buildCompanyDetailsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Company Information',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Tell us about the lead\'s company',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 24),
        
        // Company Name
        TextFormField(
          controller: _companyController,
          decoration: const InputDecoration(
            labelText: 'Company Name *',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.business),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Company name is required';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        
        // Job Title
        TextFormField(
          controller: _positionController,
          decoration: const InputDecoration(
            labelText: 'Job Title',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.work),
          ),
        ),
        const SizedBox(height: 16),
        
        // Lead Source
        DropdownButtonFormField<String>(
          value: _selectedSource,
          decoration: const InputDecoration(
            labelText: 'Lead Source',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.source),
          ),
          items: const [
            DropdownMenuItem(value: 'Website', child: Text('Website')),
            DropdownMenuItem(value: 'Referral', child: Text('Referral')),
            DropdownMenuItem(value: 'Cold Call', child: Text('Cold Call')),
            DropdownMenuItem(value: 'Social Media', child: Text('Social Media')),
            DropdownMenuItem(value: 'Email Campaign', child: Text('Email Campaign')),
          ],
          onChanged: (value) {
            setState(() {
              _selectedSource = value!;
            });
          },
        ),
      ],
    );
  }

  Widget _buildLeadDetailsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Lead Details',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Additional information about this lead',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 24),
        
        // Estimated Value
        TextFormField(
          controller: _estimatedValueController,
          decoration: const InputDecoration(
            labelText: 'Estimated Value',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.attach_money),
            hintText: 'e.g., 25000',
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        
        // Notes
        TextFormField(
          controller: _notesController,
          decoration: const InputDecoration(
            labelText: 'Notes',
            border: OutlineInputBorder(),
            hintText: 'Additional notes about this lead...',
            alignLabelWithHint: true,
          ),
          maxLines: 4,
          textAlignVertical: TextAlignVertical.top,
        ),
      ],
    );
  }


}
