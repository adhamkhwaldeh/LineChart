import 'dart:async';
import 'package:enpal_assignment/data/models/monitoring_model.dart';
import 'package:injectable/injectable.dart';
import 'package:main_library/api_services/base_api_service.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: "http://192.168.255.237:3000/")
@lazySingleton
abstract class ApiService extends BaseApiService {
  static late Dio globalDio;

  @factoryMethod
  static ApiService create(Dio dio) {
    var retrofit = ApiService(dio);
    globalDio = dio;
    return retrofit;
  }

  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET("monitoring")
  Future<List<MonitoringModel>> getMonitoring({
    @Query("date") required String date,
    @Query("type") required String type,
  });

}
