import 'package:doc_doc/core/networking/api_error_handler.dart';
import 'package:doc_doc/core/networking/api_error_model.dart';
import 'package:doc_doc/core/networking/api_result.dart';
import 'package:doc_doc/core/networking/api_service.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_request_body.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_response_model.dart';
import 'package:doc_doc/features/auth/signup/domain/repos/sign_up_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpRepo)
class SignUpRepoImpl implements SignUpRepo{
  final ApiService _apiService;
  SignUpRepoImpl(this._apiService);
  @override
  Future<ApiResult<SignUpResponseModel>> signUp(SignUpRequestBody signUpRequestBody)async {
    try{
      final response = await _apiService.signUp(signUpRequestBody);
      return ApiResult.success(response);
    }
    catch(error){
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}