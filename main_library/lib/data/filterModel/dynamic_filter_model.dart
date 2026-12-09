// 1
import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/filterModel/column_model.dart';
import 'dart:convert';

// 2
part 'dynamic_filter_model.g.dart';

// 3
@JsonSerializable(includeIfNull: false)
class DynamicFilterModel extends ColumnModel {
  final String? operator;
  final dynamic value;
  final String? logic;
  final String? namePropertyOfCollection;

  final List<String>? operatorList;
  final List<dynamic>? valueList;
  final List<String>? innerLogicList;
  final List<String>? namePropertyOfCollectionList;

  final double? longitude;
  final double? latitude;
  final double? radius;
  final bool? isMultiPoint;

  final String? typeOfArray;
  final bool? isLongArray;

  // final List<DynamicFilterModel>? filters;
  //Custom property

  final bool isItRealDynamic;

  //6
  DynamicFilterModel({
    required super.dataName,

    this.operator,
    this.value,
    this.logic,
    this.namePropertyOfCollection,

    this.namePropertyOfCollectionList,
    this.operatorList,
    this.valueList,
    this.innerLogicList,

    this.longitude,
    this.latitude,
    this.radius,
    this.isMultiPoint,

    this.typeOfArray,
    this.isLongArray,
    //this.filters,
    this.isItRealDynamic = true,
  });

  // 7
  factory DynamicFilterModel.fromJson(Map<String, dynamic> json) =>
      _$DynamicFilterModelFromJson(json);

  // 8
  @override
  Map<String, dynamic> toJson() => _$DynamicFilterModelToJson(this);

  @override
  String toString() {
    return jsonEncode(this);
  }
}
