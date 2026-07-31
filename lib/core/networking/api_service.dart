import 'package:dio/dio.dart';
import 'package:doc_doc/features/auth/login/data/models/login_request_body.dart';
import 'package:doc_doc/features/auth/login/data/models/login_response_model.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_request_body.dart';
import 'package:doc_doc/features/auth/signup/data/models/sign_up_response_model.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'api_constants.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  @factoryMethod
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.login)
  Future<LoginResponseModel> login(@Body() LoginRequestBody loginRequestBody);
  
  @POST(ApiConstants.signup)
  Future<SignUpResponseModel> signUp(@Body() SignUpRequestBody signUpRequestBody);
}
