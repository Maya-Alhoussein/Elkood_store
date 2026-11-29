/// All endpoints of https://fakestoreapi.com used by the app.
abstract class ApiEndpoints {
  static const String baseUrl = 'https://fakestoreapi.com';

  static const String login = '/auth/login';
  static const String users = '/users';
  static String user(int id) => '/users/$id';

  static const String products = '/products';
  static String product(int id) => '/products/$id';
  static const String categories = '/products/categories';
  static String productsByCategory(String category) =>
      '/products/category/${Uri.encodeComponent(category)}';

  static const String carts = '/carts';
  static String userCarts(int userId) => '/carts/user/$userId';
}
