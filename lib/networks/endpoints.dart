const String fakestoreBaseUrl = "https://fakestoreapi.com";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
  static const ACCEPT_TYPE = "application/json";
}

final class Endpoints {
  Endpoints._();

  static String login() => "/auth/login";


  static String getAllProducts() => "/products";
  static String getProductsByCategory(String category) =>
      "/products/category/$category";
  static String getAllCategories() => "/products/categories";
  static String getProductById(int id) => "/products/$id";


  static String getUserProfile(int userId) => "/users/$userId";
}
