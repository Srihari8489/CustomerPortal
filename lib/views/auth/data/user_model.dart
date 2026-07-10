class UserModel {
  final String id;
  final String name;
  final String nickName;
  final String userName;
  final String clientId;
  final String type;
  final String industry;
  final String website;
  final String email;
  final double balance;
  final int creditLimit;

  UserModel({
    required this.id,
    required this.name,
    required this.nickName,
    required this.userName,
    required this.clientId,
    required this.type,
    required this.industry,
    required this.website,
    required this.email,
    required this.balance,
    required this.creditLimit,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      nickName: json['nickname'] ?? '',
      userName: json['userName'] ?? '',
      clientId: json['clientId'] ?? '',
      type: json['type'] ?? '',
      industry: json['industry'] ?? '',
      website: json['website'] ?? '',
      email: (json['email'] as List?)?.first ?? '',
      balance: (json['balance'] ?? 0).toDouble(),
      creditLimit: json['creditLimit'] ?? 0,
    );
  }
}
