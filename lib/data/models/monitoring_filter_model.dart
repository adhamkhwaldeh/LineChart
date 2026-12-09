import 'package:enpal_assignment/data/enums/monitoring_type_enum.dart';
import 'package:main_library/data/filterModel/base_filter_model.dart';

class MonitoringFilterModel extends BaseFilterModel {
  static const _unchangedQuery = Object();

  String date;

  MonitoringTypeEnum type;

  bool isKiloWall;

  bool forceUpdate;

  MonitoringFilterModel(
    super.page,
    super.pageSize,
    super.query, {
    required this.date,
    required this.type,
    required this.isKiloWall,
    required this.forceUpdate,
  });

  /// Returns a shallow copy with the supplied values. Pass `query: null` to
  /// clear the search query.
  MonitoringFilterModel copyWith({
    int? page,
    int? pageSize,
    Object? query = _unchangedQuery,
    String? date,
    MonitoringTypeEnum? type,
    bool? isKiloWall,
    bool? forceUpdate,
  }) {
    return MonitoringFilterModel(
      page ?? this.page,
      pageSize ?? this.pageSize,
      identical(query, _unchangedQuery) ? this.query : query as String?,
      date: date ?? this.date,
      type: type ?? this.type,
      isKiloWall: isKiloWall ?? this.isKiloWall,
      forceUpdate: forceUpdate ?? this.forceUpdate,
    )
      ..dynamicSorting = dynamicSorting
      ..dynamicFilters = dynamicFilters
      ..includeProperties = includeProperties
      ..isListMode = isListMode
      ..geoLocationModel = geoLocationModel;
  }
}
