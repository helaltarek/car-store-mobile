import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../utils/constants.dart';
import '../provider/company_provider.dart';
import '../widgets/company_card.dart';
import '../../../product/presentation/provider/product_provider.dart';
import '../../../product/presentation/widget/product_card.dart';
import '../../../auth/presentation/provider/auth_provider.dart';

class CompanyDashboardScreen extends StatefulWidget {
  const CompanyDashboardScreen({super.key});

  @override
  State<CompanyDashboardScreen> createState() => _CompanyDashboardScreenState();
}

class _CompanyDashboardScreenState extends State<CompanyDashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CompanyProvider>().loadCompanies();
      context.read<ProductProvider>().loadProducts();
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
    final companyProvider = Provider.of<CompanyProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.companyDashboard),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'الشركات'),
            Tab(text: 'المنتجات'),
            Tab(text: 'الإحصائيات'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCompaniesTab(companyProvider),
          _buildProductsTab(productProvider),
          _buildStatisticsTab(),
        ],
      ),
    );
  }

  Widget _buildCompaniesTab(CompanyProvider provider) {
    if (provider.isLoading && provider.companies.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.companies.isEmpty) {
      return _buildEmptyState('لا توجد شركات', Icons.business_outlined);
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: provider.companies.length + (provider.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == provider.companies.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.spacing16),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final company = provider.companies[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: CompanyCard(
            company: company,
            onTap: () {
              // Navigate to company management
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('إدارة ${company.name}')),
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
            'إحصائيات الشركة',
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
                  '25,000 ريال',
                  Icons.attach_money,
                  AppColors.success,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: _buildStatCard(
                  'الطلبات',
                  '67',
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
                  '180',
                  Icons.inventory,
                  AppColors.accentYellow,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: _buildStatCard(
                  'العملاء',
                  '120',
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
                  color: AppColors.secondarySilver,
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
                  color: AppColors.secondarySilver,
                ),
          ),
        ],
      ),
    );
  }
}
