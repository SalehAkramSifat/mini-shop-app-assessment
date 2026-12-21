import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/constants/api_endpoints.dart';
import 'package:mini_shop_app/core/errors/exceptions.dart';
import 'package:mini_shop_app/core/network/api_client.dart';
import 'package:mini_shop_app/feature/home/model/category_model.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(ref.watch(apiClientProvider));
});

/// Handles product, search, and category API requests for the Home feature.
class HomeRepository {
  final ApiClient _apiClient;

  const HomeRepository(this._apiClient);

  Future<ProductsResponseModel> fetchProducts({
    int limit = 10,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.products,
      queryParams: {'limit': limit, 'skip': skip},
      cancelToken: cancelToken,
    );

    return _parseProductsResponse(response.data);
  }

  Future<ProductsResponseModel> searchProducts({
    required String query,
    int limit = 10,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.searchProducts,
      queryParams: {'q': query, 'limit': limit, 'skip': skip},
      cancelToken: cancelToken,
    );

    return _parseProductsResponse(response.data);
  }

  Future<ProductsResponseModel> fetchProductsByCategory({
    required String slug,
    int limit = 10,
    int skip = 0,
    CancelToken? cancelToken,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.productsByCategory(slug),
      queryParams: {'limit': limit, 'skip': skip},
      cancelToken: cancelToken,
    );

    return _parseProductsResponse(response.data);
  }

  Future<ProductModel> fetchProductDetails({
    required int id,
    CancelToken? cancelToken,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.productDetails(id),
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return ProductModel.fromJson(data);
    }

    throw ServerException(message: 'Unexpected product details format.');
  }

  Future<List<CategoryModel>> fetchCategories({CancelToken? cancelToken}) async {
    final response = await _apiClient.get(
      ApiEndpoints.productCategories,
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data is List) {
      return data
          .whereType<Map<String, dynamic>>()
          .map(CategoryModel.fromJson)
          .where((category) => category.slug.isNotEmpty && category.name.isNotEmpty)
          .toList();
    }

    throw ServerException(message: 'Unexpected category response format.');
  }

  ProductsResponseModel _parseProductsResponse(dynamic data) {
    if (data is Map<String, dynamic>) {
      return ProductsResponseModel.fromJson(data);
    }

    throw ServerException(message: 'Unexpected product response format.');
  }
}
