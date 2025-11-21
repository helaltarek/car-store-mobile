import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import '../controllers/service_provider.dart';
import '../models/service.dart';
import '../utils/constants.dart';
import '../widgets/service_card.dart';
import '../widgets/search_bar.dart' as custom_search;
import '../widgets/filter_bar.dart' as custom_filter;
import 'book_service_screen.dart';

class ServiceMarketplaceScreen extends StatefulWidget {
  const ServiceMarketplaceScreen({super.key});

  @override
  State<ServiceMarketplaceScreen> createState() =>
      _ServiceMarketplaceScreenState();
}

class _ServiceMarketplaceScreenState extends State<ServiceMarketplaceScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _sortBy = 'name';
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ServiceProvider>().loadServices();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    // Search functionality can be implemented here
  }

  void _onCategoryChanged(String? category) {
    setState(() {
      _selectedCategory = category ?? 'All';
    });
  }

  void _onSortChanged(String? sortBy) {
    setState(() {
      _sortBy = sortBy ?? 'name';
    });
  }

  @override
  Widget build(BuildContext context) {
    final serviceProvider = Provider.of<ServiceProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Auto Services',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _showFilters = !_showFilters;
              });
            },
            icon: Icon(
              _showFilters ? Icons.filter_list_off : Icons.filter_list,
              color: AppColors.primaryDark,
            ),
          ),
        ],
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            child: custom_search.SearchBar(
              controller: _searchController,
              onSubmitted: _onSearch,
              hintText: 'Search services, mechanics...',
            ),
          ),

          // Filters (expandable)
          if (_showFilters)
            custom_filter.FilterBar(
              categories: [
                'All',
                'Maintenance',
                'Repair',
                'Customization',
                'Inspection'
              ],
              sortOptions: ['name', 'price_low', 'price_high', 'rating'],
              selectedCategory: _selectedCategory,
              selectedSort: _sortBy,
              onCategorySelected: _onCategoryChanged,
              onSortSelected: _onSortChanged,
            ),

          // Results Count
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${serviceProvider.services.length} Services',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Text(
                  'Sorted by: $_sortBy',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.spacing12),

          // Services Grid
          Expanded(
            child: serviceProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : serviceProvider.services.isEmpty
                    ? _buildEmptyState()
                    : _buildServicesGrid(serviceProvider.services),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.build_circle_outlined,
            size: 80,
            color: AppColors.secondarySilver,
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            'No services found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'Try adjusting your search or filters',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesGrid(List<Service> services) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
      child: MasonryGridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: AppDimensions.spacing12,
        crossAxisSpacing: AppDimensions.spacing12,
        itemCount: services.length,
        itemBuilder: (context, index) {
          return ServiceCard(
            service: services[index],
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => BookServiceScreen(service: services[index]),
            )),
          );
        },
      ),
    );
  }
}
