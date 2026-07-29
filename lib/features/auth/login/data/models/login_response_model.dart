import 'package:json_annotation/json_annotation.dart';

part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "data")
  final UserData? userData;
  @JsonKey(name: "status")
  final bool? status;
  @JsonKey(name: "code")
  final int? code;

  LoginResponseModel ({
    this.message,
    this.userData,
    this.status,
    this.code,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return _$LoginResponseModelFromJson(json);
  }
}

@JsonSerializable()
class UserData {
  @JsonKey(name: "token")
  final String? token;
  @JsonKey(name: "username")
  final String? username;

  UserData ({
    this.token,
    this.username,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return _$UserDataFromJson(json);
  }
}


