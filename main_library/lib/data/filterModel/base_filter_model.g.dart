// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseFilterModel _$BaseFilterModelFromJson(Map<String, dynamic> json) =>
    BaseFilterModel(
      (json['page'] as num).toInt(),
      (json['pageSize'] as num).toInt(),
      json['query'] as String?,
      dynamicSorting:
          (json['dynamicSorting'] as List<dynamic>?)
              ?.map((e) => ColumnSortModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      dynamicFilters:
          (json['dynamicFilters'] as List<dynamic>?)
              ?.map(
                (e) => DynamicFilterModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      includeProperties:
          (json['includeProperties'] as List<dynamic>?)
              ?.map((e) => ColumnModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$BaseFilterModelToJson(BaseFilterModel instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'query': instance.query,
      'dynamicSorting': instance.dynamicSorting,
      'dynamicFilters': instance.dynamicFilters,
      'includeProperties': instance.includeProperties,
    };
