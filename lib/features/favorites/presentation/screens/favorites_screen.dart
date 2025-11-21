import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../product/presentation/widget/product_card.dart';
import '../../../store/presentation/widgets/store_card.dart';
import '../../../company/presentation/widgets/company_card.dart';
import '../provider/favorites_provider.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../../utils/constants.dart';
import '../../../../routes/routes.dart';
import '../../../../core/widgets/app_header_widget.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // Load favorites when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FavoritesProvider>(context, listen: false).loadFavorites();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      showBottomNav: false,
      body: Column(
        children: [
          // Header
          const AppHeaderWidget(),

          // Tab Bar
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'المنتجات'),
                Tab(text: 'المتاجر'),
                Tab(text: 'الشركات'),
              ],
              labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              unselectedLabelStyle: Theme.of(context).textTheme.titleMedium,
              indicatorColor: Theme.of(context).colorScheme.primary,
              indicatorWeight: 3,
              indicatorSize: TabBarIndicatorSize.label,
              labelColor: Theme.of(context).colorScheme.primary,
              unselectedLabelColor:
                  Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),

          // Tab Bar View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildProductsTab(),
                _buildStoresTab(),
                _buildCompaniesTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsTab() {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final cartProvider = Provider.of(context, listen: false);

    if (favoritesProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final productFavorites = favoritesProvider.favorites
        .where((favorite) => favorite.favoritableType == 'product')
        .toList();

    if (productFavorites.isEmpty) {
      return _buildEmptyState('لا توجد منتجات مفضلة');
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: AppDimensions.spacing12,
        mainAxisSpacing: AppDimensions.spacing12,
      ),
      itemCount: productFavorites.length,
      itemBuilder: (context, index) {
        final favorite = productFavorites[index];
        final product = favorite.favoritable as dynamic; // ProductEntity

        return ProductCard(
          product: product,
          onTap: () => Navigator.of(context).pushNamed(
            Routes.productDetail,
            arguments: product,
          ),
          onAddToCart: () => cartProvider.addToCart(product.id, 1),
          onToggleFavorite: () {
            favoritesProvider.removeFromFavorites(favorite.id);
          },
          isFavorited: true,
        );
      },
    );
  }

  Widget _buildStoresTab() {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    if (favoritesProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final storeFavorites = favoritesProvider.favorites
        .where((favorite) => favorite.favoritableType == 'store')
        .toList();

    if (storeFavorites.isEmpty) {
      return _buildEmptyState('لا توجد متاجر مفضلة');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: storeFavorites.length,
      itemBuilder: (context, index) {
        final favorite = storeFavorites[index];
        final store = favorite.favoritable as dynamic; // StoreEntity

        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: StoreCard(
            store: store,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const SizedBox(), // StoreListingScreen
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCompaniesTab() {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    if (favoritesProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final companyFavorites = favoritesProvider.favorites
        .where((favorite) => favorite.favoritableType == 'company')
        .toList();

    if (companyFavorites.isEmpty) {
      return _buildEmptyState('لا توجد شركات مفضلة');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: companyFavorites.length,
      itemBuilder: (context, index) {
        final favorite = companyFavorites[index];
        final company = favorite.favoritable as dynamic; // CompanyEntity

        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: CompanyCard(
            company: company,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const SizedBox(), // CompanyListingScreen
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'يمكنك إضافة العناصر المفضلة من خلال النقر على أيقونة القلب',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
