import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../utils/constants.dart';
import '../../../../widgets/responsive_layout.dart';
import '../provider/store_provider.dart';
import '../widgets/store_card.dart';
import '../../../product/presentation/provider/product_provider.dart';
import '../../../product/presentation/widget/product_card.dart';
import '../../../auth/presentation/provider/auth_provider.dart';

class StoreDashboardScreen extends StatefulWidget {
  const StoreDashboardScreen({super.key});

  @override
  State<StoreDashboardScreen> createState() => _StoreDashboardScreenState();
}

class _StoreDashboardScreenState extends State<StoreDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StoreProvider>().loadStores(context);
      context.read<ProductProvider>().loadProducts(context);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final storeProvider = Provider.of<StoreProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.storeDashboard),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'المحلات'),
            Tab(text: 'المنتجات'),
            Tab(text: 'الإحصائيات'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildStoresTab(storeProvider),
          _buildProductsTab(productProvider),
          _buildStatisticsTab(),
        ],
      ),
    );
  }

  Widget _buildStoresTab(StoreProvider provider) {
    if (provider.isLoading && provider.stores.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.stores.isEmpty) {
      return _buildEmptyState('لا توجد محلات', Icons.store_outlined);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: provider.stores.length + (provider.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.stores.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.spacing16),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final store = provider.stores[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: StoreCard(
            store: store,
            onTap: () {
              // Navigate to store management
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('إدارة ${store.name}')),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildProductsTab(ProductProvider provider) {
    if (provider.isLoading && provider.products.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.products.isEmpty) {
      return _buildEmptyState('لا توجد منتجات', Icons.inventory_2_outlined);
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.spacing12,
        mainAxisSpacing: AppDimensions.spacing12,
        childAspectRatio: 0.58,
      ),
      itemCount: provider.products.length + (provider.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.products.length) {
          return const Center(child: CircularProgressIndicator());
        }

        final product = provider.products[index];
        return ProductCard(
          product: product,
          onTap: () {
            // Navigate to product management
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('إدارة ${product.name}')),
            );
          },
        );
      },
    );
  }

  Widget _buildStatisticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'إحصائيات المحل',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing24),

          // Statistics Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'إجمالي المبيعات',
                  '15,000 ريال',
                  Icons.attach_money,
                  AppColors.success,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: _buildStatCard(
                  'الطلبات',
                  '45',
                  Icons.shopping_cart,
                  AppColors.primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'المنتجات',
                  '120',
                  Icons.inventory,
                  AppColors.accentYellow,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: _buildStatCard(
                  'العملاء',
                  '89',
                  Icons.people,
                  AppColors.accentRed,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing32),
          Text(
            'الأداء الشهري',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
              boxShadow: [AppShadows.small],
            ),
            child: const Center(
              child: Text('رسم بياني للمبيعات'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: AppColors.secondarySilver,
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            message,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}
