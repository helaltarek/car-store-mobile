import 'package:flutter/material.dart';
import '../features/splash/presentation/screens/splash_screen.dart';
import '../features/onBoarding/presentation/screens/onboarding_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/home/presentation/screens/search_results_screen.dart';
import '../features/bottom navigation bar/presentation/screens/dashboard_screen.dart';
import '../features/product/presentation/screens/product_listing_screen.dart';
import '../features/product/presentation/screens/product_detail_screen.dart';
import '../features/product/domain/entities/product_entity.dart';
import '../features/cart/presentation/screens/cart_screen.dart';
import '../views/checkout_flow/address_screen.dart';
import '../views/checkout_flow/payment_screen.dart';
import '../views/checkout_flow/confirmation_screen.dart';
import '../views/order_success_screen.dart';
import '../views/service_marketplace_screen.dart';
import '../views/book_service_screen.dart';
import '../views/trader_dashboard_screen.dart';
import '../features/product/presentation/screens/profile_screen.dart';
import '../views/admin/dashboard_overview_screen.dart';
import '../views/admin/manage_traders_screen.dart';
import '../views/admin/manage_products_screen.dart';
import '../views/admin/manage_services_screen.dart';
import '../views/admin/analytics_screen.dart';
import '../views/admin/settings_screen.dart';
import '../features/favorites/presentation/screens/favorites_screen.dart';

// Route names
class Routes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String dashboard = '/dashboard';
  static const String productListing = '/products';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String serviceMarketplace = '/services';
  static const String serviceDetail = '/service-detail';
  static const String bookService = '/book-service';
  static const String traderDashboard = '/trader-dashboard';
  static const String profile = '/profile';
  static const String orderSuccess = '/order-success';
  static const String checkoutAddress = '/checkout/address';
  static const String checkoutPayment = '/checkout/payment';
  static const String checkoutConfirmation = '/checkout/confirmation';
  static const String adminDashboard = '/admin/dashboard';
  static const String manageTraders = '/admin/traders';
  static const String manageProducts = '/admin/products';
  static const String manageServices = '/admin/services';
  static const String analytics = '/admin/analytics';
  static const String settings = '/admin/settings';
  static const String searchResults = '/search-results';
  static const String favorites = '/favorites';
}

// Route generator
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case Routes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case Routes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case Routes.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case Routes.productListing:
        return MaterialPageRoute(builder: (_) => const ProductListingScreen());
      case Routes.productDetail:
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            product: settings.arguments as ProductEntity,
          ),
        );
      case Routes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case Routes.checkoutAddress:
        return MaterialPageRoute(builder: (_) => const AddressScreen());
      case Routes.checkoutPayment:
        return MaterialPageRoute(
          builder: (_) => PaymentScreen(
            shippingAddress: settings.arguments as Map<String, dynamic>,
          ),
        );
      case Routes.checkoutConfirmation:
        return MaterialPageRoute(
          builder: (_) => ConfirmationScreen(
            shippingAddress: (settings.arguments as Map)['shippingAddress'],
            paymentInfo: (settings.arguments as Map)['paymentInfo'],
          ),
        );
      case Routes.orderSuccess:
        return MaterialPageRoute(builder: (_) => const OrderSuccessScreen());
      case Routes.serviceMarketplace:
        return MaterialPageRoute(
            builder: (_) => const ServiceMarketplaceScreen());
      case Routes.bookService:
        return MaterialPageRoute(
          builder: (_) => BookServiceScreen(
            service: settings.arguments as dynamic,
          ),
        );
      case Routes.traderDashboard:
        return MaterialPageRoute(builder: (_) => const TraderDashboardScreen());
      case Routes.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case Routes.adminDashboard:
        return MaterialPageRoute(
            builder: (_) => const DashboardOverviewScreen());
      case Routes.manageTraders:
        return MaterialPageRoute(builder: (_) => const ManageTradersScreen());
      case Routes.manageProducts:
        return MaterialPageRoute(builder: (_) => const ManageProductsScreen());
      case Routes.manageServices:
        return MaterialPageRoute(builder: (_) => const ManageServicesScreen());
      case Routes.analytics:
        return MaterialPageRoute(builder: (_) => const AnalyticsScreen());
      case Routes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case Routes.searchResults:
        return MaterialPageRoute(
          builder: (_) => SearchResultsScreen(
            query: settings.arguments as String,
          ),
        );
      case Routes.favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
