// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/login/data/repos_impelmentaion/login_repo_impl.dart'
    as _i880;
import '../../features/auth/login/domain/repos/login_repo.dart' as _i983;
import '../../features/auth/login/domain/usecase/login_use_case.dart' as _i79;
import '../../features/auth/login/presentation/cubit/login_cubit.dart' as _i126;
import '../../features/auth/signup/data/repo_implementation/sign_up_repo_impl.dart'
    as _i620;
import '../../features/auth/signup/domain/repos/sign_up_repo.dart' as _i943;
import '../../features/auth/signup/domain/usecase/sign_up_use_case.dart'
    as _i678;
import '../../features/auth/signup/presentation/cubit/sign_up_cubit.dart'
    as _i697;
import '../networking/api_module.dart' as _i684;
import '../networking/api_service.dart' as _i700;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final apiModule = _$ApiModule();
    gh.singleton<_i361.Dio>(() => apiModule.dio);
    gh.singleton<_i700.ApiService>(() => apiModule.apiService);
    gh.factory<_i943.SignUpRepo>(
      () => _i620.SignUpRepoImpl(gh<_i700.ApiService>()),
    );
    gh.factory<_i983.LoginRepo>(
      () => _i880.LoginRepoImpl(gh<_i700.ApiService>()),
    );
    gh.singleton<_i678.SignUpUseCase>(
      () => _i678.SignUpUseCase(gh<_i943.SignUpRepo>()),
    );
    gh.singleton<_i79.LoginUseCase>(
      () => _i79.LoginUseCase(gh<_i983.LoginRepo>()),
    );
    gh.factory<_i697.SignUpCubit>(
      () => _i697.SignUpCubit(gh<_i678.SignUpUseCase>()),
    );
    gh.factory<_i126.LoginCubit>(
      () => _i126.LoginCubit(gh<_i79.LoginUseCase>()),
    );
    return this;
  }
}

class _$ApiModule extends _i684.ApiModule {}
