class SignupModel {
  final String name;
  final String email;
  final String mobile;
  final Address address;
  final String username;
  final String password;

  SignupModel({
    required this.name,
    required this.email,
    required this.mobile,
    required this.address,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "mobile": mobile,
      "username": username,
      "password": password,
      "address": address.toJson(),
    };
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

  Map<String, dynamic> toJson() {
    return {
      "addressLine1": addressLine1,
      "addressLine2": addressLine2,
      "city": city,
      "state": state,
      "pinCode": pinCode,
      "country": country,
    };
  }
}
