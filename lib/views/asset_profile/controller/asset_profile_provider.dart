import 'package:customerportal/views/asset_profile/model/create_asset_profile_model.dart';
import 'package:flutter/material.dart';
import '../model/asset_profile_repository.dart';
import '../model/asset_profile_model.dart';

class AssetProfileProvider extends ChangeNotifier {
  final AssetProfileRepository _repo = AssetProfileRepository();

  bool isLoading = false;
  String? errorMessage;
  List<AssetProfileModel> profiles = [];
  bool isSubmitting = false;

  /// ✅ CACHE: profileId → count
  final Map<String, int> assetCounts = {};

  int getAssetCount(String profileId) {
    return assetCounts[profileId] ?? 0;
  }

  Future<void> fetchAssetProfiles({required String clientId}) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      profiles = await _repo.getAssetProfiles(clientId: clientId);

      /// 🔥 fetch counts AFTER profiles load
      for (final profile in profiles) {
        _fetchAssetCount(profile.id);
      }
    } catch (e) {
      errorMessage = 'Failed to load asset profiles';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _fetchAssetCount(String profileId) async {
    try {
      final count = await _repo.getAssetCountByProfile(profileId);
      assetCounts[profileId] = count;
      notifyListeners();
    } catch (_) {
      assetCounts[profileId] = 0;
    }
  }

  Future<void> refreshAssetCount(String profileId) async {
    try {
      final count = await _repo.getAssetCountByProfile(profileId);
      assetCounts[profileId] = count;
      notifyListeners();
    } catch (_) {
      // keep old count if API fails
    }
  }

  Future<bool> addAsset(CreateAssetProfileModel model) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await _repo.createAssetProfile(model);

      return true;
    } catch (e) {
      errorMessage = 'Failed to add asset';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateAsset(AssetProfileModel model) async {
    try {
      isLoading = true;
      notifyListeners();

      await _repo.updateAssetProfile(model);

      final index = profiles.indexWhere((e) => e.id == model.id);
      if (index != -1) {
        profiles[index] = model;
      }

      return true;
    } catch (e) {
      errorMessage = 'Failed to update asset profile';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    profiles.clear();
    assetCounts.clear();
    notifyListeners();
  }
}
