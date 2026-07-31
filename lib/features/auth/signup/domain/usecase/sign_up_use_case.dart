import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_request_body.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_response_model.dart';
import 'package:doc_doc/features/auth/signup/domain/repos/sign_up_repo.dart';
import 'package:injectable/injectable.dart';

@singleton
class SignUpUseCase {
  final SignUpRepo _signUpRepo;
  const SignUpUseCase(this._signUpRepo);

  Future<ApiResult<SignUpResponseModel>> call(SignUpRequestBody signUpRequestBody)=> _signUpRepo.signUp(signUpRequestBody);

}