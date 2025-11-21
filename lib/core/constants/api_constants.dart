class ApiConstants {
  static const String baseUrl = 'http://0.0.0.0:8001/api';

  // Auth endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String logoutEndpoint = '/auth/logout';
  static const String profileEndpoint = '/auth/profile';
  static const String updateProfileEndpoint = '/auth/profile';
  static const String checkAuthEndpoint = '/auth/check';

  // Main entity endpoints
  static const String productsEndpoint = '/products';
  static const String servicesEndpoint = '/services';
  static const String vehiclesEndpoint = '/vehicles';
  static const String bookingsEndpoint = '/bookings';
  static const String mediaEndpoint = '/media';
  static const String categoriesEndpoint = '/categories';
  static const String storesEndpoint = '/stores';
  static const String companiesEndpoint = '/companies';
  static const String tradersEndpoint = '/traders';
  static const String cartEndpoint = '/cart';
  static const String ordersEndpoint = '/orders';
  static const String paymentsEndpoint = '/payments';
  static const String bannersEndpoint = '/banners';
  static const String offersEndpoint = '/offers';
  static const String campaignsEndpoint = '/campaigns';
  static const String reviewsEndpoint = '/reviews';
  static const String favoritesEndpoint = '/favorites';

  // Search endpoint
  static const String searchEndpoint = '/search';

  // Special endpoints
  static const String activeBannersEndpoint = '/banners/active';
  static const String activeOffersEndpoint = '/offers/active';
  static const String activeCampaignsEndpoint = '/campaigns/active';
  static const String uploadMediaEndpoint = '/media/upload';

  static const Duration timeout = Duration(seconds: 30);
}
