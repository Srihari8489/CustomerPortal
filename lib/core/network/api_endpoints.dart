class ApiEndpoints {
  static const String baseUrl = 'https://erp.infygain.com/api';
  static const staticBaseUrl = 'https://erp.infygain.com';

  // 🔐 Auth (NO TOKEN REQUIRED)
  static const String login = 'https://erp.infygain.com/api/portal/login';
  static const String signup = '/auth/signup';
  static const String verifyOtp = '/portal/verifyOTP';

  // USER
  static const String getCurrentUser =
      'https://erp.infygain.com/api/portal/getCurrentUser';

  // 🔒 Protected APIs (TOKEN REQUIRED)
  static const String tickets = '/tickets';
  static const String assets = '/assets';
  static const String enquiries = '/enquiries';

  // 🔥 ENQUIRY
  static const String submitEnquiry = '/portal/submitEnquiry';

  // 🔥 ASSET PROFILE
  static const String assetProfile = '/portal/assetProfile/';
  // static const String createAssetProfile = '/portal/assetProfile';
  // 🔥 Path-based endpoint
  static const String createAssetProfile = '/portal/assetProfile/';
}
