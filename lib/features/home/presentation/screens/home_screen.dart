import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart'
    as carousel_slider_controller;
import '../../../banner/presentation/widget/banner_widget.dart';
import '../../../banner/presentation/provider/banner_provider.dart';
import '../../../category/presentation/widget/home_category_widget.dart';
import '../../../category/presentation/provider/category_provider.dart'
    as feature_category_provider;
import '../../../offer/presentation/widget/special_offers.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../provider/home_controller.dart';
import '../../../product/presentation/provider/product_provider.dart';
import '../../../store/presentation/provider/store_provider.dart';
import '../../../company/presentation/provider/company_provider.dart';
import '../../../../controllers/service_provider.dart';
import '../../../../controllers/category_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../routes/routes.dart';
import '../../../../widgets/search_bar.dart' as custom_search;
import '../../../product/presentation/widget/product_card.dart';
import '../../../store/presentation/widgets/store_card.dart';
import '../../../company/presentation/widgets/company_card.dart';
import '../../../../widgets/service_card.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../product/presentation/screens/product_listing_screen.dart';
import '../../../store/presentation/screens/store_listing_screen.dart';
import '../../../company/presentation/screens/company_listing_screen.dart';
import '../../../../views/service_marketplace_screen.dart';
import '../../../product/presentation/screens/profile_screen.dart';
import '../provider/search_provider.dart';
import '../../../../core/widgets/app_header_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    if (query.isNotEmpty) {
      // Use the search provider to search
      Provider.of<SearchProvider>(context, listen: false).search(query);
      Navigator.of(context).pushNamed(
        Routes.searchResults,
        arguments: query,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    // Load home data when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HomeController>(context, listen: false).loadHomeData();
      Provider.of<BannerProvider>(context, listen: false).loadBanners();
      Provider.of<feature_category_provider.CategoryProvider>(context,
              listen: false)
          .loadCategories();
      Provider.of<ProductProvider>(context, listen: false).loadProducts(context);
      Provider.of<StoreProvider>(context, listen: false).loadStores(context);
      Provider.of<CompanyProvider>(context, listen: false).loadCompanies();
    });
  }

  Future loadData() async {
    await Provider.of<feature_category_provider.CategoryProvider>(context,
            listen: false)
        .loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final storeProvider = Provider.of<StoreProvider>(context);
    final companyProvider = Provider.of<CompanyProvider>(context);
    final serviceProvider = Provider.of<ServiceProvider>(context);
    final homeController = Provider.of<HomeController>(context);
    final bannerProvider = Provider.of<BannerProvider>(context);

    return Scaffold(
      body: Column(
        children: [
          const AppHeaderWidget(),
          Expanded(
            child: SafeArea(
              bottom: false,
              child: RefreshIndicator(
                onRefresh: () async {
                  bannerProvider.loadBanners();
                  await Provider.of<ProductProvider>(context, listen: false).loadProducts(context);
                  Provider.of<HomeController>(context, listen: false).loadHomeData();
                  await Provider.of<StoreProvider>(context, listen: false).loadStores(context);
                  await Provider.of<CompanyProvider>(context, listen: false).loadCompanies();
                  await Provider.of<ServiceProvider>(context, listen: false).loadServices();
                },
                child: CustomScrollView(
                  slivers: [

            // Main Content
            SliverList(
              delegate: SliverChildListDelegate([
                // Banner Section - First and Separate
                BannerWidget(bannerProvider: bannerProvider),

                  // Categories Section
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(bottom: 12),
                          child: Text(
                            'الأقسام',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const HomeCategoryWidget(),
                      ],
                    ),
                  ),

                // Quick Access Section (Modernized)
                _buildModernQuickAccessSection(context),

                // Campaigns Section
                if (homeController.campaigns.isNotEmpty)
                  _buildModernCampaignsSection(homeController),

                // Special Offers Section
                SpecialOffers(homeController: homeController),

                // Featured Products
                _buildModernSection(
                  context: context,
                  title: 'المنتجات المميزة',
                  subtitle: 'أفضل قطع الغيار والإكسسوارات',
                  icon: Icons.star,
                  iconColor: Colors.amber,
                  child: _buildFeaturedProducts(productProvider),
                  onViewAll: () => Navigator.of(context).pushNamed(Routes.productListing),
                ),

                // Featured Stores
                _buildModernSection(
                  context: context,
                  title: 'المحلات المميزة',
                  subtitle: 'أكثر محلات قطع الغيار ثقة',
                  icon: Icons.store,
                  iconColor: Colors.blue,
                  child: _buildFeaturedStores(storeProvider),
                  onViewAll: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const StoreListingScreen()),
                  ),
                ),

                // Featured Companies
                _buildModernSection(
                  context: context,
                  title: 'الشركات الرائدة',
                  subtitle: 'شركات قطع الغيار الأكثر تفوقاً',
                  icon: Icons.business,
                  iconColor: Colors.purple,
                  child: _buildFeaturedCompanies(companyProvider),
                  onViewAll: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const CompanyListingScreen()),
                  ),
                ),

                // Popular Services
                _buildModernSection(
                  context: context,
                  title: 'الخدمات الشائعة',
                  subtitle: 'أكثر الخدمات طلباً هذا الشهر',
                  icon: Icons.build,
                  iconColor: Colors.green,
                  child: _buildPopularServices(serviceProvider),
                  onViewAll: () => Navigator.of(context).pushNamed(Routes.serviceMarketplace),
                ),

                // Bottom spacing
                const SizedBox(height: 32),
              ]),
            ),
          ],
        ),
      ),
            ),
              ),
           ] ),

        );


  }

  Widget _buildSection({
    required String title,
    required String subtitle,
    required Widget child,
    VoidCallback? onViewAll,
  }) {
    return Container(
      margin: const EdgeInsets.only(
          bottom: AppDimensions.spacing24, top: AppDimensions.spacing24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.6),
                          ),
                    ),
                  ],
                ),
                if (onViewAll != null)
                  TextButton(
                    onPressed: onViewAll,
                    child: Text(
                      'View All',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          child,
        ],
      ),
    );
  }

  Widget _buildFeaturedProducts(ProductProvider provider) {
    if (provider.isLoading && provider.products.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacing32),
          child: CircularProgressIndicator(),
        ),
      );
    }

    final products = provider.products.take(6).toList();

    return Container(
      height: 400,
      constraints: const BoxConstraints(
        maxHeight: 410,
        minHeight: 350,
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
        itemCount: products.length + (provider.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == products.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.spacing16),
                child: CircularProgressIndicator(),
              ),
            );
          }
          return Container(
            width: MediaQuery.of(context).size.width * 0.6, // Responsive width
            margin: const EdgeInsets.only(right: AppDimensions.spacing12),
            child: ProductCard(
              product: products[index],
              onTap: () => Navigator.of(context).pushNamed(
                Routes.productDetail,
                arguments: products[index],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPopularServices(ServiceProvider provider) {
    if (provider.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacing32),
          child: CircularProgressIndicator(),
        ),
      );
    }

    final services = provider.services.take(6).toList();

    return SizedBox(
      height: 450,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
        itemCount: services.length,
        itemBuilder: (context, index) {
          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: AppDimensions.spacing12),
            child: ServiceCard(
              service: services[index],
              onTap: () => Navigator.of(context).pushNamed(
                Routes.bookService,
                arguments: services[index],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedStores(StoreProvider provider) {
    if (provider.isLoading && provider.stores.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacing32),
          child: CircularProgressIndicator(),
        ),
      );
    }

    final stores = provider.stores.take(6).toList();

    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
        itemCount: stores.length + (provider.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == stores.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.spacing16),
                child: CircularProgressIndicator(),
              ),
            );
          }
          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: AppDimensions.spacing12),
            child: StoreCard(
              store: stores[index],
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
  }

  Widget _buildFeaturedCompanies(CompanyProvider provider) {
    if (provider.isLoading && provider.companies.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacing32),
          child: CircularProgressIndicator(),
        ),
      );
    }

    final companies = provider.companies.take(6).toList();

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
        itemCount: companies.length + (provider.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == companies.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(AppDimensions.spacing16),
                child: CircularProgressIndicator(),
              ),
            );
          }
          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: AppDimensions.spacing12),
            child: CompanyCard(
              company: companies[index],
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
  }

  Widget _buildQuickAccessSection(
      StoreProvider storeProvider, CompanyProvider companyProvider) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppDimensions.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
            child: Text(
              'الوصول السريع',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildQuickAccessCard(
                icon: Icons.store,
                title: 'المحلات التجارية',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const StoreListingScreen()),
                ),
              ),
              _buildQuickAccessCard(
                icon: Icons.business,
                title: 'الشركات',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const CompanyListingScreen()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        padding: const EdgeInsets.all(AppDimensions.spacing20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppDimensions.radius16),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: AppDimensions.spacing12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampaignsSection(HomeController homeController) {
    final campaigns = homeController.campaigns;

    if (homeController.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.spacing32),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (campaigns.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: AppDimensions.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
            child: Text(
              'الحملات الترويجية',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
          ),
          const SizedBox(height: AppDimensions.spacing12),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing16),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                final campaign = campaigns[index];
                return Container(
                  width: 280,
                  margin: const EdgeInsets.only(right: AppDimensions.spacing12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppDimensions.radius16),
                    image: DecorationImage(
                      image: NetworkImage(campaign['image'] ?? ''),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius16),
                      gradient: LinearGradient(
                        colors: [
                          Colors.red.withOpacity(0.7),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                    padding: const EdgeInsets.all(AppDimensions.spacing16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          campaign['title'] ?? '',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                        const SizedBox(height: AppDimensions.spacing4),
                        Text(
                          campaign['description'] ?? '',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildSpecialOffers(HomeController homeController) {
  //   final offer = homeController.specialOffer;
  //   return Container(
  //     margin: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
  //     padding: const EdgeInsets.all(AppDimensions.spacing20),
  //     decoration: BoxDecoration(
  //       gradient: const LinearGradient(
  //         colors: [AppColors.accentRed, AppColors.primaryDark],
  //         begin: Alignment.topLeft,
  //         end: Alignment.bottomRight,
  //       ),
  //       borderRadius: BorderRadius.circular(AppDimensions.radius16),
  //     ),
  //     child: Row(
  //       children: [
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(
  //                 offer['title'] as String,
  //                 style: Theme.of(context).textTheme.headlineSmall?.copyWith(
  //                       color: AppColors.textLight,
  //                       fontWeight: FontWeight.w700,
  //                     ),
  //               ),
  //               const SizedBox(height: AppDimensions.spacing4),
  //               Text(
  //                 offer['subtitle'] as String,
  //                 style: Theme.of(context).textTheme.bodyLarge?.copyWith(
  //                       color: AppColors.textLight.withOpacity(0.9),
  //                     ),
  //               ),
  //               const SizedBox(height: AppDimensions.spacing12),
  //               ElevatedButton(
  //                 onPressed: () =>
  //                     Navigator.of(context).pushNamed(offer['route'] as String),
  //                 style: ElevatedButton.styleFrom(
  //                   backgroundColor: AppColors.accentYellow,
  //                   foregroundColor: AppColors.primaryDark,
  //                   padding: const EdgeInsets.symmetric(
  //                     horizontal: AppDimensions.spacing20,
  //                     vertical: AppDimensions.spacing8,
  //                   ),
  //                 ),
  //                 child: Text(offer['buttonText'] as String),
  //               ),
  //             ],
  //           ),
  //         ),
  //         const Icon(
  //           Icons.local_offer,
  //           color: AppColors.accentYellow,
  //           size: 60,
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildModernQuickAccessSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(24),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal.shade400, Colors.green.shade500],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.bolt,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'الوصول السريع',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'استكشف أشهر الخدمات وأكثرها طلباً',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildModernQuickAccessCard(
                context: context,
                icon: Icons.store,
                title: 'المحلات التجارية',
                subtitle: 'متاجر قطع الغيار',
                gradient: [Colors.blue.shade400, Colors.blue.shade600],
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const StoreListingScreen()),
                ),
              ),
              _buildModernQuickAccessCard(
                context: context,
                icon: Icons.business,
                title: 'الشركات',
                subtitle: 'شركات التصنيع',
                gradient: [Colors.purple.shade400, Colors.purple.shade600],
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CompanyListingScreen()),
                ),
              ),
              _buildModernQuickAccessCard(
                context: context,
                icon: Icons.build,
                title: 'الخدمات',
                subtitle: 'خدمات الصيانة',
                gradient: [Colors.orange.shade400, Colors.orange.shade600],
                onTap: () => Navigator.of(context).pushNamed(Routes.serviceMarketplace),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModernQuickAccessCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.25,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: gradient.first.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: Colors.white,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernCampaignsSection(HomeController homeController) {
    final campaigns = homeController.campaigns;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.red.shade400, Colors.pink.shade500],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.campaign,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'الحملات الترويجية',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                final campaign = campaigns[index];
                return Container(
                  width: 280,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [Colors.red.shade100, Colors.pink.shade100],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.shade200.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      if (campaign['image'] != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            campaign['image'] ?? '',
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.grey.shade300, Colors.grey.shade500],
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.image,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              );
                            },
                          ),
                        ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.7),
                              Colors.transparent,
                              Colors.black.withOpacity(0.3),
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              campaign['title'] ?? '',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              campaign['description'] ?? '',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.white.withOpacity(0.9),
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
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
    );
  }

  Widget _buildModernSection({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Widget child,
    required VoidCallback onViewAll,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(20),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      iconColor.withOpacity(0.3),
                      iconColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: iconColor.withOpacity(0.8),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: GestureDetector(
                  onTap: onViewAll,
                  child: Row(
                    children: [
                      Text(
                        'عرض الكل',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: iconColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 12,
                        color: iconColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}
