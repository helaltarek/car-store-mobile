import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../features/product/presentation/provider/product_provider.dart';
import '../controllers/service_provider.dart';
import '../features/auth/presentation/provider/auth_provider.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';

class TraderDashboardScreen extends StatefulWidget {
  const TraderDashboardScreen({super.key});

  @override
  State<TraderDashboardScreen> createState() => _TraderDashboardScreenState();
}

class _TraderDashboardScreenState extends State<TraderDashboardScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final productProvider = Provider.of<ProductProvider>(context);
    final serviceProvider = Provider.of<ServiceProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              // Navigate to settings
            },
            icon: Icon(
              Icons.settings,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab Bar
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing20),
            child: Row(
              children: [
                _buildTabButton('Overview', 0),
                const SizedBox(width: AppDimensions.spacing12),
                _buildTabButton('Products', 1),
                const SizedBox(width: AppDimensions.spacing12),
                _buildTabButton('Services', 2),
                const SizedBox(width: AppDimensions.spacing12),
                _buildTabButton('Analytics', 3),
              ],
            ),
          ),

          const SizedBox(height: AppDimensions.spacing20),

          // Tab Content
          Expanded(
            child: IndexedStack(
              index: _selectedTabIndex,
              children: [
                _buildOverviewTab(),
                _buildProductsTab(productProvider),
                _buildServicesTab(serviceProvider),
                _buildAnalyticsTab(),
              ],
            ),
          ),
        ],
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddOptionsDialog(context);
        },
        backgroundColor: AppColors.primaryDark,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildTabButton(String title, int index) {
    final isSelected = _selectedTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTabIndex = index;
          });
        },
        child: Container(
          padding:
              const EdgeInsets.symmetric(vertical: AppDimensions.spacing12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryDark : Colors.transparent,
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
            border: Border.all(
              color: isSelected
                  ? AppColors.primaryDark
                  : AppColors.secondarySilver,
              width: 1,
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected ? Colors.white : AppColors.primaryDark,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Cards
          Row(
            children: [
              _buildStatCard('Total Sales', '\$12,450', Icons.attach_money,
                  AppColors.success),
              const SizedBox(width: AppDimensions.spacing12),
              _buildStatCard(
                  'Orders', '156', Icons.shopping_cart, AppColors.accentYellow),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Row(
            children: [
              _buildStatCard(
                  'Products', '24', Icons.inventory, AppColors.primaryDark),
              const SizedBox(width: AppDimensions.spacing12),
              _buildStatCard('Services', '8', Icons.build, AppColors.accentRed),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing32),

          // Recent Orders
          Text(
            'Recent Orders',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing16),

          _buildRecentOrdersList(),

          const SizedBox(height: AppDimensions.spacing32),

          // Quick Actions
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing16),

          Row(
            children: [
              Expanded(
                child: _buildQuickActionButton(
                  'Add Product',
                  Icons.add_box,
                  () => Navigator.of(context).pushNamed('/add-product'),
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: _buildQuickActionButton(
                  'Add Service',
                  Icons.add_circle,
                  () => Navigator.of(context).pushNamed('/add-service'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductsTab(ProductProvider provider) {
    return Column(
      children: [
        // Products List Header
        Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Products (${provider.products.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.filter_list, color: AppColors.primaryDark),
                label: Text(
                  'Filter',
                  style: TextStyle(color: AppColors.primaryDark),
                ),
              ),
            ],
          ),
        ),

        // Products List
        Expanded(
          child: ListView.builder(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing20),
            itemCount: provider.products.length,
            itemBuilder: (context, index) {
              final product = provider.products[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                child: ListTile(
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      image: DecorationImage(
                        image: NetworkImage(product.imageUrl ?? ''),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(product.name),
                  subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit, color: AppColors.primaryDark),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.delete, color: AppColors.error),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildServicesTab(ServiceProvider provider) {
    return Column(
      children: [
        // Services List Header
        Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Services (${provider.services.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.filter_list, color: AppColors.primaryDark),
                label: Text(
                  'Filter',
                  style: TextStyle(color: AppColors.primaryDark),
                ),
              ),
            ],
          ),
        ),

        // Services List
        Expanded(
          child: ListView.builder(
            padding:
                const EdgeInsets.symmetric(horizontal: AppDimensions.spacing20),
            itemCount: provider.services.length,
            itemBuilder: (context, index) {
              final service = provider.services[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
                child: ListTile(
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      image: DecorationImage(
                        image: NetworkImage(service.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(service.name),
                  subtitle: Text('\$${service.price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.edit, color: AppColors.primaryDark),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.delete, color: AppColors.error),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sales Chart
          Text(
            'Sales Overview',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing16),

          Container(
            height: 200,
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            decoration: BoxDecoration(
              color: AppColors.backgroundLight,
              borderRadius: BorderRadius.circular(AppDimensions.radius12),
              boxShadow: [AppShadows.small],
            ),
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      const FlSpot(0, 3),
                      const FlSpot(1, 1),
                      const FlSpot(2, 4),
                      const FlSpot(3, 3),
                      const FlSpot(4, 5),
                      const FlSpot(5, 3),
                      const FlSpot(6, 4),
                    ],
                    isCurved: true,
                    color: AppColors.primaryDark,
                    barWidth: 3,
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primaryDark.withOpacity(0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppDimensions.spacing32),

          // Performance Metrics
          Text(
            'Performance Metrics',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing16),

          Row(
            children: [
              Expanded(
                child: _buildMetricCard(
                    'Conversion Rate', '24.5%', Icons.trending_up),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: _buildMetricCard(
                    'Avg. Order Value', '\$79.50', Icons.attach_money),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Row(
            children: [
              Expanded(
                child: _buildMetricCard('Customer Rating', '4.8', Icons.star),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child:
                    _buildMetricCard('Repeat Customers', '68%', Icons.refresh),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrdersList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          padding: const EdgeInsets.all(AppDimensions.spacing16),
          decoration: BoxDecoration(
            color: AppColors.backgroundLight,
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
            boxShadow: [AppShadows.small],
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.secondarySilver.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                child: Icon(
                  Icons.shopping_bag,
                  color: AppColors.primaryDark,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #${1000 + index}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      '\$${(50 + index * 20).toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              Text(
                '2h ago',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickActionButton(
      String title, IconData icon, VoidCallback onPressed) {
    return CustomButton(
      text: title,
      onPressed: onPressed,
      type: ButtonType.secondary,
      size: ButtonSize.medium,
      icon: icon,
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primaryDark, size: 24),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }

  void _showAddOptionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Add New Item',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.inventory, color: AppColors.primaryDark),
              title: const Text('Add Product'),
              onTap: () {
                Navigator.of(context).pop();
                // Navigate to add product screen
              },
            ),
            ListTile(
              leading: Icon(Icons.build, color: AppColors.primaryDark),
              title: const Text('Add Service'),
              onTap: () {
                Navigator.of(context).pop();
                // Navigate to add service screen
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
