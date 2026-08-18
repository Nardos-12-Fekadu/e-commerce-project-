class ApiEndpoints {
  static const String baseUrl = 'https://fakestoreapi.com';

  static const String products = '$baseUrl/products';

  static const String users = '$baseUrl/users';

  static const String login = '$baseUrl/auth/login';

  static String productsByCategory(String category) {
    return '$baseUrl/products/category/$category';
  }
}