import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_request_body.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_response_model.dart';

abstract interface class SignUpRepo {
  Future<ApiResult<SignUpResponseModel>> signUp(SignUpRequestBody signUpRequestBody);
}