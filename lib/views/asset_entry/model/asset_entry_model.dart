class AssetEntryModel {
  final String id;
  final String entryId;
  final String serialNumber;
  final String modelNumber;
  final bool status;
  final String description;
  final String assetName;
  final String icon;
  final String? brandName;
  final String? brandId;
  final List<String> attachments;

  AssetEntryModel({
    required this.id,
    required this.entryId,
    required this.serialNumber,
    required this.modelNumber,
    required this.status,
    required this.description,
    required this.assetName,
    required this.icon,
    this.brandName,
    this.brandId,
    required this.attachments,
  });

  factory AssetEntryModel.fromJson(Map<String, dynamic> json) {
    return AssetEntryModel(
      id: json['_id'] ?? '',
      entryId: json['clientAssetEntryId'] ?? '',
      serialNumber: json['serialNumber'] ?? '',
      modelNumber: json['modelNumber'] ?? '',
      status: json['status'] ?? false,
      description: json['description'] ?? '',

      assetName: json['clientAssetProfileId']?['assetproduct'] ?? 'Unknown',
      icon: json['clientAssetProfileId']?['icon'] ?? '',

      /// ✅ BRAND (safe)
      brandName: json['brand']?['name'],
      brandId: json['brand']?['_id'],

      /// ✅ ATTACHMENT (safe for all cases)
      attachments: json['attachment'] != null
          ? List<String>.from(json['attachment'])
          : json['attachments'] != null
          ? List<String>.from(json['attachments'])
          : [],
    );
  }

  AssetEntryModel copyWith({
    String? id,
    String? entryId,
    String? serialNumber,
    String? modelNumber,
    bool? status,
    String? description,
    String? assetName,
    String? icon,
    String? brandName,
    String? brandId,
    List<String>? attachments,
  }) {
    return AssetEntryModel(
      id: id ?? this.id,
      entryId: entryId ?? this.entryId,
      serialNumber: serialNumber ?? this.serialNumber,
      modelNumber: modelNumber ?? this.modelNumber,
      status: status ?? this.status,
      description: description ?? this.description,
      assetName: assetName ?? this.assetName,
      icon: icon ?? this.icon,
      brandName: brandName ?? this.brandName,
      brandId: brandId ?? this.brandId,
      attachments: attachments ?? List<String>.from(this.attachments),
    );
  }
}
