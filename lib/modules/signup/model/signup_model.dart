import 'dart:convert';

class SignupModel {
  String? fullName;
  String? email;
  String? password;

  SignupModel({
    this.fullName,
    this.email,
    this.password,
  });

  factory SignupModel.fromRawJson(String str) => SignupModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SignupModel.fromJson(Map<String, dynamic> json) => SignupModel(
    fullName: json["fullName"],
    email: json["email"],
    password: json["password"],
  );

  Map<String, dynamic> toJson() => {
    "fullName": fullName,
    "email": email,
    "password": password,
  };
}
