import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../injection.dart';
import '../../../../core/network/api_client.dart';
import '../../../product/presentation/provider/product_provider.dart';
import '../../../store/presentation/provider/store_provider.dart';
import '../../../company/presentation/provider/company_provider.dart';
import '../../../vehicle/presentation/provider/vehicle_provider.dart';
import '../../../cart/presentation/provider/cart_provider.dart';
import '../../../favorites/presentation/provider/favorites_provider.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../store/presentation/screens/store_listing_screen.dart';
import '../../../company/presentation/screens/company_listing_screen.dart';
import '../../../../controllers/service_provider.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../product/presentation/widget/product_card.dart';
import '../../../store/presentation/widgets/store_card.dart';
import '../../../company/presentation/widgets/company_card.dart';
import '../../../vehicle/presentation/widget/vehicle_card.dart';
import '../../../../widgets/service_card.dart';
import '../../../../utils/constants.dart';
import '../../../../routes/routes.dart';
import '../../../../core/widgets/app_header_widget.dart';
import 'explore_api_provider.dart';


class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with SingleTickerProviderStateMixin {
  ExploreApiProvider? _exploreApiProvider;
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _isFilterVisible = false;
  ScrollController _productsScrollController = ScrollController();
  ScrollController _storesScrollController = ScrollController();
  ScrollController _companiesScrollController = ScrollController();
  ScrollController _servicesScrollController = ScrollController();
  ScrollController _vehiclesScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);

    print('🚀 ExploreScreen: initState called');

    // Load all available data based on authentication
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAvailableData();
    });

    // Add search controller listener
    _searchController.addListener(_onSearchChanged);

    // Set up scroll controllers for pagination
    _setupScrollControllers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    _productsScrollController.dispose();
    _storesScrollController.dispose();
    _companiesScrollController.dispose();
    _servicesScrollController.dispose();
    _vehiclesScrollController.dispose();
    super.dispose();
  }

  void _setupScrollControllers() {
    _productsScrollController.addListener(() => _onScroll('products', _productsScrollController));
    _storesScrollController.addListener(() => _onScroll('stores', _storesScrollController));
    _companiesScrollController.addListener(() => _onScroll('companies', _companiesScrollController));
    _servicesScrollController.addListener(() => _onScroll('services', _servicesScrollController));
    _vehiclesScrollController.addListener(() => _onScroll('vehicles', _vehiclesScrollController));
  }

  // Handle infinite scroll for each tab
  void _onScroll(String type, ScrollController scrollController) {
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent * 0.8) {
      _loadMoreData(type);
    }
  }

  // Load more data for specific type
  Future<void> _loadMoreData(String type) async {
    if (_exploreApiProvider == null) return;

    try {
      await _exploreApiProvider!.loadMore(type);
      setState(() {}); // Refresh UI
    } catch (e) {
      print('❌ Failed to load more $type: $e');
    }
  }

  // Handle search changes
  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
    });
  }

  // Toggle filter visibility
  void _toggleFilter() {
    setState(() {
      _isFilterVisible = !_isFilterVisible;
    });
  }

  // Load data using the unified API based on authentication status
  void _loadAvailableData() async {
    try {
      // Initialize ExploreApiProvider if not done
      if (_exploreApiProvider == null) {
        final apiClient = sl<ApiClient>();
        _exploreApiProvider = ExploreApiProvider(apiClient);
      }

      // Load all data using unified endpoint
      await _exploreApiProvider!.loadInitialData();

      print('✅ ExploreScreen: Successfully loaded unified data');
      print('📊 Products: ${_exploreApiProvider!.products.length}');
      print('📊 Services: ${_exploreApiProvider!.services.length}');
      print('📊 Vehicles: ${_exploreApiProvider!.vehicles.length}');
      print('📊 Stores: ${_exploreApiProvider!.stores.length}');
      print('📊 Companies: ${_exploreApiProvider!.companies.length}');

      setState(() {}); // Refresh UI after loading
    } catch (e) {
      print('❌ ExploreScreen: Failed to load unified data: $e');
      setState(() {}); // Refresh UI even on error
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      showBottomNav: false,
      showAppBar: false,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).scaffoldBackgroundColor.withOpacity(0.95),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const AppHeaderWidget(),

            // Enhanced Tab Bar with better design
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                dividerColor: Colors.transparent,
                tabs: [
                  _buildTab('المنتجات', Icons.inventory_2, _exploreApiProvider?.products.length ?? 0),
                  _buildTab('المحلات', Icons.store, _exploreApiProvider?.stores.length ?? 0),
                  _buildTab('الشركات', Icons.business, _exploreApiProvider?.companies.length ?? 0),
                  _buildTab('الخدمات', Icons.build, _exploreApiProvider?.services.length ?? 0),
                  _buildTab('العربيات', Icons.directions_car, _exploreApiProvider?.vehicles.length ?? 0),
                ],
                indicator: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).primaryColor.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorPadding: const EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 4,
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  height: 1.2,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  height: 1.2,
                ),
                tabAlignment: TabAlignment.fill,
                padding: EdgeInsets.zero,
                splashBorderRadius: BorderRadius.circular(12),
                onTap: (index) {
                  // Refresh when switching tabs
                  setState(() {});
                },
              ),
            ),

            // Added spacing
            const SizedBox(height: 8),

            // Tab Bar View
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildProductsTab(),
                  _buildStoresTab(),
                  _buildCompaniesTab(),
                  _buildServicesTab(),
                  _buildVehiclesTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String label, IconData icon, int count) {
    return Tab(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label),
              if (count > 0) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    count.toString(),
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAuthRequiredScreen(String itemType) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.lock,
              size: 64,
              color: Theme.of(context).primaryColor.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'تحتاج إلى تسجيل الدخول',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'سجل دخولك لرؤية $itemType المميزة',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).pushNamed(Routes.login),
            icon: const Icon(Icons.login),
            label: const Text('تسجيل الدخول'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyDataScreen(String message, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 64,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            message,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade800,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'اسحب لأسفل للتحديث',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildProductsTab() {
    return Consumer4<AuthProvider, ProductProvider, CartProvider, FavoritesProvider>(
      builder: (context, authProvider, productProvider, cartProvider, favoritesProvider, child) {
        // If not authenticated, show login prompt
        if (!authProvider.isLoggedIn) {
          return _buildAuthRequiredScreen('المنتجات');
        }

        if (_exploreApiProvider?.isLoading == true && (_exploreApiProvider?.products.isEmpty ?? true)) {
          return const Center(child: CircularProgressIndicator());
        }

        final products = _exploreApiProvider?.products ?? [];

        if (products.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async => await _exploreApiProvider?.refreshType('products'),
            child: _buildEmptyDataScreen('لا توجد منتجات', Icons.inventory_2),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => await _exploreApiProvider?.refreshType('products'),
          child: ListView.builder(
            controller: _productsScrollController,
            padding: const EdgeInsets.all(12.0),
            itemCount: products.length + (_exploreApiProvider?.isLoading == true ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= products.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final product = products[index];
              final isFavorited = favoritesProvider.favorites.any((favorite) =>
                  favorite.favoritableId == product.id &&
                  favorite.favoritableType == 'product');

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: ProductCard(
                  product: product,
                  showAddToCart: false,
                  onTap: () => Navigator.of(context).pushNamed(
                    Routes.productDetail,
                    arguments: product,
                  ),
                  onAddToCart: () => cartProvider.addToCart(product.id, 1),
                  onToggleFavorite: () {
                    if (isFavorited) {
                      final favorite = favoritesProvider.favorites.firstWhere((f) =>
                          f.favoritableId == product.id &&
                          f.favoritableType == 'product');
                      favoritesProvider.removeFromFavorites(favorite.id);
                    } else {
                      favoritesProvider.addToFavorites(product.id, 'product');
                    }
                  },
                  isFavorited: isFavorited,
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildStoresTab() {
    return Consumer2<AuthProvider, StoreProvider>(
      builder: (context, authProvider, storeProvider, child) {
        if (!authProvider.isLoggedIn) {
          return _buildAuthRequiredScreen('المحلات');
        }

        if (_exploreApiProvider?.isLoading == true && (_exploreApiProvider?.stores.isEmpty ?? true)) {
          return const Center(child: CircularProgressIndicator());
        }

        final stores = _exploreApiProvider?.stores ?? [];

        if (stores.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async => await _exploreApiProvider?.refreshType('stores'),
            child: _buildEmptyDataScreen('لا توجد محلات', Icons.store),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => await _exploreApiProvider?.refreshType('stores'),
          child: ListView.builder(
            controller: _storesScrollController,
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            itemCount: stores.length + (_exploreApiProvider?.isLoading == true ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= stores.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final store = stores[index];
              return Container(
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                child: StoreCard(
                  store: store,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => StoreListingScreen(),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildCompaniesTab() {
    return Consumer2<AuthProvider, CompanyProvider>(
      builder: (context, authProvider, companyProvider, child) {
        if (!authProvider.isLoggedIn) {
          return _buildAuthRequiredScreen('الشركات');
        }

        if (_exploreApiProvider?.isLoading == true && (_exploreApiProvider?.companies.isEmpty ?? true)) {
          return const Center(child: CircularProgressIndicator());
        }

        final companies = _exploreApiProvider?.companies ?? [];

        if (companies.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async => await _exploreApiProvider?.refreshType('companies'),
            child: _buildEmptyDataScreen('لا توجد شركات', Icons.business),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => await _exploreApiProvider?.refreshType('companies'),
          child: ListView.builder(
            controller: _companiesScrollController,
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            itemCount: companies.length + (_exploreApiProvider?.isLoading == true ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= companies.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final company = companies[index];
              return Container(
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                child: CompanyCard(
                  company: company,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => CompanyListingScreen(),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildServicesTab() {
    return Consumer<ServiceProvider>(
      builder: (context, serviceProvider, child) {
        if (_exploreApiProvider?.isLoading == true && (_exploreApiProvider?.services.isEmpty ?? true)) {
          return const Center(child: CircularProgressIndicator());
        }

        final services = _exploreApiProvider?.services ?? [];

        if (services.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async => await _exploreApiProvider?.refreshType('services'),
            child: _buildEmptyDataScreen('لا توجد خدمات', Icons.build),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => await _exploreApiProvider?.refreshType('services'),
          child: ListView.builder(
            controller: _servicesScrollController,
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            itemCount: services.length + (_exploreApiProvider?.isLoading == true ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= services.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final service = services[index];
              return Container(
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                child: ServiceCard(
                  service: service,
                  onTap: () => Navigator.of(context).pushNamed(
                    Routes.bookService,
                    arguments: service,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildVehiclesTab() {
    return Consumer<VehicleProvider>(
      builder: (context, vehicleProvider, child) {
        if (_exploreApiProvider?.isLoading == true && (_exploreApiProvider?.vehicles.isEmpty ?? true)) {
          return const Center(child: CircularProgressIndicator());
        }

        final vehicles = _exploreApiProvider?.vehicles ?? [];

        if (vehicles.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async => await _exploreApiProvider?.refreshType('vehicles'),
            child: _buildEmptyDataScreen('لا توجد عربيات', Icons.directions_car),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => await _exploreApiProvider?.refreshType('vehicles'),
          child: ListView.builder(
            controller: _vehiclesScrollController,
            padding: const EdgeInsets.all(16),
            itemCount: vehicles.length + (_exploreApiProvider?.isLoading == true ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= vehicles.length) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              final vehicle = vehicles[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: VehicleCard(
                  vehicle: vehicle,
                  onTap: () {
                    // TODO: Navigate to vehicle detail screen
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}
