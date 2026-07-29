import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/features/auth/login/data/models/login_request_body.dart';
import 'package:doc_doc/features/auth/login/data/models/login_response_model.dart';

abstract interface class LoginRepo {
  Future<ApiResult<LoginResponseModel>>login(LoginRequestBody loginRequestBody);
}