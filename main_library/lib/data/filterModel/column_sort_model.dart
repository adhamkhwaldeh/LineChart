// 1
import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/filterModel/column_model.dart';
import 'dart:convert';

// 2
part 'column_sort_model.g.dart';

// 3
@JsonSerializable()
class ColumnSortModel extends ColumnModel {
  int sortIndex;
  final String? displayName;
  final bool isAscending;
  final bool? isJsonProperty;
  final String? jsonIsJsonProperty;

  bool isSelected;

  //6
  ColumnSortModel({
    required super.dataName,
    required this.displayName,
    required this.sortIndex,
    required this.isAscending,
    required this.isJsonProperty,
    this.jsonIsJsonProperty,
    this.isSelected = false,
  });

  // 7
  factory ColumnSortModel.fromJson(Map<String, dynamic> json) =>
      _$ColumnSortModelFromJson(json);

  // 8
  @override
  Map<String, dynamic> toJson() => _$ColumnSortModelToJson(this);

  @override
  String toString() {
    // return "${dataName}_$isAscending";
    return jsonEncode(this);
  }
}
