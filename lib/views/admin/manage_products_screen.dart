import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../features/product/domain/entities/product_entity.dart';
import '../../features/product/presentation/provider/product_provider.dart';
import '../../widgets/custom_button.dart';
import '../../core/widgets/custom_image_widget.dart';

class ManageProductsScreen extends StatefulWidget {
  const ManageProductsScreen({super.key});

  @override
  State<ManageProductsScreen> createState() => _ManageProductsScreenState();
}

class _ManageProductsScreenState extends State<ManageProductsScreen> {
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _categoryFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final products = productProvider.products;

    final filteredProducts = products.where((product) {
      final matchesSearch =
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              (product.description
                      ?.toLowerCase()
                      .contains(_searchQuery.toLowerCase()) ??
                  false);
      final matchesStatus = _statusFilter == 'All' ||
          (product.isActive ? 'Active' : 'Inactive') == _statusFilter;
      final matchesCategory =
          _categoryFilter == 'All' || product.categoryName == _categoryFilter;
      return matchesSearch && matchesStatus && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Manage Products',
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
            onPressed: _addNewProduct,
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
                    hintText: 'Search products...',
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
                              'Engine Parts',
                              'Brakes',
                              'Suspension',
                              'Electronics',
                              'Body Parts'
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

          // Products List
          Expanded(
            child: filteredProducts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 64,
                          color: AppColors.textSecondary.withOpacity(0.5),
                        ),
                        const SizedBox(height: AppDimensions.spacing16),
                        Text(
                          'No products found',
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
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return _buildProductCard(product);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(ProductEntity product) {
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
              // Product Image
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                  color: AppColors.secondarySilver.withOpacity(0.2),
                ),
                child: product.imageUrl != null
                    ? CustomImageWidget(
                        imageUrl: product.imageUrl!,
                        width: 60,
                        height: 60,
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius8),
                        errorWidget: Icon(
                          Icons.inventory_2,
                          color: AppColors.primaryDark,
                          size: 30,
                        ),
                      )
                    : Icon(
                        Icons.inventory_2,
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
                      product.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppDimensions.spacing4),
                    Text(
                      product.categoryName,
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
                  color: (product.isActive ? Colors.green : AppColors.accentRed)
                      .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius20),
                ),
                child: Text(
                  product.isActive ? 'Active' : 'Inactive',
                  style: TextStyle(
                    color:
                        product.isActive ? Colors.green : AppColors.accentRed,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Product Details
          Row(
            children: [
              Expanded(
                child: _buildDetailItem(
                  'Price',
                  '\$${product.price.toStringAsFixed(2)}',
                  Icons.attach_money,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'Stock',
                  product.stockQuantity.toString(),
                  Icons.inventory,
                ),
              ),
              Expanded(
                child: _buildDetailItem(
                  'Rating',
                  'N/A ⭐',
                  Icons.star,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Description
          Text(
            product.description ?? 'No description',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: AppDimensions.spacing20),

          // Actions
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'Edit',
                  onPressed: () => _editProduct(product),
                  type: ButtonType.secondary,
                  size: ButtonSize.small,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: CustomButton(
                  text: product.isActive ? 'Deactivate' : 'Activate',
                  onPressed: () => _toggleProductStatus(product),
                  type: product.isActive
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

  void _addNewProduct() {
    // Navigate to add product screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Add new product feature coming soon!')),
    );
  }

  void _editProduct(ProductEntity product) {
    // Navigate to edit product screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit product: ${product.name}')),
    );
  }

  void _toggleProductStatus(ProductEntity product) {
    final newStatus = product.isActive ? 'Inactive' : 'Active';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Product ${product.name} is now $newStatus')),
    );
  }
}
