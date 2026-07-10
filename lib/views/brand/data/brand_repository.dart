import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'brand_model.dart';

class BrandRepository {
  final Dio _dio = DioClient.instance;

  Future<List<BrandModel>> fetchBrands({
    int start = 0,
    int end = 10,
  }) async {
    final response = await _dio.get(
      '/portal/brand',
      queryParameters: {
        'start': start,
        'end': end,
        'filters': '{}',
        'projection': 'customId,name,createdAt,updatedAt',
      },
    );

    final List list = response.data['data'];
    return list.map((e) => BrandModel.fromJson(e)).toList();
  }
}
