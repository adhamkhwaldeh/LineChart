import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:enpal_assignment/api_services/api_configuration.dart';
import 'package:main_library/api_services/base_api_service.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:enpal_assignment/data/posts/refresh_model.dart';
import 'package:enpal_assignment/data/posts/sign_in_model.dart';
import 'package:enpal_assignment/data/responses/sign_in_response.dart';
import 'package:enpal_assignment/data/responses/user_list_response.dart';

part 'api_user_service.g.dart';

@RestApi(baseUrl: ApiConfiguration.baseUrl)
@lazySingleton
abstract class ApiUserService  extends BaseApiService{
  static late Dio globalDio;

  @factoryMethod
  static ApiUserService create(Dio dio) {
    var retrofit = ApiUserService(dio);
    globalDio = dio;
    // dio.interceptors.add(PrettyDioLogger.initialTab)
    return retrofit;
  }

  factory ApiUserService(Dio dio, {String baseUrl}) = _ApiUserService;

  @POST("auth")
  Future<SignInResponse> auth(@Body() SignInModel signInModel);

  @POST("refresh")
  Future<SignInResponse> refresh(@Body() RefreshModel refreshModel);

  @GET("users")
  Future<UserListResponse> getUsers({
    @Query("page") required int page,
    @Query("limit") int limit = ApiConfiguration.pagingSize,
  });
}
