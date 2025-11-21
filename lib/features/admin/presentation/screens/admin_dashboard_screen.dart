import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../widgets/custom_button.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: AppColors.primaryDark,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // await authProvider.logout();
              if (context.mounted) {
                Navigator.of(context).pushReplacementNamed('/login');
              }
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryDark,
              AppColors.primaryCharcoal,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, ${authProvider.currentUser?.fullName ?? 'Admin'}!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.textLight,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: AppDimensions.spacing8),
              Text(
                'Role: ${authProvider.currentUser?.role?.toUpperCase() ?? 'ADMIN'}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.accentYellow,
                    ),
              ),
              const SizedBox(height: AppDimensions.spacing32),

              // Admin Features Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppDimensions.spacing16,
                  mainAxisSpacing: AppDimensions.spacing16,
                  children: [
                    _buildFeatureCard(
                      context,
                      'Users Management',
                      Icons.people,
                      () {
                        // TODO: Navigate to users management
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Users Management - Coming Soon')),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      'Products Management',
                      Icons.inventory,
                      () {
                        // TODO: Navigate to products management
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Products Management - Coming Soon')),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      'Orders Management',
                      Icons.shopping_cart,
                      () {
                        // TODO: Navigate to orders management
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Orders Management - Coming Soon')),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      'Analytics',
                      Icons.analytics,
                      () {
                        // TODO: Navigate to analytics
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Analytics - Coming Soon')),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      'Settings',
                      Icons.settings,
                      () {
                        // TODO: Navigate to settings
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Settings - Coming Soon')),
                        );
                      },
                    ),
                    _buildFeatureCard(
                      context,
                      'Reports',
                      Icons.report,
                      () {
                        // TODO: Navigate to reports
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Reports - Coming Soon')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      color: AppColors.secondarySilver.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: AppColors.accentYellow,
              ),
              const SizedBox(height: AppDimensions.spacing8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textLight,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
