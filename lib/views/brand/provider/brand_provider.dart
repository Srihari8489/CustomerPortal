import 'package:flutter/material.dart';
import '../data/brand_model.dart';
import '../data/brand_repository.dart';

class BrandProvider extends ChangeNotifier {
  final BrandRepository _repo = BrandRepository();

  bool isLoading = false;
  String? errorMessage;
  List<BrandModel> brands = [];

  Future<void> fetchBrands() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      brands = await _repo.fetchBrands();
    } catch (e) {
      errorMessage = 'Failed to load brands';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    brands.clear();
    notifyListeners();
  }
}
