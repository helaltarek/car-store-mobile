import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../features/auth/presentation/provider/auth_provider.dart';
import '../features/cart/presentation/widget/cart_icon.dart';
import '../utils/constants.dart';
import '../utils/strings.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/product/presentation/screens/product_listing_screen.dart';
import '../views/service_marketplace_screen.dart';
import '../features/product/presentation/screens/profile_screen.dart';
import '../views/trader_dashboard_screen.dart';
import '../views/admin/dashboard_overview_screen.dart';
import '../views/admin/settings_screen.dart';
import '../features/bottom navigation bar/presentation/screens/dashboard_screen.dart';
import 'custom_button.dart';

class TopNavigationBar extends StatelessWidget implements PreferredSizeWidget {
  const TopNavigationBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: AppColors.backgroundLight,
      elevation: 2,
      shadowColor: AppColors.primaryDark.withOpacity(0.1),
      title: Row(
        children: [
          // Logo
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryDark,
            ),
            child: const Icon(
              Icons.directions_car,
              color: AppColors.accentYellow,
              size: 28,
            ),
          ),
          const SizedBox(width: AppDimensions.spacing12),
          Text(
            AppStrings.appName(context),
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: [
        // Navigation Items
        _buildNavItem(
          context,
          title: 'Home',
          screen: const HomeScreen(),
        ),
        _buildNavItem(
          context,
          title: 'Products',
          screen: const ProductListingScreen(),
        ),
        _buildNavItem(
          context,
          title: 'Services',
          screen: const ServiceMarketplaceScreen(),
        ),

        // Cart Icon
        Container(
          margin:
              const EdgeInsets.symmetric(horizontal: AppDimensions.spacing8),
          child: const CartIcon(
            iconColor: AppColors.textPrimary,
            iconSize: 24,
          ),
        ),

        // User Menu
        if (authProvider.isLoggedIn)
          _buildUserMenu(context, authProvider)
        else
          Container(
            margin: const EdgeInsets.only(right: AppDimensions.spacing16),
            child: CustomButton(
              text: 'Login',
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const LoginScreen())),
              type: ButtonType.primary,
              size: ButtonSize.small,
            ),
          ),
      ],
    );
  }

  Widget _buildNavItem(BuildContext context,
      {required String title, required Widget screen}) {
    final theme = Theme.of(context);

    return TextButton(
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
      },
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacing16,
          vertical: AppDimensions.spacing12,
        ),
        backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
      ),
      child: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildUserMenu(BuildContext context, AuthProvider authProvider) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        switch (value) {
          case 'profile':
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
            break;
          case 'dashboard':
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const TraderDashboardScreen()));
            break;
          case 'admin':
            Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const DashboardOverviewScreen()));
            break;
          case 'settings':
            Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()));
            break;
          case 'logout':
            _logout(context, authProvider);
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person, size: 20),
              SizedBox(width: 8),
              Text('Profile'),
            ],
          ),
        ),
        if (authProvider.isLoggedIn)
          const PopupMenuItem(
            value: 'dashboard',
            child: Row(
              children: [
                Icon(Icons.dashboard, size: 20),
                SizedBox(width: 8),
                Text('Dashboard'),
              ],
            ),
          ),
        if (authProvider.isAdmin)
          const PopupMenuItem(
            value: 'admin',
            child: Row(
              children: [
                Icon(Icons.admin_panel_settings, size: 20),
                SizedBox(width: 8),
                Text('Admin Panel'),
              ],
            ),
          ),
        const PopupMenuItem(
          value: 'settings',
          child: Row(
            children: [
              Icon(Icons.settings, size: 20),
              SizedBox(width: 8),
              Text('Settings'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, size: 20),
              SizedBox(width: 8),
              Text('Logout'),
            ],
          ),
        ),
      ],
      child: Container(
        margin: const EdgeInsets.only(right: AppDimensions.spacing16),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacing12,
          vertical: AppDimensions.spacing8,
        ),
        decoration: BoxDecoration(
          color: AppColors.primaryDark.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppDimensions.radius20),
        ),
        child: Row(
          children: [
            Icon(
              Icons.account_circle,
              color: AppColors.primaryDark,
              size: 24,
            ),
            const SizedBox(width: AppDimensions.spacing8),
            Text(
              authProvider.currentUser?.fullName ?? 'User',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(width: AppDimensions.spacing4),
            Icon(
              Icons.arrow_drop_down,
              color: AppColors.primaryDark,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _logout(BuildContext context, AuthProvider authProvider) async {
    // await authProvider.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
      (route) => false,
    );
  }
}
