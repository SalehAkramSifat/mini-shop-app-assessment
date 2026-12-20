class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://dummyjson.com';

  static const String products = '/products';
  static const String searchProducts = '/products/search';
  static const String productCategories = '/products/categories';
  static String productsByCategory(String slug) => '/products/category/$slug';
  static String productDetails(int id) => '/products/$id';
}
