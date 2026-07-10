import 'dart:io';
import 'package:dio/dio.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:flutter/material.dart';
import 'asset_entry_model.dart';

class AssetEntryRepository {
  final Dio _dio = DioClient.instance;

  /* ---------------- FETCH ---------------- */

  Future<List<AssetEntryModel>> getEntries({
    required String clientAssetProfileId,
    required String clientId,
  }) async {
    debugPrint('📥 GET ASSET ENTRIES REQUEST');
    debugPrint(
      {
        'clientAssetProfileId': clientAssetProfileId,
        'clientId': clientId,
      }.toString(),
    );

    try {
      final response = await _dio.get(
        '/portal/assetEntry',
        queryParameters: {
          'clientAssetProfileId': clientAssetProfileId,
          'clientId': clientId,
        },
      );

      /// ✅ PRINT RESPONSE
      debugPrint('✅ GET ASSET ENTRIES RESPONSE');
      debugPrint('STATUS CODE: ${response.statusCode}');
      debugPrint('RESPONSE DATA: ${response.data}');

      if (response.data is Map && response.data['message'] != null) {
        debugPrint('🟢 BACKEND MESSAGE: ${response.data['message']}');
      }

      final List list = response.data['data'] ?? [];

      /// 🔍 PRINT EACH ENTRY (OPTIONAL BUT USEFUL)
      for (final item in list) {
        debugPrint('📦 ENTRY ITEM: ${item.toString()}');
      }

      return list.map((e) => AssetEntryModel.fromJson(e)).toList();
    } on DioException catch (e) {
      /// ❌ ERROR LOG
      debugPrint('❌ GET ASSET ENTRIES ERROR');

      if (e.response != null) {
        debugPrint('STATUS CODE: ${e.response?.statusCode}');
        debugPrint('ERROR DATA: ${e.response?.data}');

        if (e.response?.data is Map && e.response?.data['message'] != null) {
          debugPrint(
            '🔴 BACKEND ERROR MESSAGE: ${e.response?.data['message']}',
          );
        }
      } else {
        debugPrint('ERROR: ${e.message}');
      }

      rethrow;
    }
  }

  Future<List<AssetEntryModel>> getEntriesforTicket({
    required String clientId,
  }) async {
    final response = await _dio.get(
      '/portal/assetEntry',
      queryParameters: {'clientId': clientId},
    );

    final List list = response.data['data'] ?? [];
    return list.map((e) => AssetEntryModel.fromJson(e)).toList();
  }

  /* ---------------- CREATE ---------------- */
  Future<void> createEntry({
    required String clientAssetProfileId,
    required String clientAssetEntryId,
    required String serialNumber,

    String? modelNumber,
    String? description,
    bool status = true,
    String? brandId,
    required String clientId,
    List<String> attachments = const [],
  }) async {
    debugPrint('📤 CREATE ENTRY PAYLOAD');
    // debugPrint(payload.toString());
    debugPrint(
      {
        "clientAssetProfileId": clientAssetProfileId,
        "clientAssetEntryId": clientAssetEntryId,
        "serialNumber": serialNumber,
        "modelNumber": modelNumber,
        "description": description,
        "status": status,
        "brandId": brandId,
        "clientId": clientId.toString(),
        if (attachments.isNotEmpty) "attachments": attachments,
      }.toString(),
    );

    await _dio.post(
      '/portal/assetEntry',
      data: {
        "clientAssetProfileId": clientAssetProfileId,
        "clientAssetEntryId": clientAssetEntryId,
        "serialNumber": serialNumber,
        "modelNumber": modelNumber,
        "description": description,
        "status": status,
        "brand": brandId,
        "clientId": clientId.toString(), // 🔥 FIX
        if (attachments.isNotEmpty) "attachment": attachments,
      },
      options: Options(contentType: Headers.jsonContentType),
    );
  }

  /* ---------------- UPDATE ---------------- */

  Future<void> updateEntry({
    required String entryMongoId,
    required String clientAssetProfileId,
    required String clientAssetEntryId,
    required String serialNumber,
    String? modelNumber,
    String? description,
    bool status = true,
    String? brandId,
    List<String> attachments = const [],
  }) async {
    await _dio.put(
      '/portal/assetEntry/$entryMongoId',
      data: {
        "clientAssetProfileId": clientAssetProfileId,
        "clientAssetEntryId": clientAssetEntryId,
        "serialNumber": serialNumber,
        "modelNumber": modelNumber,
        "description": description,
        "status": status,
        "brand": brandId,
        "attachment": attachments,
      },
      options: Options(contentType: Headers.jsonContentType),
    );
  }

  Future<File> downloadQrPdfEntry({
    required String entryId,
    required String serialNumber,
  }) async {
    final dir = Directory('/storage/emulated/0/Download');
    final filePath =
        '${dir.path}/qr_codes_${DateTime.now().millisecondsSinceEpoch}.pdf';

    final response = await _dio.post(
      '/portal/generate-code',
      data: {
        "code": "qrcode",
        "text": [
          {"serialNumber": serialNumber},
        ],
        "name": entryId,
        "format": "pdf",
      },
      options: Options(responseType: ResponseType.bytes),
    );

    if (response.statusCode != 200 || response.data == null) {
      throw Exception('Failed to generate QR PDF');
    }

    final file = File(filePath);
    await file.writeAsBytes(response.data as List<int>, flush: true);

    return file;
  }
}
