class TicketListResponse {
  final String message;
  final List<TicketItem> data;

  TicketListResponse({required this.message, required this.data});

  factory TicketListResponse.fromJson(Map<String, dynamic> json) {
    return TicketListResponse(
      message: json['message'] ?? '',
      data: (json['data'] as List).map((e) => TicketItem.fromJson(e)).toList(),
    );
  }
}

class TicketItem {
  final Address address;
  final String id;
  final String name;
  final String ticketType;
  final int totalValue;
  final String priority;
  final String status;
  final String description;
  final List<dynamic> attachment;
  final String parent;
  final String parentId;
  final bool isDeleted;
  final List<dynamic> followers;
  final List<AssignedTo> assignedTo;
  final List<String> teams;
  final bool hardwareNewInstallations;
  final bool hardwareTechnicalIssue;
  final bool hardwareCustomSideIssue;
  final bool hardwareOtherIssue;
  final bool hardwareRoutine;
  final bool softwareDoubtClarification;
  final bool softwareNewFeatures;
  final bool softwareIssueInProduct;
  final String meetingType;
  final String meetingSource;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String customId;
  final int version;

  TicketItem({
    required this.address,
    required this.id,
    required this.name,
    required this.ticketType,
    required this.totalValue,
    required this.priority,
    required this.status,
    required this.description,
    required this.attachment,
    required this.parent,
    required this.parentId,
    required this.isDeleted,
    required this.followers,
    required this.assignedTo,
    required this.teams,
    required this.hardwareNewInstallations,
    required this.hardwareTechnicalIssue,
    required this.hardwareCustomSideIssue,
    required this.hardwareOtherIssue,
    required this.hardwareRoutine,
    required this.softwareDoubtClarification,
    required this.softwareNewFeatures,
    required this.softwareIssueInProduct,
    required this.meetingType,
    required this.meetingSource,
    required this.createdAt,
    required this.updatedAt,
    required this.customId,
    required this.version,
  });

  factory TicketItem.fromJson(Map<String, dynamic> json) {
    return TicketItem(
      address: Address.fromJson(json['address']),
      id: json['_id'],
      name: json['name'] ?? '',
      ticketType: json['ticketType'] ?? '',
      totalValue: json['totalValue'] ?? 0,
      priority: json['priority'] ?? '',
      status: json['status'] ?? '',
      description: json['description'] ?? '',
      attachment: json['attachment'] ?? [],
      parent: json['parent'] ?? '',
      parentId: json['parentId'] ?? '',
      isDeleted: json['isDeleted'] ?? false,
      followers: json['followers'] ?? [],
      assignedTo: (json['assignedTo'] as List)
          .map((e) => AssignedTo.fromJson(e))
          .toList(),
      teams: List<String>.from(json['teams']),
      hardwareNewInstallations: json['hardwareNewInstallations'] ?? false,
      hardwareTechnicalIssue: json['hardwareTechnicalIssue'] ?? false,
      hardwareCustomSideIssue: json['hardwareCustomSideIssue'] ?? false,
      hardwareOtherIssue: json['hardwareOtherIssue'] ?? false,
      hardwareRoutine: json['hardwareRoutine'] ?? false,
      softwareDoubtClarification: json['softwareDoubtClarification'] ?? false,
      softwareNewFeatures: json['softwareNewFeatures'] ?? false,
      softwareIssueInProduct: json['softwareIssueInProduct'] ?? false,
      meetingType: json['meetingType'] ?? '',
      meetingSource: json['meetingSource'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      customId: json['customId'] ?? '',
      version: json['__v'] ?? 0,
    );
  }
}

class Address {
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String pinCode;
  final String country;

  Address({
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.country,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      addressLine1: json['addressLine1'] ?? '',
      addressLine2: json['addressLine2'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      pinCode: json['pinCode'] ?? '',
      country: json['country'] ?? '',
    );
  }
}

class AssignedTo {
  final String id;
  final String firstName;
  final String lastName;
  final List<String> mobileNumber;
  final String fullName;

  AssignedTo({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.mobileNumber,
    required this.fullName,
  });

  factory AssignedTo.fromJson(Map<String, dynamic> json) {
    return AssignedTo(
      id: json['_id'],
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      mobileNumber: List<String>.from(json['mobileNumber']),
      fullName: json['fullName'] ?? '',
    );
  }
}
