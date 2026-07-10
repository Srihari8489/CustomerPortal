class AssetProfileModel {
  final String id;
  final String profileId;
  final String assetProduct;
  final String icon;
  final String description;
  final String clientId;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  AssetProfileModel({
    required this.id,
    required this.profileId,
    required this.assetProduct,
    required this.icon,
    required this.description,
    required this.clientId,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AssetProfileModel.fromJson(Map<String, dynamic> json) {
    return AssetProfileModel(
      id: json['_id'] ?? '',
      profileId: json['profileId'] ?? '',
      assetProduct: json['assetproduct'] ?? '',
      icon: json['icon'] ?? '',
      description: json['description'] ?? '',
      clientId: json['clientId'] ?? '',
      isDeleted: json['isDeleted'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

extension AssetProfileCopy on AssetProfileModel {
  AssetProfileModel copyWith({
    String? assetProduct,
    String? icon,
    String? description,
    bool? isDeleted,
  }) {
    return AssetProfileModel(
      id: id, // 🔒 immutable
      profileId: profileId,
      assetProduct: assetProduct ?? this.assetProduct,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      clientId: clientId, // 🔒 backend-owned
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt, // 🔒 keep original
      updatedAt: DateTime.now(), // optimistic update
    );
  }
}
