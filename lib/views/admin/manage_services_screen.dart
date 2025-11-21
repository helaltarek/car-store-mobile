import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../models/service.dart';
import '../../controllers/service_provider.dart';
import '../../widgets/custom_button.dart';
import '../../core/widgets/custom_image_widget.dart';

class ManageServicesScreen extends StatefulWidget {
  const ManageServicesScreen({super.key});

  @override
  State<ManageServicesScreen> createState() => _ManageServicesScreenState();
}

class _ManageServicesScreenState extends State<ManageServicesScreen> {
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _categoryFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final serviceProvider = Provider.of<ServiceProvider>(context);
    final services = serviceProvider.services;

    final filteredServices = services.where((service) {
      final matchesSearch =
          service.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              service.description
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase());
      final matchesStatus = _statusFilter == 'All' ||
          (service.isAvailable ? 'Active' : 'Inactive') == _statusFilter;
      final matchesCategory =
          _categoryFilter == 'All' || service.category == _categoryFilter;
      return matchesSearch && matchesStatus && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Manage Services',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: AppColors.primaryDark),
            onPressed: _addNewService,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Bar
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacing20),
            color: AppColors.backgroundLight,
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search services...',
                    prefixIcon:
                        Icon(Icons.search, color: AppColors.primaryDark),
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      borderSide: BorderSide(
                        color: AppColors.secondarySilver,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      borderSide: BorderSide(
                        color: AppColors.primaryDark,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                          const SizedBox(height: AppDimensions.spacing4),
                          DropdownButtonFormField<String>(
                            value: _statusFilter,
                            items: ['All', 'Active', 'Inactive']
                                .map((status) => DropdownMenuItem(
                                      value: status,
                                      child: Text(status),
                                    ))
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _statusFilter = value!),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.spacing12,
                                vertical: AppDimensions.spacing8,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spacing16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Category',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                          const SizedBox(height: AppDimensions.spacing4),
                          DropdownButtonFormField<String>(
                            value: _categoryFilter,
                            items: [
                              'All',
                              'Maintenance',
                              'Repair',
                              'Installation',
                              'Inspection',
                              'Cleaning'
                            ]
                                .map((category) => DropdownMenuItem(
                                      value: category,
                                      child: Text(category),
                                    ))
                                .toList(),
                            onChanged: (value) =>
                                setState(() => _categoryFilter = value!),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppDimensions.spacing12,
                                vertical: AppDimensions.spacing8,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Services List
          Expanded(
            child: filteredServices.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.build_outlined,
                          size: 64,
                          color: AppColors.textSecondary.withOpacity(0.5),
                        ),
                        const SizedBox(height: AppDimensions.spacing16),
                        Text(
                          'No services found',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                        ),
                        const SizedBox(height: AppDimensions.spacing8),
                        Text(
                          'Try adjusting your search or filters',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(AppDimensions.spacing20),
                    itemCount: filteredServices.length,
                    itemBuilder: (context, index) {
                      final service = filteredServices[index];
                      return _buildServiceCard(service);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(Service service) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing16),
      padding: const EdgeInsets.all(AppDimensions.spacing20),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              // Service Image
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                  color: AppColors.secondarySilver.withOpacity(0.2),
                ),
                child: service.images.isNotEmpty
                    ? CustomImageWidget(
                        imageUrl: service.images.first,
                        width: 60,
                        height: 60,
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius8),
                        errorWidget: Icon(
                          Icons.build,
                          color: AppColors.primaryDark,
                          size: 30,
                        ),
                      )
                    : Icon(
                        Icons.build,
                        color: AppColors.primaryDark,
                        size: 30,
                      ),
              ),
              const SizedBox(width: AppDimensions.spacing16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppDimensions.spacing4),
                    Text(
                      service.category,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing12,
                  vertical: AppDimensions.spacing4,
                ),
                decoration: BoxDecoration(
                  color:
                      (service.isAvailable ? Colors.green : AppColors.accentRed)
                          .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius20),
                ),
                child: Text(
                  service.isAvailable ? 'Active' : 'Inactive',
                  style: TextStyle(
                    color: service.isAvailable
                        ? Colors.green
                        : AppColors.accentRed,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Service Details
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'Price',
                  '\$${service.price.toStringAsFixed(2)}',
                  Icons.attach_money,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'Duration',
                  '${service.estimatedDuration.inMinutes} min',
                  Icons.schedule,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'Rating',
                  '${service.rating.toStringAsFixed(1)} ⭐',
                  Icons.star,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Description
          Text(
            service.description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: AppDimensions.spacing12),

          // Trader Info
          Row(
            children: [
              Icon(Icons.business, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: AppDimensions.spacing8),
              Text(
                'By: ${service.traderName}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing20),

          // Actions
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'Edit',
                  onPressed: () => _editService(service),
                  type: ButtonType.secondary,
                  size: ButtonSize.small,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: CustomButton(
                  text: service.isAvailable ? 'Deactivate' : 'Activate',
                  onPressed: () => _toggleServiceStatus(service),
                  type: service.isAvailable
                      ? ButtonType.secondary
                      : ButtonType.primary,
                  size: ButtonSize.small,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.primaryDark),
        const SizedBox(height: AppDimensions.spacing4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }

  void _addNewService() {
    // Navigate to add service screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add new service feature coming soon!')),
    );
  }

  void _editService(Service service) {
    // Navigate to edit service screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit service: ${service.name}')),
    );
  }

  void _toggleServiceStatus(Service service) {
    final newStatus = service.isAvailable ? 'Inactive' : 'Active';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Service ${service.name} is now $newStatus')),
    );
  }
}
