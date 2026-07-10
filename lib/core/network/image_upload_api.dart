import 'dart:io';

import 'package:customerportal/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

class FileUploadRepository {
  final Dio _dio = DioClient.instance;

  Future<String?> uploadFile(File file) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        file.path,
        filename: p.basename(file.path),
      ),
    });

    final response = await _dio.post(
      '/upload/single',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );

    // backend response example:
    // { "message": "...", "fileName": "Screenshot-123.png" }
    return response.data['fileName'];
  }
}
