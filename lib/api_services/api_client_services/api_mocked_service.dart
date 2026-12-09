import 'package:enpal_assignment/data/models/monitoring_model.dart';
import 'package:main_library/helpers/json_helper.dart';
import 'package:injectable/injectable.dart';
import 'package:main_library/api_services/base_api_service.dart';

@lazySingleton
class ApiMockedService extends BaseApiService {
  Future<List<MonitoringModel>> getMonitoring({
    required String date,
    required String type,
  }) async {
    List result = await JsonHelper.readJson('assets/monitoring_sample.json');
    return result.map((e) => MonitoringModel.fromJson(e)).toList();
  }
}
