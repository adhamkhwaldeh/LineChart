import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/filterModel/column_model.dart';
import 'package:main_library/data/filterModel/column_sort_model.dart';
import 'package:main_library/data/filterModel/dynamic_filter_chips_model.dart';
import 'package:main_library/data/interfaces/filter_data_interface.dart';
import 'package:main_library/data/filterModel/dynamic_filter_model.dart';
import 'package:main_library/data/model/location_model.dart';
import 'package:main_library/paging/paging_options.dart';
import 'package:main_library/data/enums/sort_by_enum.dart';
import 'package:material_ui/material_ui.dart';

part 'base_filter_model.g.dart';

@JsonSerializable()
class BaseFilterModel extends ChangeNotifier with FilterDataInterface {
  int page;

  final int pageSize;

  String? query;

  static List<ColumnSortModel> get defaultDynamicSorting {
    return [
      ColumnSortModel(
        dataName: SortByEnum.id,
        displayName: SortByEnum.defaultSort,
        sortIndex: 0,
        isAscending: false,
        isJsonProperty: false,
        isSelected: true,
      ),
      ColumnSortModel(
        dataName: SortByEnum.id,
        displayName: SortByEnum.defaultSort,
        sortIndex: 0,
        isAscending: true,
        isJsonProperty: false,
      ),
      ColumnSortModel(
        dataName: SortByEnum.title,
        displayName: SortByEnum.title,
        sortIndex: 0,
        isAscending: false,
        isJsonProperty: false,
      ),
      ColumnSortModel(
        dataName: SortByEnum.title,
        displayName: SortByEnum.title,
        sortIndex: 0,
        isAscending: true,
        isJsonProperty: false,
      ),
      ColumnSortModel(
        dataName: "startDate",
        displayName: "startDate",
        sortIndex: 0,
        isAscending: false,
        isJsonProperty: false,
      ),
      ColumnSortModel(
        dataName: "startDate",
        displayName: "startDate",
        sortIndex: 0,
        isAscending: true,
        isJsonProperty: false,
      ),
      ColumnSortModel(
        dataName: "endDate",
        displayName: "endDate",
        sortIndex: 0,
        isAscending: false,
        isJsonProperty: false,
      ),
      ColumnSortModel(
        dataName: "endDate",
        displayName: "endDate",
        sortIndex: 0,
        isAscending: true,
        isJsonProperty: false,
      ),
    ];
  }

  List<ColumnSortModel> dynamicSorting = [];

  List<DynamicFilterModel> dynamicFilters = [];

  List<ColumnModel> includeProperties = [];

  BaseFilterModel(
    this.page,
    this.pageSize,
    this.query, {
    this.dynamicSorting = const [], //defaultDynamicSorting,
    this.dynamicFilters = const [],
    this.includeProperties = const [],
  });

  BaseFilterModel.initial({
    required this.page,
    this.pageSize = PagingOptions.pagingSize,
    this.query,
  });

  @JsonKey(includeFromJson: false, includeToJson: false)
  bool isListMode = true;

  @JsonKey(includeFromJson: false, includeToJson: false)
  LocationModel? geoLocationModel;

  List<DynamicFilterModel> get calculatedDynamicFilters {
    var list = List<DynamicFilterModel>.empty(growable: true);
    final searchQuery = query;
    if (searchQuery != null && searchQuery.isNotEmpty) {
      list.add(
        DynamicFilterModel(
          dataName: "name",
          value: searchQuery,
          operator: "and",
          logic: "contains",
          isItRealDynamic: false,
        ),
      );
    }
    return list;
  }

  // TODO: This method is duplicated with criteriaChipList(Color color)
  // Consider removing this method and using criteriaChipList with a default color
  @Deprecated('Use criteriaChipList(Color color) instead')
  List<DynamicFilterChipsModel> get criteriaChips {
    var list = List<DynamicFilterChipsModel>.empty(growable: true);
    final searchQuery = query;
    if (searchQuery != null && searchQuery.isNotEmpty) {
      list.add(
        DynamicFilterChipsModel(
          dataName: "name",
          value: searchQuery,
          displayName: searchQuery,
          deletable: true,
        ),
      );
    }
    return list;
  }

  List<DynamicFilterChipsModel> criteriaChipList(Color color) {
    var list = List<DynamicFilterChipsModel>.empty(growable: true);
    final searchQuery = query;
    if (searchQuery != null && searchQuery.isNotEmpty) {
      list.add(
        DynamicFilterChipsModel(
          dataName: "name",
          value: searchQuery,
          displayName: searchQuery,
          deletable: true,
          color: color,
        ),
      );
    }
    return list;
  }

  bool removeChipsCriterion(DynamicFilterChipsModel criterion) {
    if (criterion.dataName == "name") {
      query = null;
      return true;
    }
    return false;
  }

  factory BaseFilterModel.fromJson(Map<String, dynamic> json) =>
      _$BaseFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$BaseFilterModelToJson(this);
}
