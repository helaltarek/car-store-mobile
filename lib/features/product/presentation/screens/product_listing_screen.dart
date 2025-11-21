import 'package:car_store_flutter/features/product/presentation/screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import '../provider/product_provider.dart';
import '../../domain/entities/product_entity.dart';
import '../../../../utils/constants.dart';
import '../../../../routes/routes.dart';
import '../widget/product_card.dart';
import '../../../../widgets/filter_bar.dart' as custom_filter;
import '../../../../widgets/search_bar.dart' as custom_search;
import '../../../cart/presentation/provider/cart_provider.dart';
import '../../../favorites/presentation/provider/favorites_provider.dart';

class ProductListingScreen extends StatefulWidget {
  const ProductListingScreen({super.key});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _selectedCategory = 'All';
  String _sortBy = 'name';
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    // Load products when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadProducts();
    });

    // Add scroll listener for infinite scroll
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      // Reached the bottom, load more products
      context.read<ProductProvider>().loadMoreProducts();
    }
  }

  void _onSearch(String query) {
    context.read<ProductProvider>().setSearchQuery(query);
  }

  void _onCategoryChanged(String? category) {
    setState(() {
      _selectedCategory = category ?? 'All';
    });
    context
        .read<ProductProvider>()
        .setSelectedCategory(category == 'All' ? null : category);
  }

  void _onSortChanged(String? sortBy) {
    setState(() {
      _sortBy = sortBy ?? 'name';
    });
    context.read<ProductProvider>().setSorting(sortBy ?? 'name');
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Auto Parts',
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
              hintText: 'Search parts, accessories...',
            ),
          ),

          // Filters (expandable)
          if (_showFilters)
            custom_filter.FilterBar(
              categories: const [
                'All',
                'Engine',
                'Brakes',
                'Suspension',
                'Electrical'
              ],
              sortOptions: const ['name', 'price_low', 'price_high', 'rating'],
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
                  '${productProvider.products.length} Products',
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

          // Products Grid
          Expanded(
            child: productProvider.isLoading && productProvider.products.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : productProvider.products.isEmpty
                    ? _buildEmptyState()
                    : _buildProductsGrid(productProvider),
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
            Icons.inventory_2_outlined,
            size: 80,
            color: AppColors.secondarySilver,
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            'No products found',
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

  Widget _buildProductsGrid(ProductProvider provider) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
      child: GridView.builder(
        controller: _scrollController,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppDimensions.spacing12,
          mainAxisSpacing: AppDimensions.spacing12,
          childAspectRatio: 0.5,
        ),
        itemCount: provider.products.length + (provider.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == provider.products.length) {
            // Loading indicator at the bottom
            return const Center(child: CircularProgressIndicator());
          }

          final product = provider.products[index];

          // Check if product is favorited (get from favorites list)
          final isFavorited = favoritesProvider.favorites
              .any((fav) => fav.favoritableId == product.id && fav.favoritableType == 'Product');

          return ProductCard(
            product: product,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) {
                  return ProductDetailScreen(product: product);
                },
              ));
            },
            onAddToCart: () async {
              await cartProvider.addToCart(product.id, 1);

              // Show snackbar feedback
              if (cartProvider.error == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppColors.textLight,
                        ),
                        const SizedBox(width: AppDimensions.spacing8),
                        Text(
                          '${product.name} added to cart!',
                          style: const TextStyle(color: AppColors.textLight),
                        ),
                      ],
                    ),
                    backgroundColor: AppColors.success,
                    duration: const Duration(seconds: 2),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(cartProvider.error!),
                    backgroundColor: AppColors.error,
                    duration: const Duration(seconds: 3),
                  ),
                );
              }
            },
            onToggleFavorite: () async {
              if (isFavorited) {
                // Find the favorite entity to get its ID for removal
                final favoriteToRemove = favoritesProvider.favorites
                    .firstWhere(
                      (fav) => fav.favoritableId == product.id && fav.favoritableType == 'Product',
                    );
                await favoritesProvider.removeFromFavorites(favoriteToRemove.id);
              } else {
                await favoritesProvider.addToFavorites(product.id, 'Product');
              }
            },
            isFavorited: isFavorited,
          );
        },
      ),
    );
  }
}
