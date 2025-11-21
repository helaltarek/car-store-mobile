import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../admin/presentation/screens/admin_dashboard_screen.dart';
import '../../../store/presentation/screens/store_listing_screen.dart';
import '../../../store/presentation/screens/store_dashboard_screen.dart';
import '../../../company/presentation/screens/company_dashboard_screen.dart';
import '../../../trader/presentation/screens/trader_dashboard_screen.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../../../explore/presentation/screens/explore_screen.dart';
import '../../../favorites/presentation/screens/favorites_screen.dart';
import '../../../cart/presentation/screens/cart_screen.dart';
import '../../../orders/presentation/screens/orders_screen.dart';
import '../../../settings/presentation/screens/settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _pageIndex = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _initializeScreens();
  }

  void _initializeScreens() {
    _screens = [
      const HomeScreen(),
      const ExploreScreen(),
      const OrdersScreen(),
      const SettingsScreen(),
    ];
  }

  void _setPage(int pageIndex) {
    setState(() {
      _pageIndex = pageIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    // Redirect based on user role
    if (authProvider.isAdmin) {
      return const AdminDashboardScreen();
    } else if (authProvider.isTrader) {
      return const TraderDashboardScreen();
    } else if (authProvider.isStore) {
      return const StoreDashboardScreen();
    } else if (authProvider.isCompany) {
      return const CompanyDashboardScreen();
    } else {
      // Customer dashboard
      return ResponsiveLayout(
        showBottomNav: true,
        showAppBar: false,
        currentIndex: _pageIndex,
        onBottomNavTap: _setPage,
        body: _screens[_pageIndex],
      );
    }
  }
}
