import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'offer_model.dart';

class OfferRepository {
  final Dio _dio = DioClient.instance;

  Future<List<OfferModel>> fetchOffers(String clientId) async {
    final response = await _dio.get(
      '/portal/offers/$clientId',
    );

    final List list = response.data['data'];
    return list.map((e) => OfferModel.fromJson(e)).toList();
  }
}
