import 'package:enpal_assignment/data/models/monitoring_filter_model.dart';
import 'package:enpal_assignment/data/models/monitoring_model.dart';
import 'package:main_library/repositories/base_crud_repository.dart';
import 'package:main_library/repositories/base_repository.dart';

abstract class IMonitoringRepository extends BaseRepository
// extends BaseCRUDRepository<MonitoringModel, MonitoringFilterModel>
{

  IMonitoringRepository(super.apiService, super.appDataBase);

  Future<List<MonitoringModel>> getMonitoring(MonitoringFilterModel filter);
}
