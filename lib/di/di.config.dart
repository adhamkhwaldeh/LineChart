// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:enpal_assignment/api_services/api_client_services/api_mocked_service.dart'
    as _i748;
import 'package:enpal_assignment/api_services/api_client_services/api_service.dart'
    as _i872;
import 'package:enpal_assignment/api_services/api_client_services/api_user_service.dart'
    as _i261;
import 'package:enpal_assignment/api_services/interfaces/api_user_interface.dart'
    as _i606;
import 'package:enpal_assignment/data/orm_moor/app_database.dart' as _i918;
import 'package:enpal_assignment/di/logger_di.dart' as _i91;
import 'package:enpal_assignment/di/network_di.dart' as _i305;
import 'package:enpal_assignment/di/network_info_di.dart' as _i888;
import 'package:enpal_assignment/di/shared_preferences_di.dart' as _i892;
import 'package:enpal_assignment/repositories/account_repository.dart' as _i123;
import 'package:enpal_assignment/repositories/cache_repository.dart' as _i957;
import 'package:enpal_assignment/repositories/faked/faked_account_repository.dart'
    as _i1014;
import 'package:enpal_assignment/repositories/faked/faked_user_repository.dart'
    as _i233;
import 'package:enpal_assignment/repositories/general_repository.dart' as _i755;
import 'package:enpal_assignment/repositories/mocked/monitoring_mocked_repository.dart'
    as _i714;
import 'package:enpal_assignment/repositories/monitoring_repository.dart'
    as _i953;
import 'package:enpal_assignment/repositories/user_repository.dart' as _i824;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;
import 'package:main_library/api_services/connectivity/connectivity_request_retry.dart'
    as _i277;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPreferencesDi = _$SharedPreferencesDi();
    final loggerDi = _$LoggerDi();
    final networkDi = _$NetworkDi();
    final networkInfoDi = _$NetworkInfoDi();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => sharedPreferencesDi.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i748.ApiMockedService>(() => _i748.ApiMockedService());
    gh.lazySingleton<_i918.AppDatabase>(() => _i918.AppDatabase());
    gh.lazySingleton<_i974.Logger>(() => loggerDi.logger);
    gh.lazySingleton<_i361.Dio>(() => networkDi.dio());
    gh.lazySingleton<_i895.Connectivity>(() => networkInfoDi.connectivity);
    gh.lazySingleton<_i1014.FakedAccountRepository>(
      () => _i1014.FakedAccountRepository(),
    );
    gh.lazySingleton<_i714.MonitoringMockedRepository>(
      () => _i714.MonitoringMockedRepository(),
    );
    gh.lazySingleton<_i957.CacheRepository>(
      () => _i957.CacheRepository(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i755.GeneralRepository>(
      () => _i755.GeneralRepository(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i277.ConnectivityRequestRetry>(
      () => networkInfoDi.retryConnection(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i872.ApiService>(
      () => _i872.ApiService.create(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i261.ApiUserService>(
      () => _i261.ApiUserService.create(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i606.ApiUserInterface>(
      () => _i606.ApiUserInterface(gh<_i261.ApiUserService>()),
    );
    gh.lazySingleton<_i123.AccountRepository>(
      () => _i123.AccountRepository(gh<_i261.ApiUserService>()),
    );
    gh.lazySingleton<_i233.FakedUserRepository>(
      () => _i233.FakedUserRepository(
        gh<_i606.ApiUserInterface>(),
        gh<_i918.AppDatabase>(),
      ),
    );
    gh.lazySingleton<_i824.UserRepository>(
      () => _i824.UserRepository(
        gh<_i606.ApiUserInterface>(),
        gh<_i918.AppDatabase>(),
      ),
    );
    gh.lazySingleton<_i953.MonitoringRepository>(
      () => _i953.MonitoringRepository(
        gh<_i872.ApiService>(),
        gh<_i748.ApiMockedService>(),
        gh<_i918.AppDatabase>(),
      ),
    );
    return this;
  }
}

class _$SharedPreferencesDi extends _i892.SharedPreferencesDi {}

class _$LoggerDi extends _i91.LoggerDi {}

class _$NetworkDi extends _i305.NetworkDi {}

class _$NetworkInfoDi extends _i888.NetworkInfoDi {}
