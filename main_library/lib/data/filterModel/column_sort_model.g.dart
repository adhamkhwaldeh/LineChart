// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'column_sort_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ColumnSortModel _$ColumnSortModelFromJson(Map<String, dynamic> json) =>
    ColumnSortModel(
      dataName: json['dataName'] as String,
      displayName: json['displayName'] as String?,
      sortIndex: (json['sortIndex'] as num).toInt(),
      isAscending: json['isAscending'] as bool,
      isJsonProperty: json['isJsonProperty'] as bool?,
      jsonIsJsonProperty: json['jsonIsJsonProperty'] as String?,
      isSelected: json['isSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$ColumnSortModelToJson(ColumnSortModel instance) =>
    <String, dynamic>{
      'dataName': instance.dataName,
      'sortIndex': instance.sortIndex,
      'displayName': instance.displayName,
      'isAscending': instance.isAscending,
      'isJsonProperty': instance.isJsonProperty,
      'jsonIsJsonProperty': instance.jsonIsJsonProperty,
      'isSelected': instance.isSelected,
    };
