import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'api_service.dart';

@module
abstract class ApiModule {
  @singleton
  Dio get dio => Dio();

  @singleton
  ApiService get apiService => ApiService(dio);
}