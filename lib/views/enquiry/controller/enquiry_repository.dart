import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:customerportal/core/network/api_endpoints.dart';

class EnquiryRepository {
  final Dio _dio = DioClient.instance;

  Future<void> submitEnquiry({
    required String name,
    required String enquiryType,
    required String description,
  }) async {
    await _dio.post(
      ApiEndpoints.submitEnquiry,
      data: {
        "Name": name,
        "EnquiryType": enquiryType,
        "Description": description,
      },
    );
  }
}
