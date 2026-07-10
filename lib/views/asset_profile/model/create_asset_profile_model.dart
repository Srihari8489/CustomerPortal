class CreateAssetProfileModel {
  final String assetProduct;
  final String icon;
  final String description;
  final String clientId;

  CreateAssetProfileModel({
    required this.assetProduct,
    required this.icon,
    required this.description,
    required this.clientId,
  });

  Map<String, dynamic> toJson() {
    return {
      "assetproduct": assetProduct,
      "icon": icon,
      "description": description,
      "clientId": clientId,
    };
  }
}
