import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'core/errors/exceptions.dart';
import 'core/theme/light_theme.dart';
import 'core/theme/dark_theme.dart';
import 'utils/themes/theme_controller.dart';
import 'utils/locale_controller.dart';
import 'features/bottom navigation bar/presentation/screens/dashboard_screen.dart';
import 'features/auth/presentation/screens/login_screen.dart';

import 'features/home/presentation/provider/home_controller.dart';
import 'features/banner/presentation/provider/banner_provider.dart';
import 'features/auth/presentation/provider/auth_controller.dart';
import 'controllers/navigation_controller.dart';
import 'features/cart/presentation/provider/cart_provider.dart';
import 'features/favorites/presentation/provider/favorites_provider.dart';
import 'features/product/presentation/provider/product_provider.dart';
import 'features/review/presentation/provider/review_provider.dart';
import 'features/order/presentation/provider/order_provider.dart';
import 'features/payment/presentation/provider/payment_provider.dart';
import 'features/store/presentation/provider/store_provider.dart';
import 'features/company/presentation/provider/company_provider.dart';
import 'features/vehicle/presentation/provider/vehicle_provider.dart';
import 'controllers/service_provider.dart';
import 'features/category/presentation/provider/category_provider.dart';
import 'features/bottom navigation bar/presentation/screens/dashboard_screen.dart';
import 'l10n/app_localizations.dart';
import 'injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => sl<AuthProvider>()),
        ChangeNotifierProvider(create: (_) => sl<CartProvider>()),
        ChangeNotifierProvider(create: (_) => sl<FavoritesProvider>()),
        ChangeNotifierProvider(create: (_) => sl<ProductProvider>()),
        ChangeNotifierProvider(create: (_) => sl<ReviewProvider>()),
        ChangeNotifierProvider(create: (_) => sl<OrderProvider>()),
        ChangeNotifierProvider(create: (_) => sl<PaymentProvider>()),
        ChangeNotifierProvider(create: (_) => sl<StoreProvider>()),
        ChangeNotifierProvider(create: (_) => sl<CompanyProvider>()),
        ChangeNotifierProvider(create: (_) => sl<VehicleProvider>()),
        ChangeNotifierProvider(create: (_) => sl<ThemeController>()),
        ChangeNotifierProvider(create: (_) => sl<LocaleController>()),
        ChangeNotifierProvider(create: (_) => sl<ServiceProvider>()),
        ChangeNotifierProvider(create: (_) => sl<CategoryProvider>()),
        ChangeNotifierProvider(create: (_) => sl<HomeController>()),
        ChangeNotifierProvider(create: (_) => sl<BannerProvider>()),
        ChangeNotifierProvider(create: (_) => sl<AuthController>()),
        ChangeNotifierProvider(create: (_) => sl<NavigationController>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Initialize auth state when app starts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).initializeAuth();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeController, LocaleController>(
      builder: (context, theme, locale, child) => MaterialApp(
        title: 'برق بنزين',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: DarkAppTheme.darkTheme,
        themeMode: theme.themeMode,
        locale: locale.locale,
        home: const AuthWrapper(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        // Show loading while initializing
        if (authProvider.state == AuthState.initial) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // If authenticated, show dashboard
        if (authProvider.isLoggedIn) {
          return const DashboardScreen();
        }

        // If not authenticated, show login
        return const LoginScreen();
      },
    );
  }
}
