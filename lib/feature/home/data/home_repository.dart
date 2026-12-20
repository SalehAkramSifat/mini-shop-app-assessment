import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mini_shop_app/core/constants/api_endpoints.dart';
import 'package:mini_shop_app/core/errors/exceptions.dart';
import 'package:mini_shop_app/core/network/api_client.dart';
import 'package:mini_shop_app/feature/home/model/product_model.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(ref.watch(apiClientProvider));
});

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

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return ProductsResponseModel.fromJson(data);
    }

    throw ServerException(message: 'Unexpected product response format.');
  }
}
