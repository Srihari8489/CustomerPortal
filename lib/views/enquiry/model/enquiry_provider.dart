import 'package:customerportal/views/enquiry/controller/enquiry_repository.dart';
import 'package:flutter/material.dart';

class EnquiryProvider extends ChangeNotifier {
  final EnquiryRepository _repo = EnquiryRepository();

  bool isLoading = false;
  String? errorMessage;
  bool isSuccess = false;

  Future<bool> submitEnquiry({
    required String name,
    required String enquiryType,
    required String description,
  }) async {
    try {
      isLoading = true;
      errorMessage = null;
      isSuccess = false;
      notifyListeners();

      await _repo.submitEnquiry(
        name: name,
        enquiryType: enquiryType,
        description: description,
      );

      isSuccess = true;
      return true;
    } catch (e) {
      errorMessage = 'Failed to submit enquiry';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    isSuccess = false;
    errorMessage = null;
    notifyListeners();
  }
}
