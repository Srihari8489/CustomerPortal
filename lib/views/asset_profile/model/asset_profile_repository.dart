import 'dart:io';

import 'package:customerportal/views/asset_profile/model/create_asset_profile_model.dart';
import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:customerportal/core/network/api_endpoints.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'asset_profile_model.dart';

class AssetProfileRepository {
  final Dio _dio = DioClient.instance;

  Future<List<AssetProfileModel>> getAssetProfiles({
    required String clientId,
  }) async {
    try {
      debugPrint('📤 REQUEST PAYLOAD: {clientId: $clientId}');

      final response = await _dio.get(
        ApiEndpoints.assetProfile,
        queryParameters: {"clientId": clientId},
      );

      debugPrint('✅ STATUS: ${response.statusCode}');
      debugPrint('📥 RESPONSE: ${response.data}');

      final List dataList = response.data['data'];

      return dataList.map((json) => AssetProfileModel.fromJson(json)).toList();
    } on DioException catch (e) {
      debugPrint('❌ DIO ERROR');
      debugPrint('STATUS: ${e.response?.statusCode}');
      debugPrint('DATA: ${e.response?.data}');
      rethrow;
    } catch (e) {
      debugPrint('❌ UNKNOWN ERROR: $e');
      rethrow;
    }
  }

  Future<int> getAssetCountByProfile(String profileId) async {
    final response = await _dio.get(
      '/portal/assetEntry', // use your exact endpoint
      queryParameters: {'clientAssetProfileId': profileId},
    );

    return response.data['totalCount'] ?? 0;
  }

  /// 🔹 CREATE ASSET PROFILE
  Future<void> createAssetProfile(CreateAssetProfileModel model) async {
    try {
      debugPrint('📤 CREATE ASSET PAYLOAD: ${model.toJson()}');

      final response = await _dio.post(
        ApiEndpoints.createAssetProfile, // /portal/assetProfile/create
        data: model.toJson(),
      );

      debugPrint('✅ ASSET CREATED');
      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('DATA: ${response.data}');
    } on DioException catch (e) {
      debugPrint('❌ CREATE ASSET ERROR');
      debugPrint('STATUS: ${e.response?.statusCode}');
      debugPrint('DATA: ${e.response?.data}');
      rethrow;
    }
  }

  /// ✏️ UPDATE ASSET PROFILE
  Future<void> updateAssetProfile(AssetProfileModel model) async {
    try {
      await _dio.put(
        '/portal/assetProfile/${model.id}', // ✅ ID in URL
        data: {
          "assetproduct": model.assetProduct,
          "description": model.description,
          "icon": model.icon,
        },
      );
    } on DioException catch (e) {
      debugPrint('❌ UPDATE ASSET ERROR');
      debugPrint('STATUS: ${e.response?.statusCode}');
      debugPrint('DATA: ${e.response?.data}');
      rethrow;
    }
  }

  Future<File> generateQrPdf() async {
    Directory? dir;

    if (Platform.isAndroid) {
      dir = Directory('/storage/emulated/0/Download');
    } else {
      dir = await getApplicationDocumentsDirectory();
    }

    final filePath =
        "${dir.path}/qr_${DateTime.now().millisecondsSinceEpoch}.pdf";

    final response = await _dio.post(
      "https://erp.infygain.com/api/portal/generate-code",
      data: {
        "code": "qrcode",
        "text": [
          {"serialNumber": "M011"},
          {"serialNumber": "0012"},
        ],
        "name": "694a606280808ae709fe36e5",
        "format": "pdf",
      },
      options: Options(
        responseType: ResponseType.bytes,
        headers: {"Content-Type": "application/json"},
      ),
    );

    final file = File(filePath);
    await file.writeAsBytes(response.data);

    return file;
  }
}
