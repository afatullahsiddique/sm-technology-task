import 'dart:convert';

class LoginModel {
  bool? success;
  int? statusCode;
  String? message;
  Data? data;

  LoginModel({
    this.success,
    this.statusCode,
    this.message,
    this.data,
  });

  factory LoginModel.fromRawJson(String str) => LoginModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    success: json["success"],
    statusCode: json["statusCode"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "statusCode": statusCode,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  dynamic id;
  String? name;
  String? email;
  String? status;
  String? role;
  bool? isSubscribed;
  bool? isFreeTrail;
  String? accessToken;

  Data({
    this.id,
    this.name,
    this.email,
    this.status,
    this.role,
    this.isSubscribed,
    this.isFreeTrail,
    this.accessToken,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    status: json["status"],
    role: json["role"],
    isSubscribed: json["isSubscribed"],
    isFreeTrail: json["isFreeTrail"],
    accessToken: json["accessToken"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "status": status,
    "role": role,
    "isSubscribed": isSubscribed,
    "isFreeTrail": isFreeTrail,
    "accessToken": accessToken,
  };
}
