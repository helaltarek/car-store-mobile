import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../features/auth/presentation/provider/auth_provider.dart';
import '../utils/constants.dart';
import '../utils/strings.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../views/service_marketplace_screen.dart';
import '../features/cart/presentation/screens/cart_screen.dart';
import '../features/product/presentation/screens/profile_screen.dart';
import '../views/trader_dashboard_screen.dart';
import '../views/admin/settings_screen.dart';
import '../views/admin/dashboard_overview_screen.dart';
import '../features/bottom navigation bar/presentation/screens/dashboard_screen.dart';
import 'custom_button.dart';

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final theme = Theme.of(context);

    return Drawer(
      child: Container(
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
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(AppDimensions.spacing20),
                child: Column(
                  children: [
                    // Logo
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.textLight.withOpacity(0.1),
                        border: Border.all(
                          color: AppColors.accentYellow.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.directions_car,
                        color: AppColors.accentYellow,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    Text(
                      AppStrings.appName(context),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      AppStrings.tagline(context),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.textLight.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),

              // Menu Items
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.backgroundLight,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppDimensions.radius20),
                      topRight: Radius.circular(AppDimensions.radius20),
                    ),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                        vertical: AppDimensions.spacing16),
                    children: [
                      _buildMenuItem(
                        context,
                        icon: Icons.home,
                        title: AppStrings.home(context),
                        screen: const HomeScreen(),
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.build,
                        title: AppStrings.services(context),
                        screen: const ServiceMarketplaceScreen(),
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.shopping_cart,
                        title: AppStrings.cart(context),
                        screen: const CartScreen(),
                      ),
                      if (authProvider.isLoggedIn)
                        _buildMenuItem(
                          context,
                          icon: Icons.dashboard,
                          title: AppStrings.dashboard(context),
                          screen: const TraderDashboardScreen(),
                        ),
                      const Divider(height: 32),
                      _buildMenuItem(
                        context,
                        icon: Icons.person,
                        title: AppStrings.profile(context),
                        screen: const ProfileScreen(),
                      ),
                      _buildMenuItem(
                        context,
                        icon: Icons.settings,
                        title: 'Settings',
                        screen: const SettingsScreen(),
                      ),
                      if (authProvider.isAdmin)
                        _buildMenuItem(
                          context,
                          icon: Icons.admin_panel_settings,
                          title: 'Admin Panel',
                          screen: const DashboardOverviewScreen(),
                        ),
                    ],
                  ),
                ),
              ),

              // Footer
              Container(
                color: AppColors.backgroundLight,
                padding: const EdgeInsets.all(AppDimensions.spacing16),
                child: authProvider.isLoggedIn
                    ? _buildLogoutButton(context)
                    : _buildLoginButton(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget screen,
  }) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.textSecondary,
      ),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      selected: false,
      selectedTileColor: AppColors.primaryDark.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      onTap: () {
        Navigator.of(context).pop(); // Close drawer
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
      },
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return CustomButton(
      text: 'Login',
      onPressed: () {
        Navigator.of(context).pop(); // Close drawer
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const LoginScreen()));
      },
      type: ButtonType.primary,
      size: ButtonSize.medium,
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return CustomButton(
      text: 'Logout',
      onPressed: () async {
        Navigator.of(context).pop(); // Close drawer
        // await authProvider.logout();
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
          (route) => false,
        );
      },
      type: ButtonType.outline,
      size: ButtonSize.medium,
    );
  }
}
