import 'package:enpal_assignment/data/enums/monitoring_type_enum.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';

class MonitoringFilterModel extends BaseFilterModel {
  String date;

  MonitoringTypeEnum type;

  bool isKiloWall;

  bool forceUpdate;

  //with _$MonitoringFilterModel
  MonitoringFilterModel(
    super.page,
    super.pageSize,
    super.query, {
    required this.date,
    required this.type,
    required this.isKiloWall,
    required this.forceUpdate,
  }); //= _MonitoringFilterModel;
}
