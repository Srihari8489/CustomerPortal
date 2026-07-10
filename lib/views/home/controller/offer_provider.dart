import 'package:customerportal/views/home/model/offer_model.dart';
import 'package:customerportal/views/home/model/offer_repository.dart';
import 'package:flutter/material.dart';

class OfferProvider extends ChangeNotifier {
  final OfferRepository _repository = OfferRepository();

  List<OfferModel> offers = [];
  bool isLoading = false;

  Future<void> loadOffers(String clientId) async {
    try {
      isLoading = true;
      notifyListeners();

      offers = await _repository.fetchOffers(clientId);
    } catch (e) {
      debugPrint("❌ Offer fetch error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
