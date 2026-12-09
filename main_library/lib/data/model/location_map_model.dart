// 1
import 'package:json_annotation/json_annotation.dart';
import 'package:main_library/data/model/location_model.dart';
import 'package:main_library/data/model/locations_model.dart';

// 2
part 'location_map_model.g.dart';

// 3
@JsonSerializable(genericArgumentFactories: true)
class LocationMapModel<T> {
  T id;
  dynamic payload;
  dynamic label;
  LocationModel? location;
  LocationsModel? locations;

  // 6
  LocationMapModel({
    required this.id,
    required this.payload,
    required this.label,
    required this.location,
    required this.locations,
  });

  // 7
  factory LocationMapModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$LocationMapModelFromJson<T>(json, fromJsonT);

  // 8
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$LocationMapModelToJson<T>(this, toJsonT);
}
