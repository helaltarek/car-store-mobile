import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../utils/constants.dart';
import '../../features/product/presentation/provider/product_provider.dart';
import '../../controllers/service_provider.dart';
import '../../widgets/custom_button.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  String _timeRange = '7d'; // 7d, 30d, 90d, 1y

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final serviceProvider = Provider.of<ServiceProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Analytics',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Range Selector
            Row(
              children: [
                Text(
                  'Time Range:',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildTimeRangeButton('7d', '7 Days'),
                        const SizedBox(width: AppDimensions.spacing8),
                        _buildTimeRangeButton('30d', '30 Days'),
                        const SizedBox(width: AppDimensions.spacing8),
                        _buildTimeRangeButton('90d', '90 Days'),
                        const SizedBox(width: AppDimensions.spacing8),
                        _buildTimeRangeButton('1y', '1 Year'),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Key Metrics
            Text(
              'Key Metrics',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: 'Total Revenue',
                    value: '\$45,231',
                    change: '+12.5%',
                    changeColor: Colors.green,
                    icon: Icons.attach_money,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(
                  child: _buildMetricCard(
                    title: 'Total Orders',
                    value: '1,234',
                    change: '+8.2%',
                    changeColor: Colors.green,
                    icon: Icons.shopping_cart,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    title: 'Active Users',
                    value: '2,847',
                    change: '+15.3%',
                    changeColor: Colors.green,
                    icon: Icons.people,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing16),
                Expanded(
                  child: _buildMetricCard(
                    title: 'Conversion Rate',
                    value: '3.2%',
                    change: '-0.5%',
                    changeColor: Colors.red,
                    icon: Icons.trending_up,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Revenue Chart
            Text(
              'Revenue Trends',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Container(
              height: 300,
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
                boxShadow: [AppShadows.small],
              ),
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun'
                          ];
                          if (value.toInt() >= 0 &&
                              value.toInt() < days.length) {
                            return Text(
                              days[value.toInt()],
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                              ),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 1200),
                        FlSpot(1, 1800),
                        FlSpot(2, 1500),
                        FlSpot(3, 2200),
                        FlSpot(4, 2800),
                        FlSpot(5, 2400),
                        FlSpot(6, 3200),
                      ],
                      isCurved: true,
                      color: AppColors.primaryDark,
                      barWidth: 3,
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.primaryDark.withOpacity(0.1),
                      ),
                      dotData: FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Category Performance
            Text(
              'Category Performance',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
                boxShadow: [AppShadows.small],
              ),
              child: Column(
                children: [
                  _buildCategoryItem('Engine Parts', 35, '\$12,450'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildCategoryItem('Brakes', 25, '\$8,920'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildCategoryItem('Suspension', 20, '\$7,150'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildCategoryItem('Electronics', 12, '\$4,320'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildCategoryItem('Body Parts', 8, '\$2,890'),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Top Products
            Text(
              'Top Performing Products',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
                boxShadow: [AppShadows.small],
              ),
              child: Column(
                children: [
                  _buildTopProductItem('Brake Pads Set', '156 sold', '\$89.99'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildTopProductItem(
                      'Engine Oil Filter', '142 sold', '\$24.50'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildTopProductItem(
                      'Spark Plugs (Set of 4)', '128 sold', '\$18.75'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildTopProductItem('Air Filter', '115 sold', '\$32.00'),
                  const SizedBox(height: AppDimensions.spacing12),
                  _buildTopProductItem('Battery 12V', '98 sold', '\$89.99'),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Export Data
            CustomButton(
              text: 'Export Analytics Report',
              onPressed: _exportAnalytics,
              type: ButtonType.primary,
              size: ButtonSize.medium,
              icon: Icons.download,
            ),

            const SizedBox(height: AppDimensions.spacing20),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeRangeButton(String value, String label) {
    final isSelected = _timeRange == value;
    return CustomButton(
      text: label,
      onPressed: () => setState(() => _timeRange = value),
      type: isSelected ? ButtonType.primary : ButtonType.secondary,
      size: ButtonSize.small,
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String change,
    required Color changeColor,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacing20),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: AppColors.primaryDark, size: 24),
              Text(
                change,
                style: TextStyle(
                  color: changeColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String category, int percentage, String revenue) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            category,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
        Expanded(
          flex: 2,
          child: LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: AppColors.secondarySilver.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryDark),
          ),
        ),
        const SizedBox(width: AppDimensions.spacing12),
        Expanded(
          flex: 1,
          child: Text(
            '$percentage%',
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryDark,
                ),
          ),
        ),
        const SizedBox(width: AppDimensions.spacing12),
        Expanded(
          flex: 2,
          child: Text(
            revenue,
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopProductItem(String name, String sales, String price) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Text(
            name,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            sales,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            price,
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryDark,
                ),
          ),
        ),
      ],
    );
  }

  void _exportAnalytics() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Analytics report exported successfully!')),
    );
  }
}
