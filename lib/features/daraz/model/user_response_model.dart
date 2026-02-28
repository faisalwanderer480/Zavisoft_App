import 'dart:convert';

UserModel userModelFromJson(String str) =>
    UserModel.fromJson(json.decode(str));

class UserModel {
  int? id;
  String? email;
  String? username;
  String? password;
  String? phone;
  UserName? name;
  UserAddress? address;

  UserModel({
    this.id,
    this.email,
    this.username,
    this.password,
    this.phone,
    this.name,
    this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        email: json["email"],
        username: json["username"],
        password: json["password"],
        phone: json["phone"],
        name: json["name"] == null ? null : UserName.fromJson(json["name"]),
        address: json["address"] == null
            ? null
            : UserAddress.fromJson(json["address"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "username": username,
        "phone": phone,
        "name": name?.toJson(),
        "address": address?.toJson(),
      };

  String get fullName =>
      "${name?.firstname ?? ''} ${name?.lastname ?? ''}".trim();

  String get initials {
    final first = name?.firstname?.isNotEmpty == true
        ? name!.firstname![0].toUpperCase()
        : '';
    final last = name?.lastname?.isNotEmpty == true
        ? name!.lastname![0].toUpperCase()
        : '';
    return '$first$last';
  }
}

class UserName {
  String? firstname;
  String? lastname;

  UserName({this.firstname, this.lastname});

  factory UserName.fromJson(Map<String, dynamic> json) => UserName(
        firstname: json["firstname"],
        lastname: json["lastname"],
      );

  Map<String, dynamic> toJson() => {
        "firstname": firstname,
        "lastname": lastname,
      };
}

class UserAddress {
  String? city;
  String? street;
  int? number;
  String? zipcode;

  UserAddress({this.city, this.street, this.number, this.zipcode});

  factory UserAddress.fromJson(Map<String, dynamic> json) => UserAddress(
        city: json["city"],
        street: json["street"],
        number: json["number"],
        zipcode: json["zipcode"],
      );

  Map<String, dynamic> toJson() => {
        "city": city,
        "street": street,
        "number": number,
        "zipcode": zipcode,
      };
}

class LoginResponse {
  String? token;

  LoginResponse({this.token});

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      LoginResponse(token: json["token"]);
}
