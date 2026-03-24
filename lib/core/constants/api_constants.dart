class ApiConstants {
  ApiConstants._();

  // Base URL
  static const String baseUrl = 'https://fakestoreapi.com';

  // Auth Endpoints
  static const String login = '/auth/login';

  // Product Endpoints
  static const String products = '/products';
  static String productById(int id) => '/products/$id';

  // Cart Endpoints
  static const String carts = '/carts';
  static String cartById(int id) => '/carts/$id';

  // User Endpoints
  static const String users = '/users';
  static String userById(int id) => '/users/$id';
}
