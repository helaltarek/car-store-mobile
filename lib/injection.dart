import 'package:car_store_flutter/features/category/presentation/provider/category_provider.dart';
import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'core/network/api_client.dart';
import 'core/network/network_info.dart';
import 'features/auth/data/datasources/auth_local_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'features/auth/presentation/provider/auth_controller.dart';
import 'features/cart/presentation/provider/cart_provider.dart';
import 'features/product/presentation/provider/product_provider.dart';
import 'features/product/domain/usecases/get_products_usecase.dart';
import 'features/product/domain/usecases/get_related_products_usecase.dart';
import 'features/store/domain/usecases/get_stores_usecase.dart';
import 'features/store/domain/repositories/store_repository.dart';
import 'features/store/data/repositories/store_repository_impl.dart';
import 'features/store/data/datasources/store_remote_data_source.dart';
import 'features/store/presentation/provider/store_provider.dart';
import 'features/company/domain/usecases/get_companies_usecase.dart';
import 'features/company/domain/repositories/company_repository.dart';
import 'features/company/data/repositories/company_repository_impl.dart';
import 'features/company/data/datasources/company_remote_data_source.dart';
import 'features/company/presentation/provider/company_provider.dart';
import 'features/product/domain/repositories/product_repository.dart';
import 'features/product/data/repositories/product_repository_impl.dart';
import 'features/product/data/datasources/product_remote_data_source.dart';
import 'features/home/presentation/provider/home_controller.dart';
import 'features/home/domain/repositories/search_repository.dart';
import 'features/home/domain/usecases/search_usecase.dart';
import 'features/home/data/datasources/search_remote_data_source.dart';
import 'features/home/data/repositories/search_repository_impl.dart';
import 'features/home/presentation/provider/search_provider.dart';
import 'features/banner/presentation/provider/banner_provider.dart';
import 'features/banner/domain/repositories/banner_repository.dart';
import 'features/banner/data/repositories/banner_repository_impl.dart';
import 'features/banner/data/datasources/banner_remote_data_source.dart';
import 'features/banner/domain/usecases/get_banners_usecase.dart';
import 'features/category/domain/repositories/category_repository.dart';
import 'features/category/data/repositories/category_repository_impl.dart';
import 'features/category/data/datasources/category_remote_data_source.dart';
import 'features/category/domain/usecases/get_categories_usecase.dart';
import 'utils/themes/theme_controller.dart';
import 'utils/locale_controller.dart';
import 'controllers/service_provider.dart';
import 'controllers/navigation_controller.dart';
import 'services/firebase/firebase_auth_service.dart';
import 'services/firebase/firebase_messaging_service.dart';
import 'services/notifications/local_notification_service.dart';
import 'services/payments/stripe_payment_service.dart';
import 'features/cart/domain/usecases/get_cart_items_usecase.dart';
import 'features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'features/cart/domain/repositories/cart_repository.dart';
import 'features/cart/data/repositories/cart_repository_impl.dart';
import 'features/cart/data/datasources/cart_remote_data_source.dart';
import 'features/favorites/domain/usecases/get_favorites_usecase.dart';
import 'features/favorites/domain/repositories/favorites_repository.dart';
import 'features/favorites/data/repositories/favorites_repository_impl.dart';
import 'features/favorites/presentation/provider/favorites_provider.dart';
import 'features/review/data/datasources/review_remote_data_source.dart';
import 'features/review/data/repositories/review_repository_impl.dart';
import 'features/review/domain/repositories/review_repository.dart';
import 'features/review/domain/usecases/get_product_reviews_usecase.dart';
import 'features/review/domain/usecases/create_review_usecase.dart';
import 'features/review/presentation/provider/review_provider.dart';
import 'features/order/data/datasources/order_remote_data_source.dart';
import 'features/order/data/repositories/order_repository_impl.dart';
import 'features/order/domain/repositories/order_repository.dart';
import 'features/order/domain/usecases/get_user_orders_usecase.dart';
import 'features/order/presentation/provider/order_provider.dart';
import 'features/service/data/datasources/service_remote_data_source.dart';
import 'features/service/data/repositories/service_repository_impl.dart';
import 'features/service/domain/repositories/service_repository.dart';
import 'features/service/domain/usecases/get_services_usecase.dart';
import 'features/vehicle/data/datasources/vehicle_remote_data_source.dart';
import 'features/vehicle/data/repositories/vehicle_repository_impl.dart';
import 'features/vehicle/domain/repositories/vehicle_repository.dart';
import 'features/vehicle/domain/usecases/get_vehicles_usecase.dart';
import 'features/vehicle/presentation/provider/vehicle_provider.dart';
import 'features/payment/data/datasources/payment_remote_data_source.dart';
import 'features/payment/data/repositories/payment_repository_impl.dart';
import 'features/payment/domain/repositories/payment_repository.dart';
import 'features/payment/domain/usecases/create_payment_intent_usecase.dart';
import 'features/payment/presentation/provider/payment_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient(
        client: sl(),
        getToken: () async {
          final authLocalDataSource = sl<AuthLocalDataSource>();
          return await authLocalDataSource.getCachedToken();
        },
      ));
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => http.Client());

  // Services
  sl.registerLazySingleton(() => FirebaseAuthService());
  sl.registerLazySingleton(() => FirebaseMessagingService());
  sl.registerLazySingleton(() => LocalNotificationService());
  sl.registerLazySingleton(() => StripePaymentService(
        publishableKey:
            'your_stripe_publishable_key', // TODO: Add to environment variables
        secretKey:
            'your_stripe_secret_key', // TODO: Add to environment variables
      ));

  // Auth Feature
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));

  // Product Feature
  // Data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetRelatedProductsUseCase(sl()));

  // Store Feature
  // Data sources
  sl.registerLazySingleton<StoreRemoteDataSource>(
    () => StoreRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<StoreRepository>(
    () => StoreRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetStoresUseCase(sl()));

  // Company Feature
  // Data sources
  sl.registerLazySingleton<CompanyRemoteDataSource>(
    () => CompanyRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<CompanyRepository>(
    () => CompanyRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCompaniesUseCase(sl()));

  // Search Feature
  // Data sources
  sl.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(sl<ApiClient>()),
  );

  // Repository
  sl.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => SearchUseCase(sl()));

  // Banner Feature
  // Data sources
  sl.registerLazySingleton<BannerRemoteDataSource>(
    () => BannerRemoteDataSourceImpl(client: sl()),
  );

  // Repository
  sl.registerLazySingleton<BannerRepository>(
    () => BannerRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetBannersUseCase(sl()));

  // Category Feature
  // Data sources
  sl.registerLazySingleton<CategoryRemoteDataSource>(
    () => CategoryRemoteDataSourceImpl(client: sl()),
  );

  // Repository
  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl()));

  // Cart Feature
  // Data sources
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCartItemsUseCase(sl()));
  sl.registerLazySingleton(() => AddToCartUseCase(sl()));

  // Favorites Feature
  // Repository
  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(
      apiClient: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl()));

  // Reviews Feature
  // Data sources
  sl.registerLazySingleton<ReviewRemoteDataSource>(
    () => ReviewRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<ReviewRepository>(
    () => ReviewRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetProductReviewsUseCase(sl()));
  sl.registerLazySingleton(() => CreateReviewUseCase(sl()));

  // Service Feature
  // Data sources
  sl.registerLazySingleton<ServiceRemoteDataSource>(
    () => ServiceRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<ServiceRepository>(
    () => ServiceRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetServicesUseCase(sl()));

  // Vehicle Feature
  // Data sources
  sl.registerLazySingleton<VehicleRemoteDataSource>(
    () => VehicleRemoteDataSourceImpl(client: sl()),
  );

  // Repository
  sl.registerLazySingleton<VehicleRepository>(
    () => VehicleRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetVehiclesUseCase(sl()));

  // Payments Feature
  // Data sources
  sl.registerLazySingleton<PaymentRemoteDataSource>(
    () => PaymentRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => CreatePaymentIntentUseCase(sl()));

  // Orders Feature
  // Data sources
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetUserOrdersUseCase(sl()));

  // Providers
  sl.registerFactory(() => AuthProvider(
        loginUseCase: sl(),
        registerUseCase: sl(),
      ));
  sl.registerFactory(() => CartProvider(
        getCartItemsUseCase: sl(),
        cartRepository: sl(),
      ));
  sl.registerFactory(() => FavoritesProvider(
        getFavoritesUseCase: sl(),
        favoritesRepository: sl(),
      ));
  sl.registerFactory(() => ProductProvider(
        getProductsUseCase: sl(),
        getRelatedProductsUseCase: sl(),
      ));
  sl.registerFactory(() => StoreProvider(
        getStoresUseCase: sl(),
      ));
  sl.registerFactory(() => CompanyProvider(
        getCompaniesUseCase: sl(),
      ));
  sl.registerFactory(() => VehicleProvider(
        getVehiclesUseCase: sl(),
      ));
  sl.registerFactory(() => ThemeController());
  sl.registerFactory(() => LocaleController());
  sl.registerFactory(() => ServiceProvider());
  sl.registerFactory(() => CategoryProvider(getCategoriesUseCase: sl()));
  sl.registerFactory(() => HomeController());
  sl.registerFactory(() => BannerProvider(getBannersUseCase: sl()));
  sl.registerFactory(() => SearchProvider(sl<SearchUseCase>()));
  sl.registerFactory(() => ReviewProvider(
        getProductReviewsUseCase: sl(),
        createReviewUseCase: sl(),
        reviewRepository: sl(),
      ));
  sl.registerFactory(() => OrderProvider(
        getUserOrdersUseCase: sl(),
        orderRepository: sl(),
      ));
  sl.registerFactory(() => PaymentProvider(
        createPaymentIntentUseCase: sl(),
        paymentRepository: sl(),
        stripeService: sl(),
        cartProvider: sl(),
        orderProvider: sl(),
      ));
  sl.registerFactory(() => AuthController());
  sl.registerFactory(() => NavigationController());
}
