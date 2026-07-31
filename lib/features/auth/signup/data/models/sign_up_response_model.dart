import 'package:json_annotation/json_annotation.dart';

part 'sign_up_response_model.g.dart';

@JsonSerializable()
class SignUpResponseModel {
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "data")
  final UserData? userData;
  @JsonKey(name: "status")
  final bool? status;
  @JsonKey(name: "code")
  final int? code;

  SignUpResponseModel ({
    this.message,
    this.userData,
    this.status,
    this.code,
  });

  factory SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    return _$SignUpResponseModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$SignUpResponseModelToJson(this);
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

  Map<String, dynamic> toJson() {
    return _$UserDataToJson(this);
  }
}


