import 'dart:io';

import 'package:customerportal/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

class FileUploadRepositorypost {
  final Dio _dio = DioClient.instance;

  Future<String?> uploadFile({
    required File file,
    required String clientToken,
    required String companyId,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: p.basename(file.path),
      ),
    });

    final response = await _dio.post(
      '/upload/single',
      data: formData,
      options: Options(
        headers: {
          'x-client-token': clientToken,
          'X-Company-Id': companyId,
          // ❌ DO NOT set Content-Type manually
        },
      ),
    );

    return response.data['fileName'];
  }
}
