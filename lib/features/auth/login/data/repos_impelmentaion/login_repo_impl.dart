import 'package:doc_doc/core/networking/api_error_handler.dart';
import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/core/networking/api_service.dart';
import 'package:doc_doc/features/auth/login/data/models/login_request_body.dart';
import 'package:doc_doc/features/auth/login/data/models/login_response_model.dart';
import 'package:doc_doc/features/auth/login/domain/repos/login_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoginRepo)
class LoginRepoImpl implements LoginRepo{
  final ApiService _apiService;
  LoginRepoImpl(this._apiService);

  @override
  Future<ApiResult<LoginResponseModel>> login(LoginRequestBody loginRequestBody)async {
    try{
      final response = await _apiService.login(loginRequestBody);
      return ApiResult.success(response);
    } catch(error){
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}