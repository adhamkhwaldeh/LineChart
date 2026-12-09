// 1
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

// 2
part 'column_model.g.dart';

// 3
@JsonSerializable()
class ColumnModel {
  final String dataName;

  // 6
  ColumnModel({required this.dataName});

  // 7
  factory ColumnModel.fromJson(Map<String, dynamic> json) =>
      _$ColumnModelFromJson(json);

  // 8
  Map<String, dynamic> toJson() => _$ColumnModelToJson(this);

  @override
  String toString() {
    return jsonEncode(this);
  }
}
