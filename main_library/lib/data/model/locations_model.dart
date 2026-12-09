import 'package:main_library/data/model/location_model.dart';
// 1
import 'package:json_annotation/json_annotation.dart';
// 2
part 'locations_model.g.dart';

// 3
@JsonSerializable()
class LocationsModel {
  List<LocationModel>? points;

  // 6
  LocationsModel({this.points});

  // 7
  factory LocationsModel.fromJson(Map<String, dynamic> json) =>
      _$LocationsModelFromJson(json);

  // 8
  Map<String, dynamic> toJson() => _$LocationsModelToJson(this);
}
