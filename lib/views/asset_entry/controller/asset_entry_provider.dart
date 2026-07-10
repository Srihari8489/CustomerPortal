import 'package:flutter/material.dart';
import '../model/asset_entry_model.dart';
import '../model/asset_entry_repository.dart';

class AssetEntryProvider extends ChangeNotifier {
  final AssetEntryRepository _repo = AssetEntryRepository();

  bool isLoading = false;
  String? errorMessage;
  List<AssetEntryModel> entries = [];
  String? uploadedFileName;

  /* ---------------- FETCH ---------------- */

  Future<void> fetchEntries({
    required String profileId,
    required String clientId,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      entries = await _repo.getEntries(
        clientAssetProfileId: profileId,
        clientId: clientId,
      );
    } catch (e) {
      errorMessage = 'Failed to load asset entries';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAssets({required String clientId}) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      entries = await _repo.getEntriesforTicket(clientId: clientId);
    } catch (e) {
      errorMessage = 'Failed to load asset entries';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /* ---------------- CREATE ---------------- */

  Future<bool> addEntry({
    required String profileId,
    required String entryId,
    required String serialNumber,
    String? modelNumber,
    String? description,
    bool status = true,
    String? brandId,
    required String clientId,
    List<String>? attachments,
  }) async {
    try {
      debugPrint('🚀 addEntry START');

      isLoading = true;
      notifyListeners();

      await _repo.createEntry(
        clientAssetProfileId: profileId,
        clientAssetEntryId: entryId,
        serialNumber: serialNumber,
        modelNumber: modelNumber,
        description: description,
        status: status,
        brandId: brandId,
        clientId: clientId,
        attachments: attachments ?? [],
      );

      debugPrint('✅ addEntry SUCCESS');
      return true;
    } catch (e, s) {
      debugPrint('❌ addEntry ERROR: $e');
      debugPrintStack(stackTrace: s);
      return false;
    } finally {
      debugPrint('🔁 addEntry FINALLY');
      isLoading = false;
      notifyListeners();
    }
  }

  /* ---------------- UPDATE ---------------- */

  Future<bool> updateEntry({
    required String entryMongoId,
    required String profileId,
    required String entryId,
    required String serialNumber,
    String? modelNumber,
    String? description,
    bool status = true,
    String? brandId,
    List<String>? attachments,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      await _repo.updateEntry(
        entryMongoId: entryMongoId,
        clientAssetProfileId: profileId,
        clientAssetEntryId: entryId,
        serialNumber: serialNumber,
        modelNumber: modelNumber,
        description: description,
        status: status,
        brandId: brandId,
        attachments: attachments ?? [],
      );

      // 🔥 UPDATE LOCAL LIST SAFELY
      final index = entries.indexWhere((e) => e.id == entryMongoId);
      if (index != -1) {
        entries[index] = entries[index].copyWith(
          entryId: entryId,
          serialNumber: serialNumber,
          modelNumber: modelNumber ?? '',
          description: description ?? '',
          status: status,
          brandId: brandId,
          attachments: attachments ?? [],
        );
      }

      return true; // 🔥 THIS MAKES DIALOG OPEN
    } catch (e, s) {
      debugPrint('❌ updateEntry ERROR: $e');
      debugPrintStack(stackTrace: s);
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
