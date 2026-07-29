import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/features/auth/login/data/models/login_request_body.dart';
import 'package:doc_doc/features/auth/login/data/models/login_response_model.dart';
import 'package:doc_doc/features/auth/login/domain/repos/login_repo.dart';
import 'package:injectable/injectable.dart';

@singleton
class LoginUseCase {
  final LoginRepo _loginRepo;
  LoginUseCase(this._loginRepo);

  Future<ApiResult<LoginResponseModel>> call(LoginRequestBody loginRequestBody)=> _loginRepo.login(loginRequestBody);
}