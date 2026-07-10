class OfferModel {
  final String name;
  final DateTime offerStartOn;
  final DateTime offerEndOn;
  final String forName;
  final String type;
  final int value;

  OfferModel({
    required this.name,
    required this.offerStartOn,
    required this.offerEndOn,
    required this.forName,
    required this.type,
    required this.value,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      name: json['name'] ?? '',
      offerStartOn: DateTime.parse(json['offerStartOn']),
      offerEndOn: DateTime.parse(json['offerEndOn']),
      forName: json['forName'] ?? '',
      type: json['type'] ?? '',
      value: json['value'] ?? 0,
    );
  }
}
